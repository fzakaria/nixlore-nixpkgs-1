From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pterodactyl-wings and nixos/pterodactyl-wings: init at 1.11.8
Date: Tue, 19 Mar 2024 17:29:48 +0000
Message-ID: <290495.rc1530806569@nixpkgs.nixlore.dev>
In-Reply-To: <290495.patch.0fceeb127701@nixpkgs.nixlore.dev>
References: <290495@nixpkgs.nixlore.dev> <290495.patch.0fceeb127701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290495#discussion_r1530806569
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/pterodactyl-wings.nix b/nixos/modules/services/games/pterodactyl-wings.nix
> @@ -0,0 +1,214 @@
> [...]
> +    warnings = lib.lists.optional (builtins.hasAttr "token" cfg.settings)
> +    ''
> +      A token has been defined at services.wings.settings.token.
> +      This exposes it in the world-readable nix store, and will be
> +      overridden by services.wings.tokenFile regardless.
> +     '';
> +
> +    virtualisation.docker.enable = lib.mkDefault true;

As the service probably breaks when this is disabled, we should not use mkDefault here
