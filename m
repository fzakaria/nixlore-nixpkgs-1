From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnucap: fix overriding with overrideAttrs
Date: Tue, 17 Jun 2025 14:55:24 +0000
Message-ID: <417562.rc2152492624@nixpkgs.nixlore.dev>
In-Reply-To: <417562.patch.b1a2ad327bbd@nixpkgs.nixlore.dev>
References: <417562@nixpkgs.nixlore.dev> <417562.patch.b1a2ad327bbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417562#discussion_r2152492624
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnucap/package.nix b/pkgs/by-name/gn/gnucap/package.nix
> @@ -53,42 +35,59 @@ stdenv.mkDerivation {
> [...]
> -      propagatedBuildInputs = selectedPlugins;
> +    plugins = callPackage ./plugins.nix { };
> +    withPlugins =
> +      p:
> +      let
> +        gnucap = finalAttrs.finalPackage;
> +        selectedPlugins = p gnucap.plugins;
> +        wrapper = writeScript "gnucap" ''

this looks like it's doing `makeWrapper` or `makeBinaryWrapper` in a hand-rolled way
