From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_pkgs/development/compilers/llvm/common/default.?= =?utf-8?q?nix:_move_patches_into=E2=80=A6?=
Date: Fri, 14 Mar 2025 17:49:13 +0000
Message-ID: <389658.rc1996019754@nixpkgs.nixlore.dev>
In-Reply-To: <389658.rc1996016295@nixpkgs.nixlore.dev>
References: <389658@nixpkgs.nixlore.dev> <389658.rc1996016295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389658#discussion_r1996019754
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

I'm not sure I understand what you're meaning. Mind prototyping the Nix expression?

> Are all the patches specified here?

Yes, we load all patches from the `patches.nix`.

> My comment is written quick-fire assuming so; it might need more holistic consideration if not.

Might be good to have more feedback on this.
