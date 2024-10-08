From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tectonic: fix endless reruns when generating bbl
Date: Tue, 08 Oct 2024 04:45:58 +0000
Message-ID: <347087.rc1791178211@nixpkgs.nixlore.dev>
In-Reply-To: <347087.rc1790777864@nixpkgs.nixlore.dev>
References: <347087@nixpkgs.nixlore.dev> <347087.rc1790777864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347087#discussion_r1791178211
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tectonic/default.nix b/pkgs/tools/typesetting/tectonic/default.nix
> @@ -30,9 +30,17 @@ rustPlatform.buildRustPackage rec {
> [...]
> +      hash = "sha256-6FW5MFkOWnqzYX8Eg5DfmLaEhVWKYVZwodE4SGXHKV0=";
> +    })
> +  ];
> +
>    cargoPatches = [
> -    # fix build with rust 1.80
>      (fetchpatch2 {
> +      name = "1202-fix-build-with-rust-1_80";

> Yeah, I also thought so and tested this, and it turns out that changing the `name` _will_ trigger a rebuild but will _not_ change the hash. Confirmed again by running `--rebuild`.

OK Great to know, thanks for checking :).

> Can we do both? 😆 like this:
> 
> The `name` makes debugging the build a bit human-friendlier 😆 P.S. `cherry-picked from ...` because upstream PR 1202 contains more commits than the one we currently want (for the rust 1.80 fix).

Definitely I agree with you. I once saw an issue that suggests to make `fetchFromGitHub` use a better `name` by default, based on the `repo` and `owner` argument, but I can't find it.
