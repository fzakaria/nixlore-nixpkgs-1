From: =?utf-8?q?Na=C3=AFm_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] haskellPackages: refactor csound overrides
Date: Tue, 28 Nov 2023 18:08:08 +0000
Message-ID: <270705.patch.272fa4a1c04e@nixpkgs.nixlore.dev>
In-Reply-To: <270705@nixpkgs.nixlore.dev>
References: <270705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270705/commits/272fa4a1c04e1bb052abb40fe224704508d2c1f7
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix  | 103 ++++++++++--------
 1 file changed, 56 insertions(+), 47 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 0d49c7f1256d..56d30f78ddae 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -14,12 +14,6 @@
 let
   inherit (pkgs) fetchpatch fetchpatch2 lib;
   inherit (lib) throwIfNot versionOlder versions;
-  csound_src_git = pkgs.fetchFromGitHub {
-    owner = "spell-music";
-    repo = "csound-expression";
-    rev = "345df2c91c9831dd895f58951990165598504814";
-    hash = "sha256-6qPiKsZwZpqB2kmckKDKyQPTcWPIaVwi+EYs74tRod0=";
-  };
 in
 
 with haskellLib;
@@ -924,47 +918,62 @@ self: super: {
     '';
   }) super.structured-haskell-mode;
 
-  # Compilation on recent GHC is fixed on git, but not yet on hackage
-  # https://github.com/spell-music/csound-expression/pull/68
-  csound-expression-typed =
-    assert super.csound-expression-typed.version == "0.2.7";
-    overrideCabal (drv: {
-      src = csound_src_git + "/csound-expression-typed";
-      editedCabalFile = null;
-    }) super.csound-expression-typed;
-
-  csound-expression-dynamic =
-    assert super.csound-expression-dynamic.version == "0.3.9";
-    overrideCabal (drv: {
-      src = csound_src_git + "/csound-expression-dynamic";
-      editedCabalFile = null;
-      libraryHaskellDepends = drv.libraryHaskellDepends ++ [
-        self.base64-bytestring self.cereal self.cereal-text
-        self.cryptohash-sha256 self.pretty-show self.safe
-        self.unordered-containers self.vector self.wl-pprint-text
-      ];
-    }) super.csound-expression-dynamic;
-
-  csound-expression =
-    assert super.csound-expression.version == "5.4.3";
-    overrideCabal (drv: {
-      src = csound_src_git + "/csound-expression";
-      editedCabalFile = null;
-    }) super.csound-expression;
-
-  csound-expression-opcodes =
-    assert super.csound-expression-opcodes.version == "0.0.5.1";
-    overrideCabal (drv: {
-      src = csound_src_git + "/csound-expression-opcodes";
-      editedCabalFile = null;
-    }) super.csound-expression-opcodes;
-
-  csound-sampler =
-    assert super.csound-sampler.version == "0.0.10.1";
-    overrideCabal (drv: {
-      src = csound_src_git + "/csound-sampler";
-      editedCabalFile = null;
-    }) super.csound-sampler;
+  inherit (let
+    csound_src_git = pkgs.fetchFromGitHub {
+      owner = "spell-music";
+      repo = "csound-expression";
+      rev = "345df2c91c9831dd895f58951990165598504814";
+      hash = "sha256-6qPiKsZwZpqB2kmckKDKyQPTcWPIaVwi+EYs74tRod0=";
+    };
+  in {
+    # Compilation on recent GHC is fixed on git, but not yet on hackage
+    # https://github.com/spell-music/csound-expression/pull/68
+    csound-expression-typed =
+      assert super.csound-expression-typed.version == "0.2.7";
+      overrideCabal (drv: {
+        src = csound_src_git + "/csound-expression-typed";
+        editedCabalFile = null;
+      }) super.csound-expression-typed;
+
+    csound-expression-dynamic =
+      assert super.csound-expression-dynamic.version == "0.3.9";
+      overrideCabal (drv: {
+        src = csound_src_git + "/csound-expression-dynamic";
+        editedCabalFile = null;
+        libraryHaskellDepends = drv.libraryHaskellDepends ++ [
+          self.base64-bytestring self.cereal self.cereal-text
+          self.cryptohash-sha256 self.pretty-show self.safe
+          self.unordered-containers self.vector self.wl-pprint-text
+        ];
+      }) super.csound-expression-dynamic;
+
+    csound-expression =
+      assert super.csound-expression.version == "5.4.3";
+      overrideCabal (drv: {
+        src = csound_src_git + "/csound-expression";
+        editedCabalFile = null;
+      }) super.csound-expression;
+
+    csound-expression-opcodes =
+      assert super.csound-expression-opcodes.version == "0.0.5.1";
+      overrideCabal (drv: {
+        src = csound_src_git + "/csound-expression-opcodes";
+        editedCabalFile = null;
+      }) super.csound-expression-opcodes;
+
+    csound-sampler =
+      assert super.csound-sampler.version == "0.0.10.1";
+      overrideCabal (drv: {
+        src = csound_src_git + "/csound-sampler";
+        editedCabalFile = null;
+      }) super.csound-sampler;
+  })
+    csound-expression-typed
+    csound-expression-dynamic
+    csound-expression
+    csound-expression-opcodes
+    csound-sampler
+    ;
 
   # Make elisp files available at a location where people expect it.
   hindent = (overrideCabal (drv: {
