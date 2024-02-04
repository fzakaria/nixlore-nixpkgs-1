From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-utils: unstable-2022-11-06 -> 1.2.0, resholve
Date: Sun, 04 Feb 2024 02:11:19 +0000
Message-ID: <285233.rc1477163249@nixpkgs.nixlore.dev>
In-Reply-To: <285233.patch.cee13123c01a@nixpkgs.nixlore.dev>
References: <285233@nixpkgs.nixlore.dev> <285233.patch.cee13123c01a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285233#discussion_r1477163249
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/xdg-utils/default.nix b/pkgs/tools/X11/xdg-utils/default.nix
> @@ -15,73 +16,233 @@ let
> [...]
> +        "$printf" = true;
> +      };
> +    }
> +
> +    {
> +      scripts = [ "bin/xdg-screensaver" ];
> +      interpreter = "${bash}/bin/bash";
> +      inputs = commonDeps ++ [ nettools perl procmail procps ];

I'm not sure if xdg-utils is widely-used enough on macOS for this to actually be a blocker, but when testing this I noticed that procmail isn't currently building on macOS. Since it's added as a dependency here, it'll effectively mean breaking xdg-utils on mac until that's also fixed. 

I opened an issue for this build failure: https://github.com/NixOS/nixpkgs/issues/286169 (otherwise haven't looked into it; trying to stay focused on this review :)
