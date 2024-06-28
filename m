From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stevenblack-blocklist: rev bump and improvements of module + package
Date: Fri, 28 Jun 2024 16:23:15 +0000
Message-ID: <321649.rc1658987294@nixpkgs.nixlore.dev>
In-Reply-To: <321649.rc1658143390@nixpkgs.nixlore.dev>
References: <321649@nixpkgs.nixlore.dev> <321649.rc1658143390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321649#discussion_r1658987294
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/stevenblack.nix b/nixos/modules/config/stevenblack.nix
> @@ -1,34 +1,51 @@
> [...]
>      };
>    };
>  
>    config = mkIf cfg.enable {
> -    networking.hostFiles = [ ]
> -      ++ optionals (activatedHosts != [ ]) [ hostsPath ]
> -      ++ optionals (activatedHosts == [ ]) [ "${pkgs.stevenblack-blocklist}/hosts" ];
> +    networking.hostFiles = map (x: getOutput x cfg.package) ([ "ads" ] ++ cfg.block);

That could work, though I don't see how that would be any better than doing what I've currently done.

The module reinforces the base + additional behavior as per its description, and the majority of people that want to use these host files would also expect the base host file to be part of it, hence why I'm keen on keeping it how it is, with ads as a base always.
