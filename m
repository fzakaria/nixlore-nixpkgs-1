From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubedock: init at 0.14.1
Date: Sun, 19 Nov 2023 17:14:13 +0000
Message-ID: <268352.rc1398460200@nixpkgs.nixlore.dev>
In-Reply-To: <268352.rc1398443919@nixpkgs.nixlore.dev>
References: <268352@nixpkgs.nixlore.dev> <268352.rc1398443919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268352#discussion_r1398460200
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/kubedock/default.nix b/pkgs/development/tools/kubedock/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  };
> +
> +  vendorHash = "sha256-4X4v40c4J5SPwj53Zk+j+A9k0RkHGwqz128E+FnLr1c=";
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X github.com/joyrex2001/kubedock/internal/config.Build=${gitref}"

Not sure what you mean? this is what I get from running it on docker:
```
$ docker run --rm joyrex2001/kubedock version
-------------------------------------------------
kubedock
-------------------------------------------------
version: 0.14.1-7-g06b1305
date:    20231118-124310
build:   06b1305d9ffc318eca4e8f9f7840b38f71a6692e
-------------------------------------------------
```
That build value points to commit https://github.com/joyrex2001/kubedock/commit/06b1305d9ffc318eca4e8f9f7840b38f71a6692e

The build upstream sets this in https://github.com/joyrex2001/kubedock/blob/5aad204a72fcd45b1540ed443d7cfff2fed9ece0/Makefile#L2

Without this it prints `<undef>`
