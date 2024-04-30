From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Blender darwin
Date: Tue, 30 Apr 2024 01:03:07 +0000
Message-ID: <307833.rc1584003890@nixpkgs.nixlore.dev>
In-Reply-To: <307833.patch.442860880f7f@nixpkgs.nixlore.dev>
References: <307833@nixpkgs.nixlore.dev> <307833.patch.442860880f7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307833#discussion_r1584003890
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
> @@ -114,15 +121,14 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -            --replace '${"$"}{PYTHON_LIBPATH}/site-packages/numpy' \
> -                      '${python3Packages.numpy}/${python3.sitePackages}/numpy'
> +            --replace-fail '${"$"}{LIBDIR}/materialx/' '${materialx}/'
> +          substituteInPlace build_files/cmake/platform/platform_apple.cmake \
> +            --replace-fail '${"$"}{LIBDIR}/brotli/lib/libbrotlicommon-static.a' \
> +                      '${lib.getLib brotli}/lib/libbrotlicommon.dylib' \
> +            --replace-fail '${"$"}{LIBDIR}/brotli/lib/libbrotlidec-static.a' \
> +                      '${lib.getLib brotli}/lib/libbrotlidec.dylib'

Consider doing the refactoring in a separate commit; diff is hard to parse as-is—took me a few passes to find the “real” differences.
