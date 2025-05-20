From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] vtk: 9.2.6 -> 9.4.2
Date: Tue, 20 May 2025 07:32:25 +0000
Message-ID: <407910.rc2097203732@nixpkgs.nixlore.dev>
In-Reply-To: <407910.rc2097190543@nixpkgs.nixlore.dev>
References: <407910@nixpkgs.nixlore.dev> <407910.rc2097190543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407910#discussion_r2097203732
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixGLMesaHook/package.nix b/pkgs/by-name/ni/nixGLMesaHook/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +    name = "nixGLMesaHook";
> +
> +    substitutions = {
> +      libgl_driver_path = "${lib.makeSearchPathOutput "lib" "lib/dri" mesa-drivers}";
> +      ld_library_path = "${lib.makeLibraryPath mesa-drivers}:${glxindirect}/lib";
> +      egl_vendor_dir = "${mesa}/share/glvnd/egl_vendor.d";
> +    };
> +  } ./nixgl-mesa-hook.sh

Thanks, i will use mesa.llvmpipeHook.

Btw, can mesa keep a symlink libGLX_indirect.so.0 to libGLX_mesa.so.o for compatiblity running X server on windos system.
