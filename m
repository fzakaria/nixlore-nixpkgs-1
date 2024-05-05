From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/openrazer: properly rename mouseBatteryNotifier option
Date: Sun, 05 May 2024 21:21:39 +0000
Message-ID: <308904.rc1590417407@nixpkgs.nixlore.dev>
In-Reply-To: <308904.patch.b2fd3016038c@nixpkgs.nixlore.dev>
References: <308904@nixpkgs.nixlore.dev> <308904.patch.b2fd3016038c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308904#discussion_r1590417407
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/openrazer.nix b/nixos/modules/hardware/openrazer.nix
> @@ -143,14 +135,11 @@ in
> [...]
> -    warnings = flatten [
> -      (optional cfg.mouseBatteryNotifier ''
> -        The option openrazer.mouseBatteryNotifier is deprecated.
> -        Please use openrazer.batteryNotifier instead to enable and configure battery notifications.
> -      '')
> -    ];
> +  imports = [
> +    (mkRenamedOptionModule [ "hardware" "openrazer" "mouseBatteryNotifier" ] [ "hardware" "openrazer" "batteryNotifier" ])

```suggestion
    (mkRenamedOptionModule [ "hardware" "openrazer" "mouseBatteryNotifier" ] [ "hardware" "openrazer" "batteryNotifier" "enable" ])
```
