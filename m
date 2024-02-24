From: "alecandido" <alecandido@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave: disable automatic updates
Date: Sat, 24 Feb 2024 06:22:03 +0000
Message-ID: <289214.rc1501355378@nixpkgs.nixlore.dev>
In-Reply-To: <289214.rc1501225752@nixpkgs.nixlore.dev>
References: <289214@nixpkgs.nixlore.dev> <289214.rc1501225752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289214#discussion_r1501355378
X-GitHub-Login: alecandido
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

I was actually wondering what is the motivation for `optionals` instead of `optional`. The result should be the same, and `optionals` additionally requires a `list` (of 1 element in this case).
