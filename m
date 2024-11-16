From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zigbee2mqtt: only add port to DeviceAllow if it is a device
Date: Sat, 16 Nov 2024 21:38:32 +0000
Message-ID: <356573.rc1845243006@nixpkgs.nixlore.dev>
In-Reply-To: <356573.patch.577e162073db@nixpkgs.nixlore.dev>
References: <356573@nixpkgs.nixlore.dev> <356573.patch.577e162073db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356573#discussion_r1845243006
X-GitHub-Login: mweinelt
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

```suggestion
        DeviceAllow = lib.optionals (lib.hasPrefix "/" cfg.settings.serial.port) [ cfg.settings.serial.port ];
```

I think we could go even that far, to allow any absolute path. URIs surely won't start with a slash.
