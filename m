From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] genemichaels: apply patch to only write files if changed
Date: Tue, 17 Dec 2024 00:39:00 +0000
Message-ID: <365303.rc1887747934@nixpkgs.nixlore.dev>
In-Reply-To: <365303.patch.1fe3502e9590@nixpkgs.nixlore.dev>
References: <365303@nixpkgs.nixlore.dev> <365303.patch.1fe3502e9590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365303#discussion_r1887747934
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/genemichaels/package.nix b/pkgs/by-name/ge/genemichaels/package.nix
> @@ -15,6 +15,14 @@ rustPlatform.buildRustPackage rec {
> [...]
>    };
>  
> +  patches = [
> +    # TODO(@djacu): remove this if this patch is merged and the version is
> +    # bumped to a release that has this change
> +    # See: https://github.com/andrewbaxter/genemichaels/issues/95
> +    # See: https://github.com/andrewbaxter/genemichaels/pull/96
> +    ./genemichaels-only-write-if-changed.patch

It'd be better to fetch the patch from GitHub rather than vendoring it in-tree

```suggestion
    (fetchpatch {
      url = "https://github.com/andrewbaxter/genemichaels/commit/3c58f090888053b5165dbb0292b5974293851e2a.patch";
      hash = "sha256-vxtO9N6P6rcfGhIfagr2fT83o0lM6J1tOckxarMJkL8=";
    })
```
