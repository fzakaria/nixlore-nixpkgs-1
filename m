From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/kutt: init module
Date: Mon, 09 Jun 2025 22:41:24 +0000
Message-ID: <415055.rc2136611710@nixpkgs.nixlore.dev>
In-Reply-To: <415055.patch.a3ea2d87e74c@nixpkgs.nixlore.dev>
References: <415055@nixpkgs.nixlore.dev> <415055.patch.a3ea2d87e74c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415055#discussion_r2136611710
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

`value: toString value` is just `toString` (eta-reduction), though note that when a boolean value is passed to `toString` it does *not* do what you think it does (`toString false == ""`, `toString true == "1"`) so you might want to use `lib.boolToString` instead for boolean values
```suggestion
  settings = lib.attrsets.mapAttrs (_: toString) (
```
