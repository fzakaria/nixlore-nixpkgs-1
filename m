From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nixpkgs: use type-checking to enforce buildPlatform & hostPlatform restrictions & restore `hostPlatform == buildPlatform` support
Date: Tue, 04 Feb 2025 20:46:53 +0000
Message-ID: <379411.rc1941874302@nixpkgs.nixlore.dev>
In-Reply-To: <379411.patch.56fed621cf38@nixpkgs.nixlore.dev>
References: <379411@nixpkgs.nixlore.dev> <379411.patch.56fed621cf38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379411#discussion_r1941874302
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

I don't like the denylist approach, because it implies that "parsed" per se is wrong, and other attributes might be fine. One could assume that "by removing parsed from an elaborated system, we're good to go". This is not the case.

"parsed" is just a *symptom* of an elaborated system. Anything that passes non-user-defined stuff forward is problematic.

I'd rather hardcode the parsed check below and not have this list.
