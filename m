From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Should we enforce `passthru.tests` to be an attrset (and not a list)?
Date: Tue, 28 Apr 2026 18:09:10 +0000
Message-ID: <290492.c4337933995@nixpkgs.nixlore.dev>
In-Reply-To: <290492@nixpkgs.nixlore.dev>
References: <290492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290492#issuecomment-4337933995
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd ping the maintainers of these packages.

Good idea! It turns out there are no more top-level packages with a `passthru.tests` list - the following prints `0`:
```
pkgs = import <nixpkgs> {}
evaluable = pkg: (builtins.tryEval pkg).success
evaluablePkgs = pkgs.lib.filterAttrs (_name: pkg: evaluable pkg) pkgs
hasTests = pkg: (pkg.passthru or {}) ? tests
testedPkgs = pkgs.lib.filterAttrs (_name: pkg: hasTests pkg) evaluablePkgs
testable =  pkg: (builtins.tryEval pkg.passthru.tests).success
testablePkgs = pkgs.lib.filterAttrs (_name: pkg: testable pkg) testedPkgs
builtins.length (builtins.attrNames (pkgs.lib.filterAttrs (_name: pkg: builtins.isList pkg.passthru.tests) testablePkgs))
```
Shout-out to @jopejoe1!

A quick search for `tests = [` in `*.nix` seems to confirm this - none of the results look like `passthru` contents. But I'm not sure how you'd enforce this.
