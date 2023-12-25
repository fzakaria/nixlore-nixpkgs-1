From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gjs: remove dependency on gtk3 when tests are disabled; nixos/no-x-libs: add gjs
Date: Mon, 25 Dec 2023 23:43:07 +0000
Message-ID: <276773.rc1436167159@nixpkgs.nixlore.dev>
In-Reply-To: <276773.rc1436151323@nixpkgs.nixlore.dev>
References: <276773@nixpkgs.nixlore.dev> <276773.rc1436151323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276773#discussion_r1436167159
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gjs/default.nix b/pkgs/development/libraries/gjs/default.nix
> @@ -107,12 +107,12 @@ in stdenv.mkDerivation rec {
> [...]
> -    installedTestsSchemaDatadir="$installedTests/share/gsettings-schemas/${pname}-${version}"
> +    installedTestsSchemaDatadir="$installedTests/share/gsettings-schemas/gjs-${finalAttrs.version}"
>      mkdir -p "$installedTestsSchemaDatadir"
>      mv "$installedTests/share/glib-2.0" "$installedTestsSchemaDatadir"
>    '';
>  
> -  postFixup = ''
> +  postFixup = lib.optionalString finalAttrs.finalPackage.doCheck ''

I think this is safer instead of duplicating the condition from doCheck in case someone does an overwrite which uses doCheck = false like the nox overlay.
