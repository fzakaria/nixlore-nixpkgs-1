From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/systemd/initrd:_disable_emergency_mode_if?= =?utf-8?q?_there_are_no_actions_=E2=80=A6?=
Date: Tue, 26 Mar 2024 18:41:42 +0000
Message-ID: <297222.rc1539905215@nixpkgs.nixlore.dev>
In-Reply-To: <297222.patch.2b55567fc191@nixpkgs.nixlore.dev>
References: <297222@nixpkgs.nixlore.dev> <297222.patch.2b55567fc191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297222#discussion_r1539905215
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
> @@ -584,5 +584,8 @@ in {
>          serviceConfig.Type = "oneshot";
>        };
>      };
> +
> +    # disable emergency mode if the user cannot interact with it
> +    systemd.enableEmergencyMode = lib.mkIf (cfg.emergencyAccess == false) false;

`nixos/modules/system/boot/systemd/initrd.nix` says this:

```nix
    emergencyAccess = mkOption {
      type = with types; oneOf [ bool (nullOr (passwdEntry str)) ];
```

Should this be testing for null too? Actually, what does `null` even mean? Based on the type, it looks like that's allowed as well.
