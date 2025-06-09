From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/kutt: init module
Date: Mon, 09 Jun 2025 23:43:29 +0000
Message-ID: <415055.rc2136675676@nixpkgs.nixlore.dev>
In-Reply-To: <415055.rc2136611710@nixpkgs.nixlore.dev>
References: <415055@nixpkgs.nixlore.dev> <415055.rc2136611710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415055#discussion_r2136675676
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/kutt.nix b/nixos/modules/services/web-apps/kutt.nix
> @@ -0,0 +1,194 @@
> [...]
> +  pkgs,
> +  ...
> +}:
> +
> +let
> +  cfg = config.services.kutt;
> +
> +  settings = lib.attrsets.mapAttrs (name: value: toString value) (

Eta reduction is a concept found in functional languages like [Haskell](https://wiki.haskell.org/Eta_conversion) and Nix. Essentially creating a new function (via the `argument: value` syntax) just to directly call another function is redundant when you can just specify that function.

I don't think there's a shorter way to write `if isBool v then boolToString v else toString v`...
