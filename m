From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] haskell-modules/generic-builder: rename nativeGhc to setupGhc
Date: Tue, 18 Feb 2025 18:50:04 +0000
Message-ID: <383165.patch.9655bf2f6270@nixpkgs.nixlore.dev>
In-Reply-To: <383165@nixpkgs.nixlore.dev>
References: <383165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383165/commits/9655bf2f627057fe526a38f6e695951941958656
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is more in line with the other names. Also "ghc" could be "native"
as well, when we're not cross. So "native" is not really a useful
distinction to make.

It's used to compile Setup.hs - so let's call it that way.
---
 .../haskell-modules/generic-builder.nix            | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index 4c7db9d149e9..0ca8d05a2dc7 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -232,7 +232,7 @@ let
   #
   # Same as our GHC, unless we're cross, in which case it is native GHC with the
   # same version, or ghcjs, in which case its the ghc used to build ghcjs.
-  nativeGhc = buildHaskellPackages.ghc;
+  setupGhc = buildHaskellPackages.ghc;
 
   # the target dir for haddock documentation
   docdir = docoutput: docoutput + "/share/doc/" + pname + "-" + version;
@@ -438,7 +438,7 @@ let
     ++ optionals doBenchmark benchmarkPkgconfigDepends;
 
   depsBuildBuild =
-    [ nativeGhc ]
+    [ setupGhc ]
     # CC_FOR_BUILD may be necessary if we have no C preprocessor for the host
     # platform. See crossCabalFlags above for more details.
     ++ lib.optionals (!stdenv.hasCC) [ buildPackages.stdenv.cc ];
@@ -498,7 +498,7 @@ let
     "lib/${ghc.targetPrefix}${ghc.haskellCompilerName}" + lib.optionalString (ghc ? hadrian) "/lib";
   ghcLibdir = mkGhcLibdir ghc;
 
-  nativeGhcCommand = "${nativeGhc.targetPrefix}ghc";
+  setupGhcCommand = "${setupGhc.targetPrefix}ghc";
 
   buildPkgDb = thisGhc: packageConfDir: ''
     # If this dependency has a package database, then copy the contents of it,
@@ -510,7 +510,7 @@ let
     # we compile with it, and doing so can result in having multiple copies of
     # e.g. Cabal in the database with the same name and version, which is
     # ambiguous.
-    if [ -d "$p/${mkGhcLibdir thisGhc}/package.conf.d" ] && [ "$p" != "${ghc}" ] && [ "$p" != "${nativeGhc}" ]; then
+    if [ -d "$p/${mkGhcLibdir thisGhc}/package.conf.d" ] && [ "$p" != "${ghc}" ] && [ "$p" != "${setupGhc}" ]; then
       cp -f "$p/${mkGhcLibdir thisGhc}/package.conf.d/"*.conf ${packageConfDir}/
       continue
     fi
@@ -628,9 +628,9 @@ lib.fix (
         # pkgs* arrays defined in stdenv/setup.hs
         + ''
           for p in "''${pkgsBuildBuild[@]}" "''${pkgsBuildHost[@]}" "''${pkgsBuildTarget[@]}"; do
-            ${buildPkgDb nativeGhc "$setupPackageConfDir"}
+            ${buildPkgDb setupGhc "$setupPackageConfDir"}
           done
-          ${nativeGhcCommand}-pkg --package-db="$setupPackageConfDir" recache
+          ${setupGhcCommand}-pkg --package-db="$setupPackageConfDir" recache
         ''
         # For normal components
         + ''
@@ -711,7 +711,7 @@ lib.fix (
         done
 
         echo setupCompileFlags: $setupCompileFlags
-        ${nativeGhcCommand} $setupCompileFlags --make -o Setup -odir $builddir -hidir $builddir $i
+        ${setupGhcCommand} $setupCompileFlags --make -o Setup -odir $builddir -hidir $builddir $i
 
         runHook postCompileBuildDriver
       '';
