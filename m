From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave: disable automatic updates
Date: Fri, 23 Feb 2024 22:13:05 +0000
Message-ID: <289214.rc1501225752@nixpkgs.nixlore.dev>
In-Reply-To: <289214.patch.efba391c8fff@nixpkgs.nixlore.dev>
References: <289214@nixpkgs.nixlore.dev> <289214.patch.efba391c8fff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289214#discussion_r1501225752
X-GitHub-Login: drupol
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

```suggestion
  ++ optionals enableVideoAcceleration [ "UseChromeOSDirectVideoDecoder" ];
```
