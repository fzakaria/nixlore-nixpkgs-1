From: "zi3m5f" <zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ente-cli: init at 0.2.2
Date: Sun, 22 Sep 2024 19:27:03 +0000
Message-ID: <343618.c2366929773@nixpkgs.nixlore.dev>
In-Reply-To: <343618@nixpkgs.nixlore.dev>
References: <343618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343618#issuecomment-2366929773
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've never used ente but I am curious to try. Running this executable:
> 
> ```
> ➜ ente-cli 
> Start by creating a config file in your home directory:
> 
> Usage:
>   ente [flags]
>   ente [command]
> ```
> 
> it seems that the executable is supposed to be called "ente" ?

In their [Dockerfile](https://github.com/ente-io/ente/blob/4f74470abe8d36dc203fe85d399b0a63d01e85c8/cli/Dockerfile#L15):
```shell
go build -o ente-cli main.go
CMD ["./ente-cli"]
``` 

and [release.sh](https://github.com/ente-io/ente/blob/4f74470abe8d36dc203fe85d399b0a63d01e85c8/cli/release.sh#L35):
```shell
# Set the output binary name to "ente-cli" for the current OS and architecture
BINARY_NAME="ente-$OS-$ARCH"
```
they don't.
But the official github assets, the [go source](https://github.com/ente-io/ente/blob/4f74470abe8d36dc203fe85d399b0a63d01e85c8/cli/cmd/root.go#L21) and [README.md](https://github.com/ente-io/ente/blob/4f74470abe8d36dc203fe85d399b0a63d01e85c8/cli/README.md) use `ente` except for docker.

It's not really consistent. The official binary of their desktop app is named `ente` too.

I have the desktop app installed as appimage on fedora and it would clash with it.
So I would prefer to stick with `ente-cli`.
