From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xorg.libX11: fix compiling with llvm
Date: Thu, 25 Jul 2024 22:46:51 +0000
Message-ID: <329584.rc1692235401@nixpkgs.nixlore.dev>
In-Reply-To: <329584.rc1692232536@nixpkgs.nixlore.dev>
References: <329584@nixpkgs.nixlore.dev> <329584.rc1692232536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329584#discussion_r1692235401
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

I'm not sure, it's what worked to prevent weird errors with cpp on aarch64. Is there a way to make it match as expected but less opaque?
