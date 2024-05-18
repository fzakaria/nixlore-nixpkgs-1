From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sddm: dont generate X11 node if disabled
Date: Sat, 18 May 2024 20:45:42 +0000
Message-ID: <312489.rc1605894711@nixpkgs.nixlore.dev>
In-Reply-To: <312489.patch.ef5142ec5bf8@nixpkgs.nixlore.dev>
References: <312489@nixpkgs.nixlore.dev> <312489.patch.ef5142ec5bf8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312489#discussion_r1605894711
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/sddm.nix b/nixos/modules/services/display-managers/sddm.nix
> @@ -77,12 +84,6 @@ let
> [...]
>      };
> -
> -    Wayland = {
> -      EnableHiDPI = cfg.enableHidpi;
> -      SessionDir = "${dmcfg.sessionData.desktops}/share/wayland-sessions";
> -      CompositorCommand = lib.optionalString cfg.wayland.enable cfg.wayland.compositorCommand;
> -    };
>    } // optionalAttrs dmcfg.autoLogin.enable {

We should probably sort this after autologin
