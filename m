From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Blender darwin
Date: Tue, 30 Apr 2024 01:06:46 +0000
Message-ID: <307833.rc1584005262@nixpkgs.nixlore.dev>
In-Reply-To: <307833.patch.442860880f7f@nixpkgs.nixlore.dev>
References: <307833@nixpkgs.nixlore.dev> <307833.patch.442860880f7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307833#discussion_r1584005262
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
> @@ -161,22 +167,25 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      ]
> -    ++ lib.optionals stdenv.hostPlatform.isAarch64 [ "-DWITH_CYCLES_EMBREE=OFF" ]
>      ++ lib.optionals stdenv.isDarwin [
>        "-DLIBDIR=/does-not-exist"
> -      "-DWITH_CYCLES_OSL=OFF" # requires LLVM
> -      "-DWITH_OPENVDB=OFF" # OpenVDB currently doesn't build on darwin
> +      "-DWITH_USD=OFF" # currently fails on darwin
> +      "-DWITH_CYCLES_OSL=OFF" # causes segfault on aarch64-darwin

Why reordering? Needlessly complicates diff; and please keep alphabetical.
