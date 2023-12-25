From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gjs: remove dependency on gtk3 when tests are disabled; nixos/no-x-libs: add gjs
Date: Mon, 25 Dec 2023 20:43:51 +0000
Message-ID: <276773.rc1436151323@nixpkgs.nixlore.dev>
In-Reply-To: <276773.patch.945a05f5ab10@nixpkgs.nixlore.dev>
References: <276773@nixpkgs.nixlore.dev> <276773.patch.945a05f5ab10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276773#discussion_r1436151323
X-GitHub-Login: jtojnar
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

Installed tests are orthogonal to `doCheck`.
