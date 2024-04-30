From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Blender darwin
Date: Tue, 30 Apr 2024 01:06:34 +0000
Message-ID: <307833.rc1584005195@nixpkgs.nixlore.dev>
In-Reply-To: <307833.patch.442860880f7f@nixpkgs.nixlore.dev>
References: <307833@nixpkgs.nixlore.dev> <307833.patch.442860880f7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307833#discussion_r1584005195
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
> @@ -161,22 +167,25 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      "-DSSE2NEON_INCLUDE_DIR=${sse2neon}/lib"
>        # Blender supplies its own FindAlembic.cmake (incompatible with the Alembic-supplied config file)
> +      "-DALEMBIC_LIBRARY=${lib.getLib alembic}/lib/libAlembic.${
> +        if stdenv.isDarwin then "dylib" else "so"
> +      }"
>        "-DALEMBIC_INCLUDE_DIR=${lib.getDev alembic}/include"
> -      "-DALEMBIC_LIBRARY=${lib.getLib alembic}/lib/libAlembic.so"
> +      "-DMaterialX_DIR=${materialx}/lib/cmake/MaterialX"

Lots of changes here that apply to non-Darwin, why are they happening in this commit?
