From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Add CPE fields to meta
Date: Wed, 06 Aug 2025 18:18:48 +0000
Message-ID: <409797.rc2257937574@nixpkgs.nixlore.dev>
In-Reply-To: <409797.patch.b0ce3dc09f51@nixpkgs.nixlore.dev>
References: <409797@nixpkgs.nixlore.dev> <409797.patch.b0ce3dc09f51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409797#discussion_r2257937574
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -622,6 +637,49 @@ let
>        maintainers =
>          attrs.meta.maintainers or [ ] ++ concatMap (team: team.members or [ ]) attrs.meta.teams or [ ];
>  
> +      identifiers =
> +        let

Something that I'd like to have is a check to make sure people can only set `meta.identifiers.cpeParts` (an assert at this location could work). This ensures people don't accidentally try to set other identifiers without them being properly supported.

Even better: Also make sure people can't set cpeParts attributes that aren't supported.
