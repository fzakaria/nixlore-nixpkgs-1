From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.bsddb3 : Patch specific test causing build failure for Athena-Nyx cybersecurity roles
Date: Fri, 10 May 2024 08:41:49 +0000
Message-ID: <308157.rc1596465454@nixpkgs.nixlore.dev>
In-Reply-To: <308157.patch.ac6466730f77@nixpkgs.nixlore.dev>
References: <308157@nixpkgs.nixlore.dev> <308157.patch.ac6466730f77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308157#discussion_r1596465454
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scrapy/default.nix b/pkgs/development/python-modules/scrapy/default.nix
> @@ -49,15 +22,13 @@ buildPythonPackage rec {
>      # fix test_get_func_args. remove on next update
>      (fetchpatch {
>        name = "test_get_func_args.patch";
> -      url = "https://github.com/scrapy/scrapy/commit/b1fe97dc6c8509d58b29c61cf7801eeee1b409a9.patch";
> +      url =
> +        "https://github.com/scrapy/scrapy/commit/b1fe97dc6c8509d58b29c61cf7801eeee1b409a9.patch";

Please revert this. `nixfmt` would probably to it in the future.

```suggestion
      url = "https://github.com/scrapy/scrapy/commit/b1fe97dc6c8509d58b29c61cf7801eeee1b409a9.patch";
```
