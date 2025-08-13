From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lib.modules: init types checkAndMerge to allow adding 'valueMeta'
Date: Wed, 13 Aug 2025 10:56:32 +0000
Message-ID: <391544.rc2272969520@nixpkgs.nixlore.dev>
In-Reply-To: <391544.rc2133111851@nixpkgs.nixlore.dev>
References: <391544@nixpkgs.nixlore.dev> <391544.rc2133111851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391544#discussion_r2272969520
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -1438,12 +1500,47 @@ let
> [...]
> +                  defs = finalDefs;
> +                }
> +              else
> +                {
> +                  value = finalType.merge loc finalDefs;
> +                  valueMeta = { };
> +                  headError = checkDefsForError check loc defs;
> +                };

We could probably build a utility to make it easier. Though i'd like to keep this out of the PR for now,
