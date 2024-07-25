From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xorg.libX11: fix compiling with llvm
Date: Thu, 25 Jul 2024 22:54:58 +0000
Message-ID: <329584.rc1692242598@nixpkgs.nixlore.dev>
In-Reply-To: <329584.rc1692232536@nixpkgs.nixlore.dev>
References: <329584@nixpkgs.nixlore.dev> <329584.rc1692232536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329584#discussion_r1692242598
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/add-clang-cc-cflags-before.sh b/pkgs/build-support/cc-wrapper/add-clang-cc-cflags-before.sh
> @@ -6,6 +6,6 @@ for p in "${params[@]}"; do
>      esac
>  done
>  
> -if $needsTarget; then
> +if $needsTarget && [[ $0 != *cpp ]]; then

> 1. What is `$0` in this context?

Afaik, `$0` is always going to be executable name in a shell script.

We're needing this patch because without it, libX11 was failing to build on aarch64 because `-march=armv8-a` was being included and the LLVM cpp does not like that so it errors out.
