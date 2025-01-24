From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.systems: introduce toolchain, cc, and bintools attributes
Date: Fri, 24 Jan 2025 02:06:23 +0000
Message-ID: <365057.rc1927985205@nixpkgs.nixlore.dev>
In-Reply-To: <365057.r2571279521@nixpkgs.nixlore.dev>
References: <365057@nixpkgs.nixlore.dev> <365057.r2571279521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365057#discussion_r1927985205
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jedi/default.nix b/pkgs/development/python-modules/jedi/default.nix
> @@ -49,7 +49,11 @@ buildPythonPackage rec {
> [...]
>        "test_import"
>      ]
> -    ++ lib.optionals (stdenv.targetPlatform.useLLVM or false) [
> +    ++ lib.optionals (stdenv.hostPlatform.isAarch64 && pythonOlder "3.9") [
> +      # AssertionError: assert 'foo' in ['setup']
> +      "test_init_extension_module"
> +    ]
> +    ++ lib.optionals (stdenv.cc.isClang && !stdenv.hostPlatform.isDarwin) [

Looks like a rebase went wrong here.

I doubt that these are Clang‐related; if they were, there’s no reason we wouldn’t see them on Darwin too. Do they still happen?

Causes that seem more plausible to me:

* The combination of AArch64 + glibc (I see you mentioned using AArch64 in https://github.com/sqlalchemy/mako/issues/408, and the glibc component might explain why Darwin isn’t experiencing it)
* Implementation of arithmetic functions in compiler-rt? (probably not, I doubt this involves any software floating point, but still…)

I think that it’s a bad idea to disable tests like this when we have no idea why they’re failing, especially for experimental toolchains where it could point to an issue with our toolchain. I especially see no reason why the [safe environment check](https://github.com/davidhalter/jedi/blob/6aee460b1d4f95ed141583c5c4ef33c3d00cfdc2/jedi/api/environment.py#L429-L454) would break only when compiled with Clang; I suspect that disabled test is unnecessary, but if it is necessary then it seems to point to something quite concerning that we shouldn’t just paper over.
