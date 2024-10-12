From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-cbindgen: fix test failures due to env vars
Date: Sat, 12 Oct 2024 08:32:33 +0000
Message-ID: <348031.rc1797634014@nixpkgs.nixlore.dev>
In-Reply-To: <348031.patch.4b856fdad728@nixpkgs.nixlore.dev>
References: <348031@nixpkgs.nixlore.dev> <348031.patch.4b856fdad728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348031#discussion_r1797634014
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cbindgen/default.nix b/pkgs/development/tools/rust/cbindgen/default.nix
> @@ -23,6 +24,16 @@ rustPlatform.buildRustPackage rec {
> [...]
>    };
>  
> +  patches = [
> +    (fetchpatch2 {
> +      # open PR: https://github.com/mozilla/cbindgen/pull/1010
> +      # see also: https://github.com/NixOS/nixpkgs/pull/298108
> +      name = "1010-fix-test-failures-due-to-CARGO_BUILD_TARGET";
> +      url = "https://patch-diff.githubusercontent.com/raw/mozilla/cbindgen/pull/1010.patch";

this needs to be a stable url, like: `https://github.com/mozilla/cbindgen/commit/f8efe01d7f23c56b593ec686f0b430e6d47404e0.patch?full_index=1`, and the other commit, but also needs to be merged in the tree otherwise the commits can get garbage collected -- so with unmerged PRs we are just vendoring the patch rather than using `fetchpatch`.
