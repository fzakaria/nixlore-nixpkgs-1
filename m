From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add nixos/ly module and package update
Date: Sat, 23 Mar 2024 17:15:07 +0000
Message-ID: <297434.rc1536663992@nixpkgs.nixlore.dev>
In-Reply-To: <297434@nixpkgs.nixlore.dev>
References: <297434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297434#discussion_r1536663992
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/ly.nix b/nixos/modules/services/x11/display-managers/ly.nix
> @@ -0,0 +1,149 @@
> +{ config, lib, pkgs, ... }:
> +
> +let
> +  xcfg = config.services.xserver;
> +  dmcfg = xcfg.displayManager;
> +  cfg = dmcfg.ly;
> +  xEnv = config.systemd.services.display-manager.environment;

```suggestion
  xcfg = config.services.xserver;
  dmcfg = config.services.xserver.displayManager;
  cfg = config.services.displayManager.ly;
  xEnv = config.systemd.services.display-manager.environment;
```
eg this. Also this makes it easier to rebase against the displayManager changes done in on of my sddm PRs.
