From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] asusd: Support for multiple aura device configs
Date: Thu, 26 Dec 2024 06:07:57 +0000
Message-ID: <348226.rc1897661581@nixpkgs.nixlore.dev>
In-Reply-To: <348226.rc1896691184@nixpkgs.nixlore.dev>
References: <348226@nixpkgs.nixlore.dev> <348226.rc1896691184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348226#discussion_r1897661581
X-GitHub-Login: K900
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

Unfortunate.
