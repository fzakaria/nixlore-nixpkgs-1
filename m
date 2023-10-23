From: "name-snrl" <name-snrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/clight: disable autostart service
Date: Mon, 23 Oct 2023 18:53:21 +0000
Message-ID: <262624.rc1369136124@nixpkgs.nixlore.dev>
In-Reply-To: <262624.rc1369106950@nixpkgs.nixlore.dev>
References: <262624@nixpkgs.nixlore.dev> <262624.rc1369106950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262624#discussion_r1369136124
X-GitHub-Login: name-snrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/clight.nix b/nixos/modules/services/x11/clight.nix
> @@ -106,6 +106,8 @@ in {
>        };
>      };
>  
> +    systemd.user.services."app-clight@autostart".enable =
> +      !lib.any (x: x == "/etc/xdg/autostart") config.environment.pathsToLink;

Yeah, we can just use `!xdg.autostart.enable`, but I thought someone could add `/etc/xdg/autostart` to `pathsToLink` themselves. The reason for creating a custom service in a module instead of using a generated one is that we can pass the configuration to it.
