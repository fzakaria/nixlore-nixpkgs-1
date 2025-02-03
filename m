From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-alertmanager: init module
Date: Mon, 03 Feb 2025 00:52:44 +0000
Message-ID: <378966.rc1938640042@nixpkgs.nixlore.dev>
In-Reply-To: <378966.patch.ce90b7889c4a@nixpkgs.nixlore.dev>
References: <378966@nixpkgs.nixlore.dev> <378966.patch.ce90b7889c4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378966#discussion_r1938640042
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/matrix-alertmanager.nix b/nixos/modules/services/matrix/matrix-alertmanager.nix
> @@ -0,0 +1,71 @@
> [...]
> +  ...
> +}:
> +with lib;
> +let
> +  cfg = config.services.matrix-alertmanager;
> +in
> +{
> +  meta.maintainers = [ lib.maintainers.erethon ];

nit: we're already inside a `with lib` block, aren't we? Consider simplifying, or removing the `with` (I don't know if there are guidelines on when to use `with` in nixpkgs, but I personally find it distressing when it's used for anything other than very small scopes).
