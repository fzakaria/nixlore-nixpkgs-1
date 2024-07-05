From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: remove __attrsFailEvaluation, buildHaskellPackages, and generateOptparseApplicativeCompletions special cases
Date: Fri, 05 Jul 2024 16:28:51 +0000
Message-ID: <324691.c2211144684@nixpkgs.nixlore.dev>
In-Reply-To: <324691@nixpkgs.nixlore.dev>
References: <324691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324691#issuecomment-2211144684
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How come generateOptParseApplicativeCompletions no longer causes a failure?

I can't cause it to _ever_ generate a failure.

```
$ git checkout 5a0a700
HEAD is now at 5a0a700663ad Merge pull request #269356 from amjoseph-nixpkgs/pr/release-outpaths-
... editing snipped ...
$ git diff
diff --git a/pkgs/development/haskell-modules/make-package-set.nix b/pkgs/development/haskell-modules/make-package-set.nix
index 294ca295f22b..c39c934bed64 100644
--- a/pkgs/development/haskell-modules/make-package-set.nix
+++ b/pkgs/development/haskell-modules/make-package-set.nix
@@ -614,7 +614,7 @@ in package-set { inherit pkgs lib callPackage; } self // {
        Type: [str] -> drv -> drv
     */
     generateOptparseApplicativeCompletions =
-      (self.callPackage (
+      self.callPackage (
         { stdenv }:

         commands:
@@ -623,7 +623,7 @@ in package-set { inherit pkgs lib callPackage; } self // {
         if stdenv.buildPlatform.canExecute stdenv.hostPlatform
         then lib.foldr haskellLib.__generateOptparseApplicativeCompletion pkg commands
         else pkg
-      ) { }) // { __attrsFailEvaluation = true; };
+      ) { };

     /*
       Modify given Haskell package to force GHC to employ the LLVM
diff --git a/pkgs/top-level/release-attrpaths-superset.nix b/pkgs/top-level/release-attrpaths-superset.nix
index 673b63a5ac34..fdfcda68f628 100644
--- a/pkgs/top-level/release-attrpaths-superset.nix
+++ b/pkgs/top-level/release-attrpaths-superset.nix
@@ -74,7 +74,6 @@ let

     buildHaskellPackages = true;
     buildPackages = true;
-    generateOptparseApplicativeCompletions = true;

     callPackage = true;
     mkDerivation = true;
$ nix-build pkgs/test/release/default.nix
... test execution snipped ...
/nix/store/a5hs2136icqxwi7d1y6yaqx1vvvsxkyc-all-attrs-eval-under-tryEval
```

If `@amjoseph-nixpkgs` were around, they might be able to help understand how these lines ended up in the patch. My best guess is some path dependent reason that went away with a change to the implementation.
