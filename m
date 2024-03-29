From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] darwin.stdenv: improvements and overrideSDK rewrite
Date: Fri, 29 Mar 2024 00:17:49 +0000
Message-ID: <287609.rc1543880544@nixpkgs.nixlore.dev>
In-Reply-To: <287609.rc1543016512@nixpkgs.nixlore.dev>
References: <287609@nixpkgs.nixlore.dev> <287609.rc1543016512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287609#discussion_r1543880544
X-GitHub-Login: reckenrode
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

It’s more that I don’t want to make this bigger than it already is by also making changes to xcodebuild. xcodebuild needs to set the SDK root, but it also creates a toolchain from the clang in its stdenv.
