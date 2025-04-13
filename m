From: "pta2002" <pta2002@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] homebridge: init at 1.11.0; homebridge-config-ui-x: init at 5.1.0; nixos/homebridge: init
Date: Sun, 13 Apr 2025 11:27:38 +0000
Message-ID: <262427.rc2041103785@nixpkgs.nixlore.dev>
In-Reply-To: <262427.patch.d8fb994c9774@nixpkgs.nixlore.dev>
References: <262427@nixpkgs.nixlore.dev> <262427.patch.d8fb994c9774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262427#discussion_r2041103785
X-GitHub-Login: pta2002
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/homebridge.nix b/nixos/modules/services/home-automation/homebridge.nix
> @@ -0,0 +1,756 @@
> [...]
> +    # }
> +
> +    enable = mkEnableOption "Homebridge: Homekit home automation";
> +
> +    bridge = mkOption {
> +      description = "Homebridge Bridge options";
> +      default = { };
> +      type = submodule {

For both this and the UI settings, I would suggest you use the `freeformType` setting here, to make your life easier when converting to JSON. It also means that this can expand without you having to manually add settings here for everything.

[Here's a recent example I did](https://github.com/NixOS/nixpkgs/blob/32ba344ba1bcf64ebfeaf742f88aa3f0c581e9fa/nixos/modules/services/torrent/cross-seed.nix#L45-L96)
