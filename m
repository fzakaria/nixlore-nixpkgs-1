From: "71rd" <71rd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wayfire: fix import file with settings required to start service
Date: Mon, 29 Jul 2024 02:03:16 +0000
Message-ID: <322312.rc1694421974@nixpkgs.nixlore.dev>
In-Reply-To: <322312.rc1694248249@nixpkgs.nixlore.dev>
References: <322312@nixpkgs.nixlore.dev> <322312.rc1694248249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322312#discussion_r1694421974
X-GitHub-Login: 71rd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/wayfire.nix b/nixos/modules/programs/wayland/wayfire.nix
> @@ -46,5 +47,10 @@ in
>        # https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=1050914
>        config.wayfire.default = lib.mkDefault [ "wlr" "gtk" ];
>      };
> -  };
> +  }
> +  (import ./wayland-session.nix {

i dont think we can do that without turning wayland-session.nix into an actual module, instead of a function, and modifying all callers.
This was just a quick fix emulating the design choices by the maintainers of the wayland modules
