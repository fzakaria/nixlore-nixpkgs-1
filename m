From: "fmoda3" <fmoda3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] homebridge: init at 1.11.0; homebridge-config-ui-x: init at 5.1.0; nixos/homebridge: init
Date: Mon, 28 Apr 2025 18:40:50 +0000
Message-ID: <262427.rc2064295425@nixpkgs.nixlore.dev>
In-Reply-To: <262427.rc2063284223@nixpkgs.nixlore.dev>
References: <262427@nixpkgs.nixlore.dev> <262427.rc2063284223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262427#discussion_r2064295425
X-GitHub-Login: fmoda3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/homebridge.nix b/nixos/modules/services/home-automation/homebridge.nix
> @@ -0,0 +1,549 @@
> [...]
> +            });
> +          };
> +
> +          accessories = mkOption {
> +            description = "Homebridge Accessories";
> +            default = [ ];
> +            type = listOf (submodule {
> +              freeformType = settingsFormat.type;

So, essentially what I am trying to enforce here, is that _if_ `accessories` is specified, and the user provides it with a list of accessories, that those accessories are required to have a `type` and a `name`.  Each accessory can then have any other attributes unique to that accessory type.  Would my approach here achieve this goal?
