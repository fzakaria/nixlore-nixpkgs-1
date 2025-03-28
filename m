From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/bitbox-bridge: init
Date: Fri, 28 Mar 2025 05:02:48 +0000
Message-ID: <392817.rc2017924926@nixpkgs.nixlore.dev>
In-Reply-To: <392817.rc2017041597@nixpkgs.nixlore.dev>
References: <392817@nixpkgs.nixlore.dev> <392817.rc2017041597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392817#discussion_r2017924926
X-GitHub-Login: JohnRTitor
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

Please use mkEnableOption. You can still enable it by default by setting the override, just like how I did.
