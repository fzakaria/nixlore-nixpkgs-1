From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add nixos-needsreboot to NixOS
Date: Tue, 30 Apr 2024 11:57:58 +0000
Message-ID: <303764.rc1584672534@nixpkgs.nixlore.dev>
In-Reply-To: <303764.patch.ab78d0e4e131@nixpkgs.nixlore.dev>
References: <303764@nixpkgs.nixlore.dev> <303764.patch.ab78d0e4e131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303764#discussion_r1584672534
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nixos-needsreboot.nix b/nixos/modules/services/misc/nixos-needsreboot.nix
> @@ -0,0 +1,29 @@
> [...]
> +    services.nixos-needsreboot = {
> +      enable = lib.mkEnableOption "nixos-needsreboot, which determines if you need to reboot your NixOS machine";
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    assertions = [{
> +      assertion = config.system.autoUpgrade.enable == true;

```suggestion
      assertion = config.system.autoUpgrade.enable;
```
