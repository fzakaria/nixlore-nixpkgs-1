From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Tue, 18 Mar 2025 12:18:08 +0000
Message-ID: <367695.rc2000918856@nixpkgs.nixlore.dev>
In-Reply-To: <367695.patch.b03b26488c8d@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev> <367695.patch.b03b26488c8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#discussion_r2000918856
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/hipblas/default.nix b/pkgs/development/rocm-modules/6/hipblas/default.nix
> @@ -63,13 +85,16 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      # Upstream is migrating to amdclang++, it is likely this will be correct in next version bump
> +      #"-DCMAKE_CXX_COMPILER=${lib.getBin clr}/bin/amdclang++"
>        # Manually define CMAKE_INSTALL_<DIR>
>        # See: https://github.com/NixOS/nixpkgs/pull/197838
>        "-DCMAKE_INSTALL_BINDIR=bin"
>        "-DCMAKE_INSTALL_LIBDIR=lib"
>        "-DCMAKE_INSTALL_INCLUDEDIR=include"
> +      "-DAMDGPU_TARGETS=${rocblas.amdgpu_targets}" # FIXME:

Was there a comment supposed to go after the FIXME?
