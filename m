From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] idris2Pkgs.idris2-rational: init at 2024-06-29
Date: Sat, 29 Jun 2024 20:53:17 +0000
Message-ID: <323443.c2198332602@nixpkgs.nixlore.dev>
In-Reply-To: <323443@nixpkgs.nixlore.dev>
References: <323443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323443#issuecomment-2198332602
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to get this working with a couple of tweaks, at least up to the point where I got Idris2 build errors. Because `buildIdris` produces a function at the `library` attribute rather than a derivation, you do need to call that function before you get a buildable derivation. I tested this package on your branch as follows:
```shell
nix-build -A idris2Packages.idris2-rational --arg withSource false
```

I needed to replace the hash, naturally, and I also needed to change the `ipkgName` because the .ipkg file's name is just `rational.ipkg`.

Those changes look like:
```diff
diff --git a/pkgs/development/compilers/idris2/rational.nix b/pkgs/development/compilers/idris2/rational.nix
index c6ea805a0429..9657691f9fac 100644
--- a/pkgs/development/compilers/idris2/rational.nix
+++ b/pkgs/development/compilers/idris2/rational.nix
@@ -2,14 +2,14 @@
 
 # Assuming the previous example lives in `lsp-lib.nix`:
 let rationalPkg = idris2Packages.buildIdris {
-      ipkgName = "idris2-rational";
+      ipkgName = "rational";
       version = "2024-06-29";
       src = fetchFromGitea {
          domain = "git.envs.net";
          owner = "iacore";
          repo = "idris2-rational";
          rev = "main";
-         hash = "sha256-0000000000000000000000000000000000000000000=";
+         hash = "sha256-2QnDhaRsJahKszGD3rMTnOv45TBbBt8pubnmLY6sSbw=";
       };
       idrisLibraries = [ ];
     };

```

Once I'd done that, I still hit about 6 errors about non-total functions; perhaps related to a bug fix in the compiler's totality checker more recently than the last time this library was worked on. Alternatively, maybe the library never did compile if it was a work-in-progress project.

For example:
```shell
Error: gcd_div is not total, possibly not terminating due to call to Data.Rational.lcd

Data.Rational:50:1--50:35
 46 |
 47 | divide : Nat -> Nat -> Nat
 48 | divide m n = fromInteger $ (natToInteger m) `div` (natToInteger n)
 49 |
 50 | gcd_div : (Nat, Nat) -> (Nat, Nat)
      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
```
