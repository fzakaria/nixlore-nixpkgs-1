From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/labwc: init
Date: Fri, 05 Jan 2024 06:31:06 +0000
Message-ID: <278819.rc1442535200@nixpkgs.nixlore.dev>
In-Reply-To: <278819.patch.42c74f2067ae@nixpkgs.nixlore.dev>
References: <278819@nixpkgs.nixlore.dev> <278819.patch.42c74f2067ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278819#discussion_r1442535200
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/labwc.nix b/nixos/modules/programs/wayland/labwc.nix
> @@ -0,0 +1,23 @@
> [...]
> +    package = lib.mkPackageOption pkgs "labwc" { };
> +  };
> +
> +  config = lib.mkIf cfg.enable (lib.mkMerge [
> +    {
> +      environment.systemPackages = [ cfg.package ];
> +
> +      xdg.portal.config.labwc.default = lib.mkDefault [ "wlr" "gtk" ];

It appears labwc sets `XDG_CURRENT_DESKTOP` to `wlroots`. See https://github.com/labwc/labwc/blob/785a34e8ad6e693591cbf657b4b8ff50192d0eec/src/config/session.c#L106.
```suggestion
      xdg.portal.config.wlroots.default = lib.mkDefault [ "wlr" "gtk" ];
```
