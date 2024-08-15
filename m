From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepfilternet: fix compilation with Rust 1.80
Date: Thu, 15 Aug 2024 14:17:00 +0000
Message-ID: <334838.rc1718465790@nixpkgs.nixlore.dev>
In-Reply-To: <334838.patch.49a8916e9e2b@nixpkgs.nixlore.dev>
References: <334838@nixpkgs.nixlore.dev> <334838.patch.49a8916e9e2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334838#discussion_r1718465790
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deepfilternet/package.nix b/pkgs/by-name/de/deepfilternet/package.nix
> @@ -15,6 +15,11 @@ rustPlatform.buildRustPackage rec {
>      hash = "sha256-5bYbfO1kmduNm9YV5niaaPvRIDRmPt4QOX7eKpK+sWY=";
>    };
>  
> +  cargoPatches = [
> +    # Fix compilation with Rust 1.80 (https://github.com/NixOS/nixpkgs/issues/332957)
> +    ./cargo-lock-bump-time.patch

Can we symlink the Cargo.lock into place, rather than having to have both a Cargo.lock file and a patch file?  Like in https://github.com/NixOS/nixpkgs/pull/334818.
