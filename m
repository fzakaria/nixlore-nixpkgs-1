From: "rayanpiro" <rayanpiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.importCargoLock: Adding sparse protocol
Date: Wed, 17 Apr 2024 07:19:27 +0000
Message-ID: <304583.rc1568346729@nixpkgs.nixlore.dev>
In-Reply-To: <304583.rc1567825763@nixpkgs.nixlore.dev>
References: <304583@nixpkgs.nixlore.dev> <304583.rc1567825763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304583#discussion_r1568346729
X-GitHub-Login: rayanpiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/import-cargo-lock.nix b/pkgs/build-support/rust/import-cargo-lock.nix
> @@ -117,9 +119,13 @@ let
>        gitParts = parseGit pkg.source;
>        registryIndexUrl = lib.removePrefix "registry+" pkg.source;
>      in
> -      if lib.hasPrefix "registry+" pkg.source && builtins.hasAttr registryIndexUrl registries then
> +      if ( lib.hasPrefix "registry+" pkg.source && builtins.hasAttr registryIndexUrl registries )
> +        || ( lib.hasPrefix "sparse+" pkg.source && builtins.hasAttr pkg.source registries ) then

If in other files the common use is without spaces makes more sense, so it's modified.
