From: "itslychee" <itslychee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stevenblack-blocklist: rev bump and improvements of module + package
Date: Fri, 28 Jun 2024 04:59:08 +0000
Message-ID: <321649.rc1658143390@nixpkgs.nixlore.dev>
In-Reply-To: <321649.patch.ab98e84e0dee@nixpkgs.nixlore.dev>
References: <321649@nixpkgs.nixlore.dev> <321649.patch.ab98e84e0dee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321649#discussion_r1658143390
X-GitHub-Login: itslychee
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

Couldn't you just have `[ "ads" ]` as a default in the option declaration? I believe users can just do `mkAfter [ "social" ...]` if they want to use the default option along with their own.
```suggestion
    networking.hostFiles = map (x: getOutput x cfg.package) cfg.block;
```
