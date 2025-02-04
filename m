From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nixpkgs: use type-checking to enforce buildPlatform & hostPlatform restrictions & restore `hostPlatform == buildPlatform` support
Date: Tue, 04 Feb 2025 20:56:09 +0000
Message-ID: <379411.rc1941884363@nixpkgs.nixlore.dev>
In-Reply-To: <379411.rc1941874302@nixpkgs.nixlore.dev>
References: <379411@nixpkgs.nixlore.dev> <379411.rc1941874302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379411#discussion_r1941884363
X-GitHub-Login: MattSturgeon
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

> "parsed" is just a _symptom_ of an elaborated system. Anything that passes non-user-defined stuff forward is problematic.

Sure, but how do we define what is user-defined?

You're more familiar with this than me, so I'm probably missing some context.

My intention was that `platformAttrsBlacklist` should contain all attr names that should not be user-defined.

If there's a better approach, I'm certainly open to it.
