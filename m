From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blockstream-electrs: init at 0.4.1-unstable-2024-11-25
Date: Sun, 17 Nov 2024 09:47:05 +0000
Message-ID: <318195.rc1845356529@nixpkgs.nixlore.dev>
In-Reply-To: <318195.patch.5ae74b88829e@nixpkgs.nixlore.dev>
References: <318195@nixpkgs.nixlore.dev> <318195.patch.5ae74b88829e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318195#discussion_r1845356529
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blockstream-electrs/package.nix b/pkgs/by-name/bl/blockstream-electrs/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +
> +  patches = [
> +    # Support bitcoind v28's new default blocksxor flag
> +    # Upstream PR: <https://github.com/Blockstream/electrs/pull/130>
> +    ./bitcoind-v28.patch
> +  ];
> +
> +  # Vendor the Cargo.lock in nixpkgs as there are git dependencies

You can use the new `useFetchCargoVendor = true;` to avoid having to copy the Cargo.lock file here.
