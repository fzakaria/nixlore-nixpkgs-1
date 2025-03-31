From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustPlatform.fetchCargoVendor: reduce closure size to avoid infrecs, remove allowGitDependencies flag
Date: Mon, 31 Mar 2025 10:08:37 +0000
Message-ID: <394853.rc2020757806@nixpkgs.nixlore.dev>
In-Reply-To: <394853.patch.4074d5a4131f@nixpkgs.nixlore.dev>
References: <394853@nixpkgs.nixlore.dev> <394853.patch.4074d5a4131f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394853#discussion_r2020757806
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/fetch-cargo-vendor.nix b/pkgs/build-support/rust/fetch-cargo-vendor.nix
> @@ -58,15 +55,17 @@ let
> [...]
> +        fetchCargoVendorUtil
> +        cacert
> +        # We don't want to depend on anything that depends on fetchCargoVendor
> +        (nix-prefetch-git.override {
> +          # We never use the nix part of the nix-prefetch-git script
> +          nixForLinking = null;
> +          # We never use the git-lfs part of the nix-prefetch-git script
> +          git-lfs = null;

This is probably only true until some crate actually uses it, but I guess if someone needs git-lfs, this can another flag.
