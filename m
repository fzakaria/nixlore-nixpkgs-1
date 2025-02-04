From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nixpkgs: use type-checking to enforce buildPlatform & hostPlatform restrictions & restore `hostPlatform == buildPlatform` support
Date: Tue, 04 Feb 2025 20:45:18 +0000
Message-ID: <379411.rc1941872341@nixpkgs.nixlore.dev>
In-Reply-To: <379411.patch.56fed621cf38@nixpkgs.nixlore.dev>
References: <379411@nixpkgs.nixlore.dev> <379411.patch.56fed621cf38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379411#discussion_r1941872341
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/nixpkgs.nix b/nixos/modules/misc/nixpkgs.nix
> @@ -57,6 +57,39 @@ let
> [...]
>    };
>  
> +  platformAttrsBlacklist = [
> +    "parsed"
> +    # FIXME: should this blacklist contain any other attr names?
> +  ];
> +
> +  toPlatformAttrs = system: { inherit system; };

This is about the only transformation of the input that is not problematic, so :heavy_check_mark:
