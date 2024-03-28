From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] darwin.stdenv: improvements and overrideSDK rewrite
Date: Thu, 28 Mar 2024 22:02:58 +0000
Message-ID: <287609.rc1543776303@nixpkgs.nixlore.dev>
In-Reply-To: <287609.rc1543016512@nixpkgs.nixlore.dev>
References: <287609@nixpkgs.nixlore.dev> <287609.rc1543016512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287609#discussion_r1543776303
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

`version` is a set. It’s a workaround for dealing with xcodebuild. It needs some work not to hardcode its SDK root and toolchain stuff, but that’s out of scope for this PR. Once that’s done, `version` and the xcodebuild override can be dropped because it should do the right thing regardless of which SDK it was built against.
