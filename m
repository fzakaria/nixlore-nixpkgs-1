From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libgit2: 1.7.2 -> 1.8.1; python312Packages.pygit2: 1.14.1 -> 1.15.0
Date: Fri, 02 Aug 2024 05:24:06 +0000
Message-ID: <317275.c2264582118@nixpkgs.nixlore.dev>
In-Reply-To: <317275@nixpkgs.nixlore.dev>
References: <317275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317275#issuecomment-2264582118
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect claims that 602760ce42b83bf9071f52d97adcbebc046f5fe1 `libgit2: fix incorrect recursive structure in tests` broke the eval of `libgit2.tests` in `staging` as:

```
$ nix build --no-link -f. libgit2.tests

error:
       … while calling a functor (an attribute set with a '__functor' attribute)
         at pkgs/development/libraries/libgit2/default.nix:73:40:
           72|
           73|   passthru.tests = lib.mapAttrs (_: v: v.override { libgit2 = finalAttrs.finalPackage; }) {
             |                                        ^
           74|     inherit libgit2-glib;

       … while calling a functor (an attribute set with a '__functor' attribute)
         at lib/customisation.nix:144:43:
          143|       # Re-call the function but with different arguments
          144|       overrideArgs = mirrorArgs (newArgs: makeOverridable f (overrideWith newArgs));
             |                                           ^
          145|       # Change the result of the function call by applying g to it

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: function 'anonymous lambda' called with unexpected argument 'libgit2'
       at pkgs/applications/version-management/gitstatus/default.nix:1:1:
            1| { callPackage, lib, stdenv, fetchFromGitHub, git, zsh }:
             | ^
            2|
```

I think it says that `gitstatus` does not have an immediate `libgit2` input.
