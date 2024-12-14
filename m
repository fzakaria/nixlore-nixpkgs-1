From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/conduwuit: init
Date: Sat, 14 Dec 2024 09:52:20 +0000
Message-ID: <353651.rc1885002809@nixpkgs.nixlore.dev>
In-Reply-To: <353651.rc1884817183@nixpkgs.nixlore.dev>
References: <353651@nixpkgs.nixlore.dev> <353651.rc1884817183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353651#discussion_r1885002809
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/conduwuit.nix b/nixos/modules/services/matrix/conduwuit.nix
> @@ -0,0 +1,280 @@
> [...]
> +let
> +  cfg = config.services.conduwuit;
> +  defaultUser = "conduwuit";
> +  defaultGroup = "conduwuit";
> +
> +  format = pkgs.formats.toml { };
> +  # TOML does not allow null values, so we just omit those fields
> +  filteredSettings = lib.converge (lib.filterAttrsRecursive (_: v: v != null)) cfg.settings;

Good idea, thanks!
