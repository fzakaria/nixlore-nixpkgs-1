From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stevenblack-blocklist: rev bump and improvements of module + package
Date: Fri, 28 Jun 2024 01:06:17 +0000
Message-ID: <321649.rc1657976747@nixpkgs.nixlore.dev>
In-Reply-To: <321649.patch.ab98e84e0dee@nixpkgs.nixlore.dev>
References: <321649@nixpkgs.nixlore.dev> <321649.patch.ab98e84e0dee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321649#discussion_r1657976747
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/stevenblack.nix b/nixos/modules/config/stevenblack.nix
> @@ -1,17 +1,17 @@
> [...]
>  
> -  hostsPath = "${pkgs.stevenblack-blocklist}/alternates/" + concatStringsSep "-" activatedHosts + "/hosts";
> +  # needs to be in a specific order
> +  activatedHosts = with cfg; [ pkg.ads ]
> +    ++ optionals (elem "fakenews" block) [ pkg.fakenews ]
> +    ++ optionals (elem "gambling" block) [ pkg.gambling ]
> +    ++ optionals (elem "porn" block) [ pkg.porn ]
> +    ++ optionals (elem "social" block) [ pkg.social ];

```suggestion
  activatedHosts = [ pkg.ads ]
    ++ optional (elem "fakenews" cfg.block) pkg.fakenews
    ++ optional (elem "gambling" cfg.block) pkg.gambling
    ++ optional (elem "porn" cfg.block) pkg.porn
    ++ optional (elem "social" cfg.block) pkg.social;
```
