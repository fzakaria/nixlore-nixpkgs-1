From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/by-name: `testVersion` -> `versionCheckHook` where applicable
Date: Tue, 16 Jul 2024 03:08:16 +0000
Message-ID: <327517.c2229916794@nixpkgs.nixlore.dev>
In-Reply-To: <327517@nixpkgs.nixlore.dev>
References: <327517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327517#issuecomment-2229916794
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This gets executed in the build environment rather than a separate test eevironment.

This is an "issue" with the hook itself and should have been discussed in #320266. The changes here simply follow the docs [recommendation](https://github.com/NixOS/nixpkgs/blob/7887a3cd00b338d0100d609a7e80abf566337aa0/pkgs/stdenv/generic/make-derivation.nix#L248) of preferring `checkVersionHook`. If you would like to discuss this further, feel free to open a separate issue

> This basically breaks cross-compilation unless you also have binfmt set up, which in turn further restricts the platforms these packages can be built on (and you have to deal with emulation, which presumably you wanted to avoid in the first place if you were cross-compiling...)

As already [mentioned](https://github.com/NixOS/nixpkgs/pull/320266#pullrequestreview-2147943515) in the original PR, the installCheck phase is [disabled](https://github.com/NixOS/nixpkgs/blob/7887a3cd00b338d0100d609a7e80abf566337aa0/pkgs/stdenv/generic/make-derivation.nix#L248) for cross compiled builds. This is not an issue

> Simplification shouldn't introduce incorrect designs

Aside from what you mentioned above...what is incorrect here?

> Unclear

Many packages require workarounds in filtering their output to use `testVersion` -- two examples are [fastfetch](https://github.com/NixOS/nixpkgs/blob/7887a3cd00b338d0100d609a7e80abf566337aa0/pkgs/by-name/fa/fastfetch/package.nix#L157) and [menulibre](https://github.com/NixOS/nixpkgs/blob/7887a3cd00b338d0100d609a7e80abf566337aa0/pkgs/by-name/me/menulibre/package.nix#L53). Other packages also did things similar to the new hook, such as using `--help` to test and/or find a version -- see [dependabot-cli](https://github.com/NixOS/nixpkgs/blob/7887a3cd00b338d0100d609a7e80abf566337aa0/pkgs/by-name/de/dependabot-cli/package.nix#L45) and [flite](https://github.com/NixOS/nixpkgs/blob/7887a3cd00b338d0100d609a7e80abf566337aa0/pkgs/by-name/fl/flite/package.nix#L62) for examples of this

> except r-ryantm and ofborg already build the tests anyway

Many contributors look over this though, and it commonly results in these tests failing in PRs when they could have otherwise been caught earlier. This obviously isn't a knock against `testVersion` or `passthru.tests` in general (making sure contributors are correct is ofborgs job after all), but an advantage here nonetheless

> We should consistently use testVersion imo

Once again, feel free to open another issue to discuss this further. For now, the docs explicitly state `checkVersionHook` should be preferred

> Those builders should be fixed instead

I 100% agree! Until then though, this does avoid the issue
