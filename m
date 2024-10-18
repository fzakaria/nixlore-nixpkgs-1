From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/niri: init module
Date: Fri, 18 Oct 2024 21:10:52 +0000
Message-ID: <348193.rc1807019708@nixpkgs.nixlore.dev>
In-Reply-To: <348193.patch.942b12cabae1@nixpkgs.nixlore.dev>
References: <348193@nixpkgs.nixlore.dev> <348193.patch.942b12cabae1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348193#discussion_r1807019708
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/niri.nix b/nixos/modules/programs/wayland/niri.nix
> @@ -0,0 +1,90 @@
> [...]
> +            TimeoutSec = "5sec";
> +          };
> +        };
> +      })
> +
> +      (lib.mkIf cfg.xwayland.enable {
> +        environment.systemPackages = [ pkgs.xwayland-satellite ];
> +      })

This option feels misleadingly named, as it just installs `xwayland-satellite`, but niri doesn't inherently have a concept of `xwayland-satellite`. If/when there is config support, i could see such an option making sense, setting `programs.niri.settings.environment.DISPLAY = ":3";`, `programs.niri.settings.spawn-at-startup = [ { program = "xwayland-satellite :3"; } ];` or some such (and i think it should be called `xwayland-satellite.enable` instead of  `xwayland.enable`, because the latter sounds like actual rootless). with such config support, enabling this option would actually cause xwayland-satellite to be used in the config, and it'll "Just Works" by default.

but as it is, what benefit is there to providing this as a toggle in the niri module? it adds the package to `environment.systemPackages`. why wouldn't a user just want to do that instead of going through this module?

or, well, it comes with a service now i guess. but that still doesn't cause it to be part of the session environment? it needs to be started manually from niri with a fixed display for the socket to be deterministic, unless xwayland-satellite itself can contribute to the session environment such that it doesn't matter.
