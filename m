From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] callFunction: init
Date: Tue, 16 Jan 2024 19:31:38 +0000
Message-ID: <274179.c1894383453@nixpkgs.nixlore.dev>
In-Reply-To: <274179@nixpkgs.nixlore.dev>
References: <274179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274179#issuecomment-1894383453
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a usecase for this a few months back.

In `pkgs/pkgs-lib/tests/default.nix`, there's a function that flattens out a tree of tests, in order for hydra to build them. Some of these tests would make sense to include in a file that reside within the root of the directory that contains the subtests. Inside this file, the tests would need to be further callpackaged, so the file needs `pkgs` as an argument. Unfortunately, when you callpackage this file which does not result in a derivation, the flattening function fails because it finds a non-derivation attrset that includes `override` and `overrideDerivation`.

https://github.com/NixOS/nixpkgs/blob/31e086b3500f686e4b5df2ff4dc6596614e4fef1/pkgs/pkgs-lib/tests/default.nix#L13-L46

Sure, we could adjust the flattening function to filter out any override functions first. But it would be nice to have some sort of "fill-out-the-args" function that you can use to create a clean tree, and be able to create recursive functions with the assumption that the input is simply going to be a tree of derivations. I don't think anyone will ever need to override this tree, let alone would they have any attribute path to do so as it gets flattened.

I ended up avoiding the problem by doing a manual import with `inherit pkgs`. But I spent some time conspiring to create this hack:

```nix
importTestSet = path: args:
  (removeAttrs (pkgs.callPackage path args) ["override" "overrideDerivation"]);
```
