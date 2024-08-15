From: "Mrmaxmeier" <Mrmaxmeier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepfilternet: fix compilation with Rust 1.80
Date: Thu, 15 Aug 2024 19:37:02 +0000
Message-ID: <334838.rc1718900125@nixpkgs.nixlore.dev>
In-Reply-To: <334838.rc1718465790@nixpkgs.nixlore.dev>
References: <334838@nixpkgs.nixlore.dev> <334838.rc1718465790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334838#discussion_r1718900125
X-GitHub-Login: Mrmaxmeier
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

I kind of like this approach since its clearly bound to the package version that's being patched. It also communicates why the (updated) vendored Cargo.lock is necessary and what's changed.

It seems like the linked PR might cause strange situations when the underlying reason for the patch is made redundant by an upstream release, since there won't be a "patch doesn't apply anymore" to nudge maintainers.

Let me know if this seems reasonable to you. I'm new-ish to Nix packaging so my hunch might be off here :slightly_smiling_face:
