From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-geiger: fix build with rust 1.80
Date: Sat, 10 Aug 2024 17:49:01 +0000
Message-ID: <333665.rc1712681274@nixpkgs.nixlore.dev>
In-Reply-To: <333665.rc1712664690@nixpkgs.nixlore.dev>
References: <333665@nixpkgs.nixlore.dev> <333665.rc1712664690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333665#discussion_r1712681274
X-GitHub-Login: gepbird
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

Thanks, good to know about GitHub GCs. I totally believed that deleted commits are publicly accessible for a long time as I could reach them after deleting.
