From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] trivial: make pkgs.writeText always fixed output
Date: Wed, 12 Jun 2024 13:49:12 +0000
Message-ID: <318872.rc1636501403@nixpkgs.nixlore.dev>
In-Reply-To: <318872.rc1635842160@nixpkgs.nixlore.dev>
References: <318872@nixpkgs.nixlore.dev> <318872.rc1635842160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318872#discussion_r1636501403
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
> @@ -127,7 +127,14 @@ rec {
> [...]
>    # or https://nixos.org/manual/nixpkgs/unstable/#trivial-builder-text-writing
> -  writeText = name: text: writeTextFile { inherit name text; };
> +  writeText = name: text: writeTextFile {
> +    inherit name text;
> +    derivationArgs = rec {
> +      outputHashAlgo = "sha256";
> +      outputHashMode = "flat";
> +      outputHash = builtins.hashString outputHashAlgo (builtins.toString text);

Finally:

> Does having writeText not be fixed output cause a lot of rebuilds in practice? It feels like it should be relatively trivial (at least compared to everything else Hydra has to do), but I don't really have a good intuition for this.

I don't have any hard numbers but I manage a decent sized scope ("https://github.com/hraban/cl-nix-lite") with a few hundred packages which get rebuilt nightly based on nixpkgs-unstable: take this for the hearsay it is, but I feel like writeText is particularly painful because it blocks an entire "worker" on a menial non-CPU intensive task for a while. This means even with something like `-j 30`, I spend a few minutes at the start of each build at ~5% CPU just waiting for all these carbon copy files to be recreated before it can move on to actual building.

Obviously this is just based off of eye-balling build outputs, nothing scientific. Is there a way to just "try" a full hydra rebuild and compare numbers?
