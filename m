From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rapidfuzz-cpp: add passthru.tests.levenshtein
Date: Mon, 29 Jan 2024 03:04:09 +0000
Message-ID: <283915.c1913881483@nixpkgs.nixlore.dev>
In-Reply-To: <283915@nixpkgs.nixlore.dev>
References: <283915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283915#issuecomment-1913881483
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it might better to do
> 
> ```nix
> passthru.tests.levenshtein = python3Packages.levenshtein.override {
>   rapidfuzz-cpp = finalAttrs.finalPackage;
> };
> ```

Why so? Isn't the point to test the `python3Packages.levenshtein` package? If that ends up eventually overriding rapidfuzz-cpp but still builds, that's fine too.
I would just do
```
passthru.tests = {
  inherit (python3Packages) levenshtein;
};
```
