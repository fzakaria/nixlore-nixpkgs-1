From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/systemd: update oomd configuration
Date: Wed, 03 Jan 2024 00:12:34 +0000
Message-ID: <273921.rc1439971549@nixpkgs.nixlore.dev>
In-Reply-To: <273921.patch.679a417a7a0c@nixpkgs.nixlore.dev>
References: <273921@nixpkgs.nixlore.dev> <273921.patch.679a417a7a0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273921#discussion_r1439971549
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

Those two lines have no effect because they do not have a section.

systemd logs the following:
```
/nix/store/yihiraprm1ys59xqyr0vcwl57zl588i9-user-units/slice.d/overrides.conf:1: Assignment outside of section. Ignoring.
```

According to other files it should probably be the [Slice] section
