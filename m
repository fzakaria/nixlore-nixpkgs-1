From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] nixos/auto-upgrade: introduce the concept of desync, for often-failing packages
Date: Wed, 26 Feb 2025 17:53:33 +0000
Message-ID: <385143.rc1972080136@nixpkgs.nixlore.dev>
In-Reply-To: <385143.rc1970855169@nixpkgs.nixlore.dev>
References: <385143@nixpkgs.nixlore.dev> <385143.rc1970855169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385143#discussion_r1972080136
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
> @@ -174,6 +252,233 @@ in
> [...]
> +                description = "Default path to use for the nixpkgs";
> +                type = lib.types.path;
> +              };
> +
> +              options.overlays = lib.mkOption {
> +                default = [ ];
> +                description = "Overlays to add to the nixpkgs evaluation for this desync";
> +                # TODO: when upstreaming, factor out with the `overlayType` in nixos/modules/misc/nixpkgs.nix by putting it in lib/types.nix

Thank you! I had completely forgotten about this `TODO`, that I couldn't do initially as I overrode the module locally :smile:
