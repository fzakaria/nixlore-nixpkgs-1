From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gccNGPackages: init
Date: Mon, 07 Jul 2025 21:25:26 +0000
Message-ID: <414299.rc2191034559@nixpkgs.nixlore.dev>
In-Reply-To: <414299.patch.e51bc1ab23bb@nixpkgs.nixlore.dev>
References: <414299@nixpkgs.nixlore.dev> <414299.patch.e51bc1ab23bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414299#discussion_r2191034559
X-GitHub-Login: Ericson2314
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

Did we have this before? What exactly is going on? Seems like this should be not `buildGccPackages` but the same package set as GCC itself? At least if GCC is going to link these?

Is this the top-level configure you are using? can we use a GCC subdir instead to avoid some of this?
