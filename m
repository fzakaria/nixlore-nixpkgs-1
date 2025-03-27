From: "izelnakri" <izelnakri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/bitbox-bridge: init
Date: Thu, 27 Mar 2025 16:49:13 +0000
Message-ID: <392817.rc2017130460@nixpkgs.nixlore.dev>
In-Reply-To: <392817.rc2017041597@nixpkgs.nixlore.dev>
References: <392817@nixpkgs.nixlore.dev> <392817.rc2017041597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392817#discussion_r2017130460
X-GitHub-Login: izelnakri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/bitbox-bridge.nix b/nixos/modules/services/hardware/bitbox-bridge.nix
> @@ -0,0 +1,73 @@
> [...]
> +        type = lib.types.bool;
> +        default = true;
> +        example = false;
> +        description = ''
> +          Run bitbox-bridge.service only when hardware wallet is plugged, also registers the systemd device unit.
> +          This option is enabled by default to save power, when false, bitbox-bridge service runs all the time instead.
> +        '';;
> +      };

I've changed the logic to make `services.bitbox-bridge.runOnMount = true` by default, seems like a better default to conserve power/battery. Let me know if you still think we should change it ;)
