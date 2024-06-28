From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stevenblack-blocklist: rev bump and improvements of module + package
Date: Fri, 28 Jun 2024 03:28:56 +0000
Message-ID: <321649.rc1658089119@nixpkgs.nixlore.dev>
In-Reply-To: <321649.rc1657976747@nixpkgs.nixlore.dev>
References: <321649@nixpkgs.nixlore.dev> <321649.rc1657976747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321649#discussion_r1658089119
X-GitHub-Login: JohnRTitor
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

Generally in Nixpkgs, people (not so much me) have been moving away from `lib.optional`, because it's apparently confusing to newcomers and easy to make mistakes with. (If you accidentally do `lib.optional cond [` in `buildInputs` you end up with a nested array which is omitted from `buildInputs`.)
