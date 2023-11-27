From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] Build Nim packages with lockfiles, remove nimPackages
Date: Mon, 27 Nov 2023 08:56:33 +0000
Message-ID: <268685.rc1405833260@nixpkgs.nixlore.dev>
In-Reply-To: <268685.rc1405066069@nixpkgs.nixlore.dev>
References: <268685@nixpkgs.nixlore.dev> <268685.rc1405066069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268685#discussion_r1405833260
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

That would be less verbose in the typical case but I like making the overrides visible and explicit. I will think about it.
