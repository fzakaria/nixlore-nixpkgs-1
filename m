From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add nixos-needsreboot to NixOS
Date: Thu, 18 Apr 2024 01:53:08 +0000
Message-ID: <303764.rc1569790085@nixpkgs.nixlore.dev>
In-Reply-To: <303764.rc1568180895@nixpkgs.nixlore.dev>
References: <303764@nixpkgs.nixlore.dev> <303764.rc1568180895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303764#discussion_r1569790085
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nixos-needsreboot.nix b/nixos/modules/services/misc/nixos-needsreboot.nix
> @@ -0,0 +1,24 @@
> [...]
> +      enable = lib.mkEnableOption "nixos-needsreboot, which determines if you need to reboot your NixOS machine";
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    systemd.services.nixos-needsreboot = {
> +      description = "Determine if you need to reboot your NixOS machine";
> +      requires = [ "nixos-upgrade.service" ];

Interesting, in which case, `options` is no longer needed?

```diff
-  config = lib.mkIf cfg.enable {
+  config = config.system.autoUpgrade.enable {
```
