From: "Fiona Zhao" <fiona.zyue@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/48] Disable HLS plugins with dependencies not yet supporting GHC 9.8
Date: Tue, 12 Dec 2023 04:42:47 +0000
Message-ID: <273710.patch.1e1db7131b71@nixpkgs.nixlore.dev>
In-Reply-To: <273710@nixpkgs.nixlore.dev>
References: <273710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273710/commits/1e1db7131b71f0955ba2ff8bb8af6891b0f24920
X-GitHub-Login: moonshxne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- `ghc-exactprint`: [ghc-9.8.1 build failure](https://github.com/alanz/ghc-exactprint/issues/131), so we disable `hls-refactor-plugin`, `hls-class-plugin`, `hls-rename-plugin`, `hls-retrie-plugin`, and `hls-splice-plugin`
- `hlint`: [`cabal install hlint` fails with ghc-9.8.1](https://github.com/ndmitchell/hlint/issues/1545), so we disable `hls-hlint-plugin`
---
 .../haskell-modules/configuration-ghc-9.8.x.nix | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
index b4d9a78c49b9..7bd3bc99bc4c 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
@@ -56,6 +56,7 @@ self: super: {
   fourmolu = super.fourmolu_0_14_1_0;
   free = super.free_5_2;
   # ghc-lib 9.8.1.20231121 required for Cabal to build: https://github.com/digital-asset/ghc-lib/issues/495
+  
   ghc-lib = super.ghc-lib_9_8_1_20231121;
   ghc-lib-parser = super.ghc-lib-parser_9_8_1_20231121;
   ghc-lib-parser-ex = super.ghc-lib-parser-ex_9_8_0_0;
@@ -109,6 +110,18 @@ self: super: {
   # https://github.com/maoe/ghc-trace-events/issues/12
   ghc-trace-events = doJailbreak super.ghc-trace-events;
 
+  # https://haskell-language-server.readthedocs.io/en/latest/support/plugin-support.html
+  # lmao
+  haskell-language-server = super.haskell-language-server.override {
+    hls-refactor-plugin = null;
+    hls-class-plugin = null;
+    hls-hlint-plugin = null;
+    hls-rename-plugin = null;
+    hls-floskell-plugin = null;
+    hls-retrie-plugin = null;
+    hls-splice-plugin = null;
+  };
+
   hiedb = dontCheck super.hiedb;
 
   hpc-coveralls = doJailbreak super.hpc-coveralls; # https://github.com/guillaume-nargeot/hpc-coveralls/issues/82
@@ -123,9 +136,7 @@ self: super: {
   newtype-generics = doJailbreak super.newtype-generics; # base >=4.9 && <4.19
 
   # https://github.com/haskell-primitive/primitive-unlifted/issues/39
-  primitive-unlifted = doJailbreak super.primitive-unlifted; # bytestring >=0.10.8.2 && <0.12
-
-  retrie = doJailbreak super.retrie; # base >=4.11 && <4.18, bytestring >=0.10.8 && <0.12
+  primitive-unlifted = doJailbreak super.primitive-unlifted_2_1_0_0; # bytestring >=0.10.8.2 && <0.12
 
   wl-pprint-extras = doJailbreak super.wl-pprint-extras; # containers >=0.4 && <0.6 is too tight; https://github.com/ekmett/wl-pprint-extras/issues/17
 }
