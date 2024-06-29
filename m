From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] idris2Pkgs.idris2-rational: init at 2024-06-29
Date: Sat, 29 Jun 2024 23:33:52 +0000
Message-ID: <323443.c2198373482@nixpkgs.nixlore.dev>
In-Reply-To: <323443@nixpkgs.nixlore.dev>
References: <323443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323443#issuecomment-2198373482
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Last bit of unsolicited help I'll give is that the following `default.nix` is what I just created inside a clone of the `rational` package to enter a dev shell with `nix-shell -A shell` and poke around at the rational package itself. I wasn't taking much care to actually understand the package, but I did determine that the following one-line change would get this library building if you wanted to fork it, fix it, and get on with what you were going to do with it.

`default.nix`:
```nix
{ nixpkgs ? import <nixpkgs> {} }:
let
  inherit (nixpkgs)
  mkShell
  idris2Packages;

  inherit (idris2Packages) buildIdris idris2 idris2Lsp;

  rationalPkg = buildIdris {
    src = ./.;
    ipkgName = "rational";
    idrisLibraries = [];
  };
in
rec {
  package = rationalPkg.library {};

  shell = mkShell {
    packages = [
      idris2
      idris2Lsp
    ];

    inputsFrom = [
      package
    ];
  };
}
```
small change to get package building:
```diff
diff --git a/src/Data/Rational.idr b/src/Data/Rational.idr
index 0566373..91c8e5b 100644
--- a/src/Data/Rational.idr
+++ b/src/Data/Rational.idr
@@ -42,7 +42,7 @@ lcd 0 _ = 1
 lcd _ 0 = 1
 lcd m 1 = 1
 lcd 1 n = 1
-lcd m n = if m > n then lcd n (assert_smaller m (m `minus` n)) else lcd n m
+lcd m n = if m > n then lcd n (assert_smaller m (m `minus` n)) else assert_total $ lcd n m
 
 divide : Nat -> Nat -> Nat
 divide m n = fromInteger $ (natToInteger m) `div` (natToInteger n)

```
