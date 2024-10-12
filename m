From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-cbindgen: fix test failures due to env vars
Date: Sat, 12 Oct 2024 10:07:44 +0000
Message-ID: <348031.rc1797674396@nixpkgs.nixlore.dev>
In-Reply-To: <348031.rc1797634014@nixpkgs.nixlore.dev>
References: <348031@nixpkgs.nixlore.dev> <348031.rc1797634014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348031#discussion_r1797674396
X-GitHub-Login: bryango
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

Good idea! I will wait till next week and see if it can get merged upstream. They are pretty responsive.

> stable url, like: `https://github.com/mozilla/cbindgen/commit/f8efe01d7f23c56b593ec686f0b430e6d47404e0.patch?full_index=1`

I have heard this before and will do so once upstream has responded. But just out of curiosity: how might `https://patch-diff.githubusercontent.com/raw/*/*/pull/*.patch` differ from the stable URL? Maybe the hash will change?
