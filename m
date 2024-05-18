From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sddm: dont generate X11 node if disabled
Date: Sat, 18 May 2024 21:48:09 +0000
Message-ID: <312489.rc1605901390@nixpkgs.nixlore.dev>
In-Reply-To: <312489.rc1605894711@nixpkgs.nixlore.dev>
References: <312489@nixpkgs.nixlore.dev> <312489.rc1605894711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312489#discussion_r1605901390
X-GitHub-Login: Shawn8901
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

i am not sure if i understand you here. Do you mean here the wayland node? The comment is on the autoLogin node, or which exactly you want me to move?

edit: if you mean that the wayland node should be moved below the optional autoLogin node, that would at least result in an additional `//`, i wanted to prevent that, which is  the reason i moved the wayland node before the x11 node, so that all "non optional" ones go first and then the optional onces get merged into the attrset.
