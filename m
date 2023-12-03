From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] pkgs/top-level/release-outpaths-parallel.nix 5x faster eval checks
Date: Sun, 03 Dec 2023 09:34:40 +0000
Message-ID: <269403.rc1413034850@nixpkgs.nixlore.dev>
In-Reply-To: <269403.rc1403564150@nixpkgs.nixlore.dev>
References: <269403@nixpkgs.nixlore.dev> <269403.rc1403564150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269403#discussion_r1413034850
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release-outpaths-parallel.sh b/pkgs/top-level/release-outpaths-parallel.sh
> @@ -0,0 +1,13 @@
> [...]
> +set -x
> +CHECK_META=$1
> +
> +nix-instantiate --eval --strict --json pkgs/top-level/release-attrpaths-superset.nix -A names > release-attrpaths-superset.out
> +
> +NUM_CHUNKS=$((4*$NIX_BUILD_CORES))
> +
> +parallel -j $NIX_BUILD_CORES \

However from my tests I would say that having more threads than CPUs will actually slow you down because you end up evaluating the same thing more. I usually have less threads than cores for large package sets like nixpkgs to avoid duplicating work and rather trait it for memory.
