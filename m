From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gccNGPackages: init
Date: Mon, 07 Jul 2025 21:30:59 +0000
Message-ID: <414299.rc2191040723@nixpkgs.nixlore.dev>
In-Reply-To: <414299.rc2191034559@nixpkgs.nixlore.dev>
References: <414299@nixpkgs.nixlore.dev> <414299.rc2191034559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414299#discussion_r2191040723
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/ng/common/gcc/default.nix b/pkgs/development/compilers/gcc/ng/common/gcc/default.nix
> @@ -0,0 +1,246 @@
> [...]
> +      cp ${buildGccPackages.libiberty}/lib/libiberty.a "$buildRoot/libiberty"
> +      cp ${buildGccPackages.libiberty}/lib/libiberty_pic.a "$buildRoot/libiberty/pic/libiberty.a"
> +      touch "$buildRoot/libiberty/stamp-noasandir"
> +      touch "$buildRoot/libiberty/stamp-h"
> +      touch "$buildRoot/libiberty/stamp-picdir"
> +
> +      mkdir -p "$buildRoot/build-${stdenv.hostPlatform.config}"
> +      cp -r "$buildRoot/libiberty" "$buildRoot/build-${stdenv.hostPlatform.config}/libiberty"

This is a new thing to help minimize build times, I was able to save about 3 minutes by using a Nix built set of libraries. My hope is that later on, we can explicitly get GCC to not build it without forcing it like I did.
