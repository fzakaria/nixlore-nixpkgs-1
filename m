From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add nixos-needsreboot to NixOS
Date: Sat, 13 Apr 2024 10:37:08 +0000
Message-ID: <303764.rc1563942537@nixpkgs.nixlore.dev>
In-Reply-To: <303764.patch.ab78d0e4e131@nixpkgs.nixlore.dev>
References: <303764@nixpkgs.nixlore.dev> <303764.patch.ab78d0e4e131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303764#discussion_r1563942537
X-GitHub-Login: SuperSandro2000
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

We can use lib.getExe here
