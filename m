From: "Cesar Crusius" <cesar.crusius@stanfordalumni.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix haskellPackages.sqlcipher compilation problems.
Date: Sun, 31 Mar 2024 17:03:16 +0000
Message-ID: <300510.patch.45540637e34a@nixpkgs.nixlore.dev>
In-Reply-To: <300510@nixpkgs.nixlore.dev>
References: <300510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300510/commits/45540637e34ade5da8c827d97fd12ab80091d477
X-GitHub-Login: ccrusius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bindings repository seems locked and abandoned, so I can't
submit a PR against it - fixing it in Nix then.

This works at least on Darwin - I do not have a Linux system to test
this with. Tests still fail, but not due to library problems:
apparently some extra patches would need to be applied to they would
run properly.
---
 .../haskell-modules/configuration-common.nix  |  5 ++
 .../configuration-hackage2nix/broken.yaml     |  1 -
 .../haskell-modules/hackage-packages.nix      |  1 -
 .../patches/sqlcipher-compilation-fixes.patch | 82 +++++++++++++++++++
 4 files changed, 87 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/haskell-modules/patches/sqlcipher-compilation-fixes.patch

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index e9c0303afb55..d464e30915b4 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -3043,6 +3043,11 @@ self: super: {
     hash = "sha256-rCyY4rB/wLspeAbLw1jji5BykYFLnmTjLiUyNkiEXmw";
   }) (super.smtp-mail.override { connection = self.crypton-connection; });
 
+  # Currently the Haskell Sqlcipher bindings repository seems locked abandoned,
+  # https://github.com/figome/haskell-sqlcipher
+  # The patch provides enough fixes to make this compile again.
+  sqlcipher = appendPatch ./patches/sqlcipher-compilation-fixes.patch super.sqlcipher;
+
   # Use recent git version as the hackage version is outdated and not building on recent GHC versions
   haskell-to-elm = overrideSrc {
     version = "unstable-2023-12-02";
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
index ced72a5d30be..823148a302ea 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
@@ -5592,7 +5592,6 @@ broken-packages:
   - spy # failure in job https://hydra.nixos.org/build/233208095 at 2023-09-02
   - sqel # failure in job https://hydra.nixos.org/build/233256622 at 2023-09-02
   - sqids # failure in job https://hydra.nixos.org/build/233213849 at 2023-09-02
-  - sqlcipher # failure in job https://hydra.nixos.org/build/233259217 at 2023-09-02
   - sqlcli # failure in job https://hydra.nixos.org/build/252719841 at 2024-03-16
   - sqlite-easy # failure in job https://hydra.nixos.org/build/252728831 at 2024-03-16
   - sqlite # failure in job https://hydra.nixos.org/build/233215839 at 2023-09-02
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index db12ebd8c773..dada1278af33 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -282353,7 +282353,6 @@ self: {
        description = "Haskell binding to sqlcipher";
        license = lib.licenses.bsd3;
        hydraPlatforms = lib.platforms.none;
-       broken = true;
      }) {inherit (pkgs) openssl;};
 
   "sqlcli" = callPackage
diff --git a/pkgs/development/haskell-modules/patches/sqlcipher-compilation-fixes.patch b/pkgs/development/haskell-modules/patches/sqlcipher-compilation-fixes.patch
new file mode 100644
index 000000000000..097a45151ff4
--- /dev/null
+++ b/pkgs/development/haskell-modules/patches/sqlcipher-compilation-fixes.patch
@@ -0,0 +1,82 @@
+diff --git a/Database/SQL/Types.hs b/Database/SQL/Types.hs
+index aaf92e9..3efad72 100644
+--- a/Database/SQL/Types.hs
++++ b/Database/SQL/Types.hs
+@@ -479,7 +479,7 @@ ppSQLExpr e =
+       BinSQLExpr op e1 e2 -> ppSQLExpr e1 <+> text op <+> ppSQLExpr e2
+       PrefixSQLExpr op e1 -> text op <+> ppSQLExpr e1
+       PostfixSQLExpr op e1-> ppSQLExpr e1 <+> text op
+-      FunSQLExpr f es     -> text f <> parens (commaH ppSQLExpr es)
++      FunSQLExpr f es     -> text f Text.PrettyPrint.HughesPJ.<> parens (commaH ppSQLExpr es)
+       ConstSQLExpr c      -> text c
+       CaseSQLExpr cs el   -> text "CASE" <+> vcat (map ppWhen cs)
+                              <+> text "ELSE" <+> ppSQLExpr el <+> text "END"
+diff --git a/Setup.hs b/Setup.hs
+index aea4278..d2915bd 100644
+--- a/Setup.hs
++++ b/Setup.hs
+@@ -13,7 +13,10 @@ type PreSDistHook = (Args -> SDistFlags -> IO HookedBuildInfo)
+ 
+ 
+ updatePreSDistHook :: (PreSDistHook -> PreSDistHook) -> UserHooks -> UserHooks
+-updatePreSDistHook update hooks@UserHooks{ preSDist = old }  = hooks { preSDist = update old }
++updatePreSDistHook update hooks = hooks
++
++-- updatePreSDistHook :: (PreSDistHook -> PreSDistHook) -> UserHooks -> UserHooks
++-- updatePreSDistHook update hooks@UserHooks{ preSDist = old }  = hooks { preSDist = update old }
+ 
+ 
+ configureSQLCipher :: PreSDistHook -> PreSDistHook
+diff --git a/sqlcipher.cabal b/sqlcipher.cabal
+index 6689bab..4ab1464 100644
+--- a/sqlcipher.cabal
++++ b/sqlcipher.cabal
+@@ -1,12 +1,13 @@
++cabal-version:   3.6
+ Name:            sqlcipher
+-Version:         1.0.1.2
++Version:         1.0.1.3
+ Synopsis:        Haskell binding to sqlcipher
+ Description:
+     Haskell binding to sqlcipher <https://www.zetetic.net/sqlcipher/>.
+ 
+     This was forked from sqlite3 library from Galois, Inc. since sqlcipher share most of its API.
+     .
+-License:         BSD3
++License:         BSD-3-Clause
+ License-file:    LICENSE
+ Author:          figo GmbH
+ Maintainer:      figo GmbH <package+haskell@figo.io>
+@@ -15,7 +16,6 @@ Copyright:
+   Copyright (c) 2016, figo GmbH
+ Homepage:        http://github.com/figome/haskell-sqlcipher
+ Category:        Database
+-cabal-version: >= 1.23
+ build-type:      Custom
+ 
+ -- Cheating here, including the tests/ .cabal +
+@@ -56,7 +57,7 @@ library
+     Database.SQLCipher,
+     Database.SQLCipher.Base,
+     Database.SQLCipher.Types,
+-    Database.SQL
++    Database.SQL,
+     Database.SQL.Types
+ 
+ 
+diff --git a/sqlcipher/sqlite3.c b/sqlcipher/sqlite3.c
+index 3aee1fb..77a6e95 100644
+--- a/sqlcipher/sqlite3.c
++++ b/sqlcipher/sqlite3.c
+@@ -20448,7 +20448,11 @@ static const char* sqlcipher_openssl_get_cipher(void *ctx) {
+ }
+ 
+ static int sqlcipher_openssl_get_key_sz(void *ctx) {
++#if OPENSSL_VERSION_NUMBER < 0x20000000
+   return EVP_CIPHER_key_length(((openssl_ctx *)ctx)->evp_cipher);
++#else
++  return EVP_CIPHER_get_key_length(((openssl_ctx *)ctx)->evp_cipher);
++#endif
+ }
+ 
+ static int sqlcipher_openssl_get_iv_sz(void *ctx) {
