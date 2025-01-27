From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/immich: Add accelerationDevices config option for hardware acceleration
Date: Mon, 27 Jan 2025 22:56:01 +0000
Message-ID: <376339.rc1931290538@nixpkgs.nixlore.dev>
In-Reply-To: <376339.patch.c397110901d8@nixpkgs.nixlore.dev>
References: <376339@nixpkgs.nixlore.dev> <376339.patch.c397110901d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376339#discussion_r1931290538
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
> @@ -20,7 +20,10 @@ let
>      NoNewPrivileges = true;
>      PrivateUsers = true;
>      PrivateTmp = true;
> -    PrivateDevices = true;
> +    PrivateDevices = cfg.accelerationDevices == [ ];
> +    DeviceAllow = mkIf (
> +      cfg.accelerationDevices != [ ] && !lib.elem "*" cfg.accelerationDevices

```suggestion
    PrivateDevices = cfg.accelerationDevices == null;
    DeviceAllow = mkIf (
      cfg.accelerationDevices != null
```
