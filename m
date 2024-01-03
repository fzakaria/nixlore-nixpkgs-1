From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gjs: remove dependency on gtk3 when tests are disabled; nixos/no-x-libs: add gjs
Date: Wed, 03 Jan 2024 06:35:21 +0000
Message-ID: <276773.rc1440113806@nixpkgs.nixlore.dev>
In-Reply-To: <276773.rc1436151323@nixpkgs.nixlore.dev>
References: <276773@nixpkgs.nixlore.dev> <276773.rc1436151323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276773#discussion_r1440113806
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

They are. But installed tests are a separate build output that will be executed by host and need a different way to declare dependencies than build tests.
