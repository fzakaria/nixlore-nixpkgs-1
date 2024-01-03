From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/systemd: update oomd configuration
Date: Wed, 03 Jan 2024 01:46:09 +0000
Message-ID: <273921.rc1440001797@nixpkgs.nixlore.dev>
In-Reply-To: <273921.rc1439971549@nixpkgs.nixlore.dev>
References: <273921@nixpkgs.nixlore.dev> <273921.rc1439971549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273921#discussion_r1440001797
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/oomd.nix b/nixos/modules/system/boot/systemd/oomd.nix
> @@ -44,14 +48,23 @@ in {
> [...]
> +    systemd.slices."user-".sliceConfig = lib.mkIf cfg.enableUserSlices {
>        ManagedOOMMemoryPressure = "kill";
> -      ManagedOOMMemoryPressureLimit = "50%";
> +      ManagedOOMMemoryPressureLimit = "80%";
> +    };
> +    systemd.user.units."slice" = lib.mkIf cfg.enableUserSlices {
> +      text = ''
> +        ManagedOOMMemoryPressure=kill

Also fixed that in #278147
