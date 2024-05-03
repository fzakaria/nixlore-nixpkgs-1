From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/openrazer: add additional battery notifier options
Date: Fri, 03 May 2024 22:27:57 +0000
Message-ID: <273761.rc1589772547@nixpkgs.nixlore.dev>
In-Reply-To: <273761.patch.e4af581d2f09@nixpkgs.nixlore.dev>
References: <273761@nixpkgs.nixlore.dev> <273761.patch.e4af581d2f09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273761#discussion_r1589772547
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/openrazer.nix b/nixos/modules/hardware/openrazer.nix
> @@ -19,7 +19,9 @@ let
>        [Startup]
>        sync_effects_enabled = ${toPyBoolStr cfg.syncEffectsEnabled}
>        devices_off_on_screensaver = ${toPyBoolStr cfg.devicesOffOnScreensaver}
> -      mouse_battery_notifier = ${toPyBoolStr cfg.mouseBatteryNotifier}
> +      battery_notifier = ${toPyBoolStr (cfg.mouseBatteryNotifier || cfg.batteryNotifier.enable)}

If we are using mkRenamedOptionModule like hinted below, we can also remove the mouseBatteryNotifier and the option.
