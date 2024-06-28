From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stevenblack-blocklist: rev bump and improvements of module + package
Date: Fri, 28 Jun 2024 07:03:37 +0000
Message-ID: <321649.rc1658253075@nixpkgs.nixlore.dev>
In-Reply-To: <321649.rc1658143390@nixpkgs.nixlore.dev>
References: <321649@nixpkgs.nixlore.dev> <321649.rc1658143390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321649#discussion_r1658253075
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

Afaik this wouldnt work with the types decl for the module. I honestly didn't test this specifically though so I could totally be wrong.

Also the way the original worked was host files were the base (ads) + anything extra on top. I think I'd like to continue that rather than require a mkAfter to opt-into it
