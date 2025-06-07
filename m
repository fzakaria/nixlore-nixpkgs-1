From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lib.modules: init types checkAndMerge to allow adding 'valueMeta'
Date: Sat, 07 Jun 2025 00:26:53 +0000
Message-ID: <391544.rc2133111851@nixpkgs.nixlore.dev>
In-Reply-To: <391544.patch.cd2e5bd46c01@nixpkgs.nixlore.dev>
References: <391544@nixpkgs.nixlore.dev> <391544.patch.cd2e5bd46c01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391544#discussion_r2133111851
X-GitHub-Login: MattSturgeon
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

This pattern of "if v2 then ... else { ... }" is rather repetitive, although no two examples are identical.

I'm not suggesting changes in this PR, but are there any ideas for how a future PR could make it easier for types to implement v1 and v2 togther less verbosely?
