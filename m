From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rapidfuzz-cpp: add passthru.tests.levenshtein
Date: Mon, 29 Jan 2024 04:25:40 +0000
Message-ID: <283915.c1913938779@nixpkgs.nixlore.dev>
In-Reply-To: <283915@nixpkgs.nixlore.dev>
References: <283915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283915#issuecomment-1913938779
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > it might better to do
> > ```nix
> > passthru.tests.levenshtein = python3Packages.levenshtein.override {
> >   rapidfuzz-cpp = finalAttrs.finalPackage;
> > };
> > ```
> 
> Why so? Isn't the point to test the `python3Packages.levenshtein` package? If that ends up eventually overriding rapidfuzz-cpp but still builds, that's fine too. I would just do
> 
> ```
> passthru.tests = {
>   inherit (python3Packages) levenshtein;
> };
> ```

Depends on what you're trying to test. If you are just trying to test whether `python3Packages.levenshtein` builds with the default version of `rapidfuzz-cpp`, that is sufficient. Instead, if you want to test whether a modified version of the package, let's say with some patches (applied to it with overrideAttrs), would break `python3Packages.levenshtein`, this wouldn't be enough. The way it is now (with finalPackage), it can test both. `passthru.tests.levenshtein = python3Packages.levenshtein;` is less useful as a test than `python3Packages.levenshtein.override {rapidfuzz-cpp = finalAttrs.finalPackage;};`.

That being said, going back and forth on this change isn't worth blocking this PR. It can be merged with either version.
