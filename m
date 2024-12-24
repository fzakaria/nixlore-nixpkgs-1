From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] asusd: Support for multiple aura device configs
Date: Tue, 24 Dec 2024 11:59:21 +0000
Message-ID: <348226.rc1896691184@nixpkgs.nixlore.dev>
In-Reply-To: <348226.patch.1d2118f727f2@nixpkgs.nixlore.dev>
References: <348226@nixpkgs.nixlore.dev> <348226.patch.1d2118f727f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348226#discussion_r1896691184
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

We should be able to just do `cfg // { mode = "0644"; }` or similar here now?
