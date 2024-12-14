From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/conduwuit: init
Date: Sat, 14 Dec 2024 05:35:18 +0000
Message-ID: <353651.rc1884817633@nixpkgs.nixlore.dev>
In-Reply-To: <353651.patch.5161dce85569@nixpkgs.nixlore.dev>
References: <353651@nixpkgs.nixlore.dev> <353651.patch.5161dce85569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353651#discussion_r1884817633
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/conduwuit.nix b/nixos/modules/services/matrix/conduwuit.nix
> @@ -0,0 +1,280 @@
> [...]
> +  cfg = config.services.conduwuit;
> +  defaultUser = "conduwuit";
> +  defaultGroup = "conduwuit";
> +
> +  format = pkgs.formats.toml { };
> +  # TOML does not allow null values, so we just omit those fields
> +  filteredSettings = lib.converge (lib.filterAttrsRecursive (_: v: v != null)) cfg.settings;
> +  configFile = format.generate "conduwuit.toml" filteredSettings;

```suggestion
  configFile = format.generate "conduwuit.toml" cfg.settings;
```
