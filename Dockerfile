# 1. 基础镜像：使用 Go 1.23 官方轻量级镜像
FROM golang:1.23-alpine

# 2. 工作目录：全局设定为 /app
WORKDIR /app

# 5. 系统依赖：安装 git 和 make（以防测试环境或脚本依赖）
RUN apk add --no-cache git make

# 3. 代码拷贝：拷贝当前目录下的所有文件到容器中
COPY . .

# 4. 依赖安装与编译：下载 Go 模块依赖并编译应用
RUN go mod download && \
    CGO_ENABLED=0 go build -ldflags "-s -w" -o melody_sync cmd/track_sync.go

# 7. 启动命令：确保容器一启动就能跑起核心服务
CMD ["./melody_sync"]
