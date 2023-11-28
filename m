From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] Build Nim packages with lockfiles, remove nimPackages
Date: Tue, 28 Nov 2023 08:33:59 +0000
Message-ID: <268685.rc1407396191@nixpkgs.nixlore.dev>
In-Reply-To: <268685.rc1405066069@nixpkgs.nixlore.dev>
References: <268685@nixpkgs.nixlore.dev> <268685.rc1405066069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268685#discussion_r1407396191
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/nim.section.md b/doc/languages-frameworks/nim.section.md
> @@ -1,82 +1,73 @@
> [...]
> +$ nix run -f . nim_lk -- $(nix eval --raw -f . ttop.src) > pkgs/by-name/tt/ttop/lock.json
> +```
>  
> -Nim libraries can also be built using `nimPackages.buildNimPackage`, but
> -often the product of a fetcher is sufficient to satisfy a dependency.
> -The `fetchgit`, `fetchFromGitHub`, and `fetchNimble` functions yield an
> -output that can be discovered during the `configurePhase` of `buildNimPackage`.
> +## Lockfile dependency overrides {#nim-lockfile-overrides}

`NIX_SHOW_STATS` shows an improvement when the overrides are included in `buildNimPackage`, so I've refactored to do that.
