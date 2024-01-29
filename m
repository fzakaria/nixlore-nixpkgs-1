From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rapidfuzz-cpp: add passthru.tests.levenshtein
Date: Mon, 29 Jan 2024 03:29:33 +0000
Message-ID: <283915.rc1469040770@nixpkgs.nixlore.dev>
In-Reply-To: <283915.patch.450e082a81ca@nixpkgs.nixlore.dev>
References: <283915@nixpkgs.nixlore.dev> <283915.patch.450e082a81ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283915#discussion_r1469040770
X-GitHub-Login: dotlambda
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

Can be shortened as
```suggestion
      inherit (python3Packages) levenshtein;
```
if you feel like it.
