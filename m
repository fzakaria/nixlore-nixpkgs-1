From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] refinery-cli: update time crate
Date: Fri, 17 Jan 2025 15:05:36 +0000
Message-ID: <373814.rc1920327357@nixpkgs.nixlore.dev>
In-Reply-To: <373814.rc1920283051@nixpkgs.nixlore.dev>
References: <373814@nixpkgs.nixlore.dev> <373814.rc1920283051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373814#discussion_r1920327357
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/refinery-cli/package.nix b/pkgs/by-name/re/refinery-cli/package.nix
> @@ -15,10 +15,15 @@ rustPlatform.buildRustPackage rec {
> [...]
>      inherit version;
> -    hash = "sha256-gHW+5WWzk1H2O5B2sWdl6QcOeUbNvbdZZBD10SmE1GA=";
> +    hash = "sha256-8XYbPiF77r2gQM3rE4Pca3EXKOXjXBetJPkkL8Bf5dI=";
> +    # The `time` crate doesn't build on Rust 1.80+
> +    # https://github.com/NixOS/nixpkgs/issues/332957
> +    postFetch = ''
> +      patch $out/Cargo.lock ${./time-crate.patch}
> +    '';

Done. `cargoPatches` expected a git patch instead of the `diffutils` format, so I had to re-generate it.
