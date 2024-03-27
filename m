From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] makeFontsConf: refactor for readibility
Date: Wed, 27 Mar 2024 21:35:46 +0000
Message-ID: <299220.rc1542076808@nixpkgs.nixlore.dev>
In-Reply-To: <299220.patch.3c2246e8feeb@nixpkgs.nixlore.dev>
References: <299220@nixpkgs.nixlore.dev> <299220.patch.3c2246e8feeb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299220#discussion_r1542076808
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fontconfig/make-fonts-conf.nix b/pkgs/development/libraries/fontconfig/make-fonts-conf.nix
> @@ -1,5 +1,10 @@
> -{ runCommand, stdenv, lib, libxslt, fontconfig, dejavu_fonts, fontDirectories
> -, impureFontDirectories ? [
> +{ runCommand, stdenv, lib, libxslt, fontconfig, dejavu_fonts }:
> +
> +{
> +  # an array of fonts, e.g. `[ pkgs.dejavu_fonts.minimal ]`
> +
> +  fontDirectories

Better to just make `makeFontsConf` 100% backward compatible:
```suggestion
  fontconfig ? fontconfig
,  fontDirectories
```
