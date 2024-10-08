From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tectonic: fix endless reruns when generating bbl
Date: Tue, 08 Oct 2024 03:03:32 +0000
Message-ID: <347087.rc1791113711@nixpkgs.nixlore.dev>
In-Reply-To: <347087.rc1790777864@nixpkgs.nixlore.dev>
References: <347087@nixpkgs.nixlore.dev> <347087.rc1790777864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347087#discussion_r1791113711
X-GitHub-Login: bryango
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

> I think this causes the hash to change. Could you verify that? I think you can do it with `nix build -Lf. tectonic.cargoPatches --rebuild`.

Yeah, I also thought so and tested this, and it turns out that changing the `name` _will_ trigger a rebuild but will _not_ change the hash. Confirmed again by running `--rebuild`.

> I personally prefer comments over, especially if the comments include a link, which is way more useful then a number that suggests it is the number of the PR...

Can we do both? :laughing: like this:

```suggestion
      # cherry-picked from https://github.com/tectonic-typesetting/tectonic/pull/1202
      name = "1202-fix-build-with-rust-1_80";
```

The `name` makes debugging the build a bit human-friendlier :laughing: P.S. `cherry-picked from ...` because upstream PR 1202 contains more commits than the one we currently want (for the rust 1.80 fix).
