From: "e042" <e042@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/kutt: init module
Date: Mon, 09 Jun 2025 23:26:56 +0000
Message-ID: <415055.rc2136664344@nixpkgs.nixlore.dev>
In-Reply-To: <415055.rc2136611710@nixpkgs.nixlore.dev>
References: <415055@nixpkgs.nixlore.dev> <415055.rc2136611710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415055#discussion_r2136664344
X-GitHub-Login: e042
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

Is there any documentation about eta-reduction? I added an if/else clause with `name: value: ...` to handle booleans, but is there a better way? Didn't found something in the docs
