From: "phodina" <phodina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtabmap: 0.21.4.1 -> 0.21.13
Date: Thu, 01 May 2025 07:06:37 +0000
Message-ID: <403078.rc2069921036@nixpkgs.nixlore.dev>
In-Reply-To: <403078.rc2068962824@nixpkgs.nixlore.dev>
References: <403078@nixpkgs.nixlore.dev> <403078.rc2068962824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403078#discussion_r2069921036
X-GitHub-Login: phodina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rt/rtabmap/package.nix b/pkgs/by-name/rt/rtabmap/package.nix
> @@ -76,8 +69,35 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    #      sed -i 's/~UThreadC<void>()/~UThreadC()/g' utilite/include/rtabmap/utilite/Posix/UThreadC.h
> +    #      sed -i 's/UThreadC<void>()/UThreadC()/g' utilite/include/rtabmap/utilite/Posix/UThreadC.h
> +    #    '';
> +    #  in [
> +    [
> +      "-Wno-dev"
> +      "-DVTK_QT_VERSION=5"
> +      "-DVTK_DIR=${vtkWithQt5}/lib/cmake/vtk-${lib.versions.majorMinor vtkWithQt5.version}"

Refactored
