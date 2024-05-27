From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskellPackages.mkDerivation: `passthru` attributes for executables, testExecutables and benchExecutables
Date: Mon, 27 May 2024 15:36:26 +0000
Message-ID: <315129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315129
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey :wave: 

I've recently migrated a project from haskell.nix to nixpkgs/cabal2nix.
One thing I found quite useful in haskell.nix was the ability to directly reference executables, test executables and benchmark executables, e.g.:

Cabal:

```cabal
executable my-package-foo
  main-is: MyPackageFoo.hs

executable my-package-bar
  main-is: MyPackageBar.hs
```

```nix
my-package-foo = my-package.exes.my-package-foo
my-package-bar = my-package.exes.my-package-bar
```

I had a look at `fromPackageDescription`, as well as the `Pretty` instance of `Derivation`,
and I think it wouldn't be too hard to generate something like this:

```nix
mkDerivation {
  # ...
  passthru = {
    executables = {
      my-package-foo = haskell.lib.compose.setBuildTarget "my-package-foo" my-package;
      my-package-bar = haskell.lib.compose.setBuildTarget "my-package-foo" my-package;
    };
    testExecutables = {
      my-package-foo-spec = haskell.lib.compose.setBuildTarget "my-package-foo-spec" my-package;
      my-package-bar-integration = haskell.lib.compose.setBuildTarget "my-package-bar-intergration" my-package;
    };
    benchExecutables = # ...
  };
}
```

What do you think?
Am I missing something? Would you consider this a useful feature?

An obvious downside would be the need for `my-package` to be passed in via `callPackage`.
This could be mitigated by providing executable names instead of derivations.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/315129
