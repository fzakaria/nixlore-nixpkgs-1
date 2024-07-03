From: "doyougnu" <doyougnu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GHCi: ghc: freeHaskellFunctionPtr: not for me, guv!
Date: Wed, 03 Jul 2024 17:50:00 +0000
Message-ID: <324384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324384
X-GitHub-Login: doyougnu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given this derivation:

```
{ pkgs ? import (builtins.fetchTarball "https://nixos.org/channels/nixos-24.05/nixexprs.tar.xz") {}
}:

with pkgs;

mkShell rec {
  name = "my-shell";

  buildInputs = [ haskell.packages.ghc8107.ghc ];
}
```

ghci will emit `freeHaskellFunctionPtr: not for me, guv!` for every key at its prompt. This is a bug and occurs on nixpkgs-24.05 and 23.11. I did not test `unstable`.

Why does this happen? Because GHC has very particular assumptions about libffi, when those assumptions don't hold we get this error  message from the RTS a particular GHC is built with. See https://gitlab.haskell.org/ghc/ghc/-/issues/20051 

Why did this happen? The ghc-8.10.7 derivation does not specify the version of libffi it pulls in. That version has crept from libffi-3.3 (which is what ghc 8.10.7 in gitlab was released with) to 3.4.4. The version itself is not problematic, what is problematic was the removal of a flag which incited this bug. This happened in [69c24679d695d06e22a544cbed3bd10feff63c5a](https://github.com/NixOS/nixpkgs/commit/69c24679d695d06e22a544cbed3bd10feff63c5a) which explains why this bug begins to occur in 23.11 and not in 23.05.

What's the fix? The fix is to use `libffi_3_3` instead of `libffi` in the ghc-8.10 derivation instead of just `libffi`. I verified that this solves the bug locally.

Just making this issue as a log. PR incoming...

---
GitHub: https://github.com/NixOS/nixpkgs/issues/324384
