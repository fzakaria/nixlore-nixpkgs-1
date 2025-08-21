From: "MultisampledNight" <MultisampledNight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustPlatform.fetchCargoVendor: allow duplicated dependencies
Date: Thu, 21 Aug 2025 13:42:31 +0000
Message-ID: <387337.rc2291113179@nixpkgs.nixlore.dev>
In-Reply-To: <387337.patch.72fdf499ff13@nixpkgs.nixlore.dev>
References: <387337@nixpkgs.nixlore.dev> <387337.patch.72fdf499ff13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387337#discussion_r2291113179
X-GitHub-Login: MultisampledNight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/fetch-cargo-vendor-util.py b/pkgs/build-support/rust/fetch-cargo-vendor-util.py
> @@ -264,28 +265,83 @@ def create_vendor(vendor_staging_dir: Path, out_dir: Path) -> None:
> [...]
> +    next_git_ind = 0
> +
> +    source_config = {}
> +
> +    source_config["_vendored-source-registry-0"] = {}
> +    source_config["_vendored-source-registry-0"]["directory"] = "@vendor@/source-registry-0"
> +    source_config["crates-io"] = {}
> +    source_config["crates-io"]["replace-with"] = "_vendored-source-registry-0"

Nit: Could maybe refactor this to instead store lists of `registry` and `git` sources, then constructing the `source_config` afterwards. This would avoid bugs due to missing to increment the indices. Works fine as-is though.
