From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ly: 1.0.3 -> 1.1.0
Date: Tue, 10 Jun 2025 21:13:49 +0000
Message-ID: <414490.rc2138778104@nixpkgs.nixlore.dev>
In-Reply-To: <414490.patch.17260c31264e@nixpkgs.nixlore.dev>
References: <414490@nixpkgs.nixlore.dev> <414490.patch.17260c31264e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414490#discussion_r2138778104
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/ly.nix b/nixos/modules/services/display-managers/ly.nix
> @@ -12,7 +12,7 @@ let
>    cfg = config.services.displayManager.ly;
>    xEnv = config.systemd.services.display-manager.environment;
>  
> -  ly = cfg.package;
> +  ly = cfg.package.overrideAttrs { x11Support = cfg.x11Support; };

```suggestion
  ly = cfg.package.override { x11Support = cfg.x11Support; };
```
