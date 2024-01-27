From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rapidfuzz-cpp: add passthru.tests.levenshtein
Date: Sat, 27 Jan 2024 05:27:09 +0000
Message-ID: <283915.rc1468351664@nixpkgs.nixlore.dev>
In-Reply-To: <283915.patch.450e082a81ca@nixpkgs.nixlore.dev>
References: <283915@nixpkgs.nixlore.dev> <283915.patch.450e082a81ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283915#discussion_r1468351664
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rapidfuzz-cpp/default.nix b/pkgs/development/libraries/rapidfuzz-cpp/default.nix
> @@ -33,6 +34,13 @@ stdenv.mkDerivation (finalAttrs: {
>      catch2_3
>    ];
>  
> +  passthru = {
> +    tests = {
> +      /** `python3Packages.levenshtein` crucially depends on `rapidfuzz-cpp` */
> +      levenshtein = python3Packages.levenshtein;

```suggestion
      levenshtein = python3Packages.levenshtein.override {
        rapidfuzz-cpp = finalAttrs.finalPackage;
      };
```
I would prefer to leave the `passthru.tests` attrset expanded (un-collapsed) such that it would be easier to include more tests in the future.
