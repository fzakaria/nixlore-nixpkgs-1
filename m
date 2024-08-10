From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-geiger: fix build with rust 1.80
Date: Sat, 10 Aug 2024 15:39:48 +0000
Message-ID: <333665.rc1712664690@nixpkgs.nixlore.dev>
In-Reply-To: <333665.patch.28490c6b0e49@nixpkgs.nixlore.dev>
References: <333665@nixpkgs.nixlore.dev> <333665.patch.28490c6b0e49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333665#discussion_r1712664690
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-geiger/package.nix b/pkgs/by-name/ca/cargo-geiger/package.nix
> @@ -20,7 +21,16 @@ rustPlatform.buildRustPackage rec {
> [...]
>      hash = "sha256-/5yuayqneZV6aVQ6YFgqNS2XY3W6yETRQ0kE5ovc7p8=";
>    };
> -  cargoHash = "sha256-lhojo3dhsM9y1SxpVMH93yv+JeNfTL7VLsbTp9ErgIQ=";
> +
> +  cargoPatches = [
> +    (fetchpatch2 {
> +      name = "fix-build-with-rust-1.80";
> +      url = "https://github.com/geiger-rs/cargo-geiger/pull/528.patch";

This is not a stable URL.  If the PR content changes, the hash will break.  For unmerged changes, please just put the patch in Nixpkgs — even using a commit URL isn't good because if the PR changes, the old commit will vanish once GitHub GCs, breaking the URL.
