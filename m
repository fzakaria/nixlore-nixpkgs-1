From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zigbee2mqtt: only add port to DeviceAllow if it is a device
Date: Sat, 16 Nov 2024 21:37:45 +0000
Message-ID: <356573.rc1845242931@nixpkgs.nixlore.dev>
In-Reply-To: <356573.rc1845242773@nixpkgs.nixlore.dev>
References: <356573@nixpkgs.nixlore.dev> <356573.rc1845242773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356573#discussion_r1845242931
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/zigbee2mqtt.nix b/nixos/modules/services/home-automation/zigbee2mqtt.nix
> @@ -76,9 +76,7 @@ in
>  
>          # Hardening
>          CapabilityBoundingSet = "";
> -        DeviceAllow = [
> -          config.services.zigbee2mqtt.settings.serial.port
> -        ];
> +        DeviceAllow = let port = cfg.settings.serial.port; in lib.optional (lib.hasPrefix "/dev/" port) port;

Done.
