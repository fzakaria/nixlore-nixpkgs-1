From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Blender darwin
Date: Wed, 01 May 2024 06:58:29 +0000
Message-ID: <307833.rc1585951109@nixpkgs.nixlore.dev>
In-Reply-To: <307833.patch.442860880f7f@nixpkgs.nixlore.dev>
References: <307833@nixpkgs.nixlore.dev> <307833.patch.442860880f7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307833#discussion_r1585951109
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
> @@ -164,19 +168,22 @@ stdenv.mkDerivation (finalAttrs: {
>  
>        # Blender supplies its own FindAlembic.cmake (incompatible with the Alembic-supplied config file)
>        "-DALEMBIC_INCLUDE_DIR=${lib.getDev alembic}/include"
> -      "-DALEMBIC_LIBRARY=${lib.getLib alembic}/lib/libAlembic.so"
> +      "-DALEMBIC_LIBRARY=${lib.getLib alembic}/lib/libAlembic.${
> +        if stdenv.isDarwin then "dylib" else "so"
> +      }"

I think `stdenv.hostPlatform.extensions.sharedLibrary` could be very helpful here:
```suggestion
      "-DALEMBIC_LIBRARY=${lib.getLib alembic}/lib/libAlembic${stdenv.hostPlatform.extensions.sharedLibrary}"
```
