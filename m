From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xorg.libX11: fix compiling with llvm
Date: Thu, 25 Jul 2024 22:43:53 +0000
Message-ID: <329584.rc1692232536@nixpkgs.nixlore.dev>
In-Reply-To: <329584.patch.3c6127cf0129@nixpkgs.nixlore.dev>
References: <329584@nixpkgs.nixlore.dev> <329584.patch.3c6127cf0129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329584#discussion_r1692232536
X-GitHub-Login: philiptaron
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

This is pretty opaque. Under what conditions would `$0` not match the result of shell expanding `*cpp` in the current directory? Why is that the correct test?
