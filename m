From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.radio-beam: Fix build
Date: Wed, 03 Apr 2024 15:29:25 +0000
Message-ID: <298610.rc1549976340@nixpkgs.nixlore.dev>
In-Reply-To: <298610.patch.e487bc2ae19b@nixpkgs.nixlore.dev>
References: <298610@nixpkgs.nixlore.dev> <298610.patch.e487bc2ae19b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298610#discussion_r1549976340
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/radio-beam/default.nix b/pkgs/development/python-modules/radio-beam/default.nix
> @@ -21,6 +22,15 @@ buildPythonPackage rec {
> [...]
>    };
>  
> +  # Fix distutils deprecation in Python 3.12. See:
> +  # https://github.com/radio-astro-tools/radio-beam/pull/124
> +  patches = [
> +    (fetchpatch2 {
> +      url = "https://github.com/radio-astro-tools/radio-beam/commit/1eb0216c8d7f5a4494d8d1fe8c79b48425a9c491.patch";
> +      sha256 = "sha256-tAuC4EVuSodWy9JvvfBIVhbqM/wFkqikq2Q2rFczeRI=";

```suggestion
      hash = "sha256-tAuC4EVuSodWy9JvvfBIVhbqM/wFkqikq2Q2rFczeRI=";
```
