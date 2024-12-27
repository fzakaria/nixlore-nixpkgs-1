From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opengamepadui: init at 0.35.7
Date: Fri, 27 Dec 2024 06:02:11 +0000
Message-ID: <368017.rc1898283117@nixpkgs.nixlore.dev>
In-Reply-To: <368017.patch.931f637cfa1b@nixpkgs.nixlore.dev>
References: <368017@nixpkgs.nixlore.dev> <368017.patch.931f637cfa1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368017#discussion_r1898283117
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/opengamepadui.nix b/nixos/modules/programs/opengamepadui.nix
> @@ -0,0 +1,268 @@
> [...]
> +  cfg = config.programs.opengamepadui;
> +  gamescopeCfg = config.programs.gamescope;
> +
> +  opengamepadui-gamescope =
> +    let
> +      exports = builtins.attrValues (
> +        builtins.mapAttrs (n: v: "export ${n}=${v}") cfg.gamescopeSession.env
> +      );

```suggestion
      exports = lib.mapAttrsToList (n: v: "export ${n}=${v}") cfg.gamescopeSession.env;
```
