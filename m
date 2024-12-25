From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] asusd: Support for multiple aura device configs
Date: Wed, 25 Dec 2024 16:27:30 +0000
Message-ID: <348226.rc1897419342@nixpkgs.nixlore.dev>
In-Reply-To: <348226.rc1896691184@nixpkgs.nixlore.dev>
References: <348226@nixpkgs.nixlore.dev> <348226.rc1896691184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348226#discussion_r1897419342
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/asusd.nix b/nixos/modules/services/hardware/asusd.nix
> @@ -86,19 +122,23 @@ in
> [...]
>          maybeConfig =
>            name: cfg:
> -          lib.mkIf (cfg != null) {
> -            source = pkgs.writeText name cfg;
> -            mode = "0644";
> -          };
> +          lib.mkIf (cfg != null) (
> +            (if (cfg.source != null) then { source = cfg.source; } else { text = cfg.text; })

This doesn't work: to determine whether to use the `text` attr, the `environment.etc` tests for the presence of the `source` attr in the passed set. The `submodule` type always creates the `source` attr even when not passed. Currently it sets it to `null`, but even if we delete the default value it will be set to a thunk that aborts evaluation with a message that required parameter was not provided.
