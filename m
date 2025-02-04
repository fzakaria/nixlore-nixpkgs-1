From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nixpkgs: use type-checking to enforce buildPlatform & hostPlatform restrictions & restore `hostPlatform == buildPlatform` support
Date: Tue, 04 Feb 2025 21:23:44 +0000
Message-ID: <379411.rc1941915125@nixpkgs.nixlore.dev>
In-Reply-To: <379411.rc1941874302@nixpkgs.nixlore.dev>
References: <379411@nixpkgs.nixlore.dev> <379411.rc1941874302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379411#discussion_r1941915125
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/nixpkgs.nix b/nixos/modules/misc/nixpkgs.nix
> @@ -57,6 +57,39 @@ let
>      description = "An evaluation of Nixpkgs; the top level attribute set of packages";
>    };
>  
> +  platformAttrsBlacklist = [
> +    "parsed"
> +    # FIXME: should this blacklist contain any other attr names?
> +  ];

> Could we solve this by adding a `_type` to elaborated platforms?

Yes, this could work, I think.

Not sure whether that might have been what was meant by a previous comment saying this:

> TODO make `lib.systems` itself use the module system.

@roberth did you add that comment?
