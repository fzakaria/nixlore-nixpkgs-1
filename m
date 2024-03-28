From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] darwin.stdenv: improvements and overrideSDK rewrite
Date: Thu, 28 Mar 2024 13:52:38 +0000
Message-ID: <287609.rc1543021066@nixpkgs.nixlore.dev>
In-Reply-To: <287609.rc1543016512@nixpkgs.nixlore.dev>
References: <287609@nixpkgs.nixlore.dev> <287609.rc1543016512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287609#discussion_r1543021066
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/override-sdk.nix b/pkgs/stdenv/darwin/override-sdk.nix
> @@ -0,0 +1,417 @@
> [...]
> +          original = pkg;
> +          replacement = maybeReplacement.value;
> +        }
> +      else
> +        mappings
> +    ) [ ] pkgs.darwin.apple_sdk.${attr};
> +
> +  # Produces a list of overrides for the given package set and SDK Version.

I guess the version part doesn't matter if we make xcodebuild respect the sdkRoot.
Can we do away with the version argument altogether and pass sdkRoot.darwinSdkVersion to xcodebuild instead?
