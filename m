From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] pkgs/top-level/release-outpaths-parallel.nix 5x faster eval checks
Date: Thu, 23 Nov 2023 16:06:22 +0000
Message-ID: <269403.rc1403564150@nixpkgs.nixlore.dev>
In-Reply-To: <269403.patch.857dbcda0229@nixpkgs.nixlore.dev>
References: <269403@nixpkgs.nixlore.dev> <269403.patch.857dbcda0229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269403#discussion_r1403564150
X-GitHub-Login: Artturin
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

Did you try nix-eval-jobs, it does parallel but doesn't help with memory usage AFAIK
