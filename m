From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchurl: add `unpacked` passthru
Date: Mon, 02 Jun 2025 19:30:37 +0000
Message-ID: <392938.rc2121992349@nixpkgs.nixlore.dev>
In-Reply-To: <392938.patch.c903654ffade@nixpkgs.nixlore.dev>
References: <392938@nixpkgs.nixlore.dev> <392938.patch.c903654ffade@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392938#discussion_r2121992349
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchurl/default.nix b/pkgs/build-support/fetchurl/default.nix
> @@ -273,6 +277,58 @@ stdenvNoCC.mkDerivation (
> [...]
> +              srcOnly {
> +                name = "${_finalAttrs.finalPackage.name}-unpacked";
> +                src = _finalAttrs.finalPackage;
> +                stdenv = stdenvNoCC;
> +                inherit preferLocalBuild;
> +                passthru = {
> +                  inherit url;
> +                } // passthru;

I note that if another attribute is added to passthru at line 278 or if another attribute set is merged on line 332, this attrset will need to change also.

It seems like there's a general need to produce "passthru, but without unpacked" in line 319 too.
