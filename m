From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `haskellPackages.shellFor`: Why is `packages` param a function?
Date: Thu, 12 Jun 2025 00:10:47 +0000
Message-ID: <415997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415997
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the Haskell package sets (`haskell.packages.*` / `haskellPackages`), the `shellFor` function is used to create a development shell (like `pkgs.mkShell`) for a given package, e.g.:

```nix
haskellPackages.shellFor {
  packages = hsPkgs: [hsPkgs.fourmolu];
}
```

Given that the package set in use is already explicit (the `shellFor` function is located _within_ it), why is the [`packages` parameter](
https://github.com/NixOS/nixpkgs/blob/1ebb027426cc806ce79c9a2a5bb56efd435af656/pkgs/development/haskell-modules/make-package-set.nix#L448-L450) a function and not a list?

That is, why not have this interface:

```nix
haskellPackages.shellFor {
  packages = [haskellPackages.fourmolu];
}
```

It sort of makes sense: this at least makes it less likely that users do something silly and provide a package built with a different compiler:

```
haskell.packages.ghc910.shellFor {
  packages = _: [haskell.packages.ghc96.fourmolu];
}
```

But the parameter _could_ be anything, which makes the code much harder to reason about unless you already know exactly what it does. Similarly, I'd expect that an assert (like `assert (lib.all (p: p.compiler.outPath == self.ghc.outPath) packages`) would serve the same purpose.

I couldn't find any documentation for this, so I'm curious if there's a rationale other than what I've guessed above. (I don't think we can easily change this interface, but we can document the reasoning behind it.)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/415997
