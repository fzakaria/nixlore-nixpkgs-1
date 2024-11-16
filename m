From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zigbee2mqtt: only add port to DeviceAllow if it is a device
Date: Sat, 16 Nov 2024 21:48:27 +0000
Message-ID: <356573.rc1845246776@nixpkgs.nixlore.dev>
In-Reply-To: <356573.rc1845243006@nixpkgs.nixlore.dev>
References: <356573@nixpkgs.nixlore.dev> <356573.rc1845243006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356573#discussion_r1845246776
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
> +        DeviceAllow = lib.optionals (lib.hasPrefix "/dev/" cfg.settings.serial.port) [ cfg.settings.serial.port ];

Yea that seems fine. I can’t think of a scenario where it would be wrong, and certainly folks *could* mount devfs elsewhere or be doing something else “odd”. FWIW grepping there are prior-art examples of both cases in nixpkgs, so I could go either way (though plenty assumes devices are in `/dev`). Anyway, changed.
