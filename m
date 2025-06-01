From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] modules.nixosTest.setPackage: init
Date: Sun, 01 Jun 2025 01:53:37 +0000
Message-ID: <299542.c2926271812@nixpkgs.nixlore.dev>
In-Reply-To: <299542@nixpkgs.nixlore.dev>
References: <299542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299542#issuecomment-2926271812
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've applied this to two tests and packages I maintain, which led me to develop the `set-package.nix` module for the test framework.
The new `setPackage` isn't as general as `extendNixOS`, but it is more _guided_ and it takes care of the unsupported intersection of passthru tests, overriding and a non-Linux virtualization host, and does so in a mostly transparent way.

This has increased the diff size a fair bit, but most of the changes to the two packages are trivial.

The commit history also shows the non-`set-package.nix` solution which wouldn't support e.g. `ghostunnel.tests.nixos` on Darwin. That's not essential for review.

-----

Tested happy flow with:
```bash
(set -x; for package in cassandra_4 ghostunnel; do for system in x86_64-linux aarch64-darwin; do nix-build -A $package.tests.nixos --argstr system $system; nix-build -A nixosTests.$package --argstr system $system; done; done)
```
-----

Tested expected error with:
```nix
nix-repl> with import ./. { system = "aarch64-darwin"; }; (ghostunnel.overrideAttrs { name = "yolotunnel"; }).tests.nixos
```
&lt;snip>
```
       … while evaluating the option `nodes.service.services.ghostunnel.package':

       … while evaluating definitions from `/home/user/h/nixpkgs/nixos/tests/ghostunnel.nix, via option setPackage.<function body>':

       error: It seems that you are trying to run a NixOS test which is part of a package that has been overridden.
       This can be done - just not through the package `tests` attribute, because this package only knows about its own overrides, not the ones that should be applied to the Linux variation of it.
       You can construct the correct test, e.g.:

           let
             # Let's assume you have package sets like this:
             pkgsForLinux = nixpkgs { system = ...; }; # e.g. aarch64-linux
             nativePkgs = nixpkgs { system = ...; }; # e.g. aarch64-darwin

             myOverrides = ...;

             # You just invoked something like myFoo.tests where
             #   myFoo = nativePkgs.foo.overrideAttrs myOverrides;
             # or it might have been:
             #   nativePkgs.nixosTests.foo.setPackage myFoo

             # Instead, create
             myFooForLinux = pkgsLinux.foo.overrideAttrs myOverrides;
           in
             # So that you can construct the correct test like this:
             nativePkgs.nixosTests.foo.setPackage myFooForLinux

       Or if you're defining the test file outside of Nixpkgs, it might look like this:

           (nativePkgs.testers.runNixOSTest ./foo-test.nix).setPackage myFooForLinux
```
