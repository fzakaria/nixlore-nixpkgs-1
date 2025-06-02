From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchurl: add `unpacked` passthru
Date: Mon, 02 Jun 2025 22:53:13 +0000
Message-ID: <392938.rc2122294535@nixpkgs.nixlore.dev>
In-Reply-To: <392938.rc2121992349@nixpkgs.nixlore.dev>
References: <392938@nixpkgs.nixlore.dev> <392938.rc2121992349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392938#discussion_r2122294535
X-GitHub-Login: pbsds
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

The most robust solution is a recursive merge, but I really don't want to add that eval overhead to fetchurl.
