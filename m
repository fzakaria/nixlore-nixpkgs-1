From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qgis: add server support
Date: Thu, 12 Sep 2024 08:01:13 +0000
Message-ID: <267301.rc1756344581@nixpkgs.nixlore.dev>
In-Reply-To: <267301.patch.9067c29c9a6f@nixpkgs.nixlore.dev>
References: <267301@nixpkgs.nixlore.dev> <267301.patch.9067c29c9a6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267301#discussion_r1756344581
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/qgis/unwrapped-ltr.nix b/pkgs/applications/gis/qgis/unwrapped-ltr.nix
> @@ -152,26 +152,32 @@ in mkDerivation rec {
> [...]
>          gmajor = lib.versions.major grass.version;
>          gminor = lib.versions.minor grass.version;
>        in "-DGRASS_PREFIX${gmajor}=${grass}/grass${gmajor}${gminor}"
>      );
>  
>    dontWrapGApps = true; # wrapper params passed below
>  
> +  # 1. GRASS has to be availble on the command line even though we baked in

This typo was present before, but

```suggestion
  # 1. GRASS has to be available on the command line even though we baked in
```
