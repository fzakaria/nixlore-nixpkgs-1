From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] pkgs/top-level/release-outpaths-parallel.nix 5x faster eval checks
Date: Sun, 03 Dec 2023 09:32:27 +0000
Message-ID: <269403.rc1413034554@nixpkgs.nixlore.dev>
In-Reply-To: <269403.rc1403564150@nixpkgs.nixlore.dev>
References: <269403@nixpkgs.nixlore.dev> <269403.rc1403564150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269403#discussion_r1413034554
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

It helps with memory usage as well because it restarts workers if they take too much memory. The chunking at the moment might be less ideal because it doesn't chunk the list into X parts and gives this to threads but instead starts to iterate the list from the beginning and give each thread an attribute in lexical key order. I think it would be faster if attributes closer to each other would be evaluated by the same thread to avoid evaluating the same thing twice (i.e. x86_64-linux packages evaluated on thread1 and aarch64-linux packages on thread2).
