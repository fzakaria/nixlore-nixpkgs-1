From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] breakpointHook: re-implement using nsenter
Date: Thu, 02 Jan 2025 11:04:49 +0000
Message-ID: <370184.rc1900764335@nixpkgs.nixlore.dev>
In-Reply-To: <370184.patch.d7d59e137cdd@nixpkgs.nixlore.dev>
References: <370184@nixpkgs.nixlore.dev> <370184.patch.d7d59e137cdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370184#discussion_r1900764335
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/breakpointHook/attach.sh b/pkgs/by-name/br/breakpointHook/attach.sh
> @@ -0,0 +1,28 @@
> [...]
> +buildShell="$(getVar shell)"
> +# the debug shell will be started as interactive shell after sourcing /build/env-vars
> +debugShell="$(getVar debugShell)"
> +# to drop the user into the working directory at the point of failure
> +pwd="$(getVar PWD)"
> +
> +# enter the namespace of the failed build
> +exec nsenter --mount --target "$pid" "$buildShell" -c \

We can potentially add more namespaces, but I would say this is a good default:

```suggestion
exec nsenter --mount --net --target "$pid" "$buildShell" -c \
```
