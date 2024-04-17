From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add nixos-needsreboot to NixOS
Date: Wed, 17 Apr 2024 03:50:28 +0000
Message-ID: <303764.rc1568179523@nixpkgs.nixlore.dev>
In-Reply-To: <303764.rc1563942537@nixpkgs.nixlore.dev>
References: <303764@nixpkgs.nixlore.dev> <303764.rc1563942537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303764#discussion_r1568179523
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nixos-needsreboot.nix b/nixos/modules/services/misc/nixos-needsreboot.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  config = lib.mkIf cfg.enable {
> +    systemd.services.nixos-needsreboot = {
> +      description = "Determine if you need to reboot your NixOS machine";
> +      requires = [ "nixos-upgrade.service" ];
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig = {
> +        ExecStart = "${pkgs.nixos-needsreboot}/bin/nixos-needsreboot";

Yes.
```suggestion
ExecStart = lib.getExe pkgs.nixos-needsreboot;
```
