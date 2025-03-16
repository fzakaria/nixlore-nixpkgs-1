From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_pkgs/development/compilers/llvm/common/default.?= =?utf-8?q?nix:_move_patches_into=E2=80=A6?=
Date: Sun, 16 Mar 2025 06:12:15 +0000
Message-ID: <389658.rc1997494930@nixpkgs.nixlore.dev>
In-Reply-To: <389658.rc1996016295@nixpkgs.nixlore.dev>
References: <389658@nixpkgs.nixlore.dev> <389658.rc1996016295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389658#discussion_r1997494930
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/default.nix b/pkgs/development/compilers/llvm/common/default.nix
> @@ -80,232 +81,7 @@ let
> [...]
> -              "libclc/use-default-paths.patch" = [
> -                {
> -                  after = "19";
> -                  path = ../19;
> -                }
> -              ];
> -            };
> +            patches = args.patches or import ./patches.nix;

Done, thanks for the suggestion. I made it even apply at the toplevel of LLVM so someone could theoretically import & override everything.
