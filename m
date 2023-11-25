From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] Build Nim packages with lockfiles, remove nimPackages
Date: Sat, 25 Nov 2023 14:08:49 +0000
Message-ID: <268685.rc1405066069@nixpkgs.nixlore.dev>
In-Reply-To: <268685.patch.6a94e3c59961@nixpkgs.nixlore.dev>
References: <268685@nixpkgs.nixlore.dev> <268685.patch.6a94e3c59961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268685#discussion_r1405066069
X-GitHub-Login: pbsds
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

Is it possible for downstream users to add their own overrides, maybe on a package level? Only supporting one global override file is pretty limiting
