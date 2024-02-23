From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave: disable automatic updates
Date: Fri, 23 Feb 2024 22:40:17 +0000
Message-ID: <289214.rc1501242022@nixpkgs.nixlore.dev>
In-Reply-To: <289214.rc1501225752@nixpkgs.nixlore.dev>
References: <289214@nixpkgs.nixlore.dev> <289214.rc1501225752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289214#discussion_r1501242022
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/brave/default.nix b/pkgs/applications/networking/browsers/brave/default.nix
> @@ -87,8 +87,11 @@ let
> [...]
>  
> -    # The feature disable is needed for VAAPI to work correctly: https://github.com/brave/brave-browser/issues/20935
> -  disableFeatures = optional enableVideoAcceleration "UseChromeOSDirectVideoDecoder";
> +  disableFeatures = [
> +    "OutdatedBuildDetector" # disable automatic updates
> +  ]
> +  # The feature disable is needed for VAAPI to work correctly: https://github.com/brave/brave-browser/issues/20935
> +  ++ optional enableVideoAcceleration "UseChromeOSDirectVideoDecoder";

I just left it the way it was before but I'm happy to change it if you insist.
