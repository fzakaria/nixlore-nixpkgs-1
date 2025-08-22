From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Add CPE fields to meta
Date: Fri, 22 Aug 2025 12:23:56 +0000
Message-ID: <409797.rc2293587746@nixpkgs.nixlore.dev>
In-Reply-To: <409797.rc2257937574@nixpkgs.nixlore.dev>
References: <409797@nixpkgs.nixlore.dev> <409797.rc2257937574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409797#discussion_r2293587746
X-GitHub-Login: YorikSar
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

Unfortunately we can't distinguish what user has set and what we have added here since args are the final fixed point here, with all our additions.
As for checking the internal structure of `identifiers`, I couldn't find a simple efficient solution for this. We'd need essentially a recursive `checkMeta` call that wouldn't impose too much extra calculations. I'd prefer to move this out of the scope of this PR.
