From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/openrazer: add additional battery notifier options
Date: Fri, 03 May 2024 22:27:33 +0000
Message-ID: <273761.rc1589772399@nixpkgs.nixlore.dev>
In-Reply-To: <273761.patch.e4af581d2f09@nixpkgs.nixlore.dev>
References: <273761@nixpkgs.nixlore.dev> <273761.patch.e4af581d2f09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273761#discussion_r1589772399
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/openrazer.nix b/nixos/modules/hardware/openrazer.nix
> @@ -107,6 +144,13 @@ in
> [...]
>  
>    config = mkIf cfg.enable {
> +    warnings = flatten [
> +      (optional cfg.mouseBatteryNotifier ''
> +        The option openrazer.mouseBatteryNotifier is deprecated.
> +        Please use openrazer.batteryNotifier instead to enable and configure battery notifications.
> +      '')
> +    ];

Since the `services.openrazer.mouseBatteryNotifier` (also note `services.` is missing) is true by default, this warning is displayed in the default configuration, which is not great.

mkRenamedOptionModule should have been used here, since the setting is a 1-to-1 mapping to the new setting.
