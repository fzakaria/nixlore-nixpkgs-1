From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/openrazer: allow to configure packages
Date: Tue, 31 Mar 2026 16:05:17 +0000
Message-ID: <394300.rc3016875908@nixpkgs.nixlore.dev>
In-Reply-To: <394300.patch.31ee0ef9843e@nixpkgs.nixlore.dev>
References: <394300@nixpkgs.nixlore.dev> <394300.patch.31ee0ef9843e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394300#discussion_r3016875908
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/openrazer.nix b/nixos/modules/hardware/openrazer.nix
> @@ -145,14 +159,14 @@ in
> [...]
> -    boot.extraModulePackages = [ kernelPackages.openrazer ];
> +    boot.extraModulePackages = [ cfg.packages.kernel ];
>      boot.kernelModules = drivers;
>  
>      # Makes the man pages available so you can successfully run
>      # > systemctl --user help openrazer-daemon
> -    environment.systemPackages = [ pkgs.python3Packages.openrazer-daemon.man ];
> +    environment.systemPackages = lib.optional (cfg.packages.daemon ? man) cfg.packages.daemon.man;

```suggestion
    environment.systemPackages = lib.mkIf (cfg.packages.daemon ? man) cfg.packages.daemon.man;
```
