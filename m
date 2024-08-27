From: "Eldritch Cookie" <eldritch.cookie@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/35] haskell.packages.ghc910.haskell-language-server: fix package
Date: Tue, 27 Aug 2024 20:03:26 +0000
Message-ID: <337783.patch.f2d1b5cfe7ac@nixpkgs.nixlore.dev>
In-Reply-To: <337783@nixpkgs.nixlore.dev>
References: <337783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337783/commits/f2d1b5cfe7ac2867f46213c9f2132908f39b4329
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../configuration-ghc-9.10.x.nix              | 13 +++++++---
 .../configuration-hackage2nix/main.yaml       |  1 +
 .../transitive-broken.yaml                    | 17 +++++++++++--
 .../haskell-modules/hackage-packages.nix      | 25 ++++++++++++++++++-
 4 files changed, 50 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
index a41e2cebc2bf..0dd47690b4dc 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
@@ -68,11 +68,14 @@ self: super: {
   apply-refact = doDistribute self.apply-refact_0_14_0_0;
   attoparsec-aeson = doDistribute self.attoparsec-aeson_2_2_2_0;
   extensions = doDistribute self.extensions_0_1_0_2;
+  fourmolu = doDistribute self.fourmolu_0_16_2_0;
   hashable = doDistribute self.hashable_1_4_7_0;
   integer-conversion = doDistribute self.integer-conversion_0_1_1;
   ghc-lib-parser = doDistribute self.ghc-lib-parser_9_10_1_20240511;
+  ghc-lib-parser-ex = doDistribute self.ghc-lib-parser-ex_9_10_0_0;
   lens = doDistribute self.lens_5_3_2;
   lukko = doDistribute self.lukko_0_1_2;
+  ormolu = doDistribute self.ormolu_0_7_7_0;
   primitive = doDistribute (dontCheck self.primitive_0_9_0_0); # tests introduce a recursive dependency via hspec
   quickcheck-instances = doDistribute self.quickcheck-instances_0_3_31;
   rebase = doDistribute self.rebase_1_21_1;
@@ -83,15 +86,15 @@ self: super: {
   uuid-types = doDistribute self.uuid-types_1_0_6;
 
   # A given major version of ghc-exactprint only supports one version of GHC.
-  ghc-exactprint = doDistribute self.ghc-exactprint_1_10_0_0;
-  ghc-exactprint_1_10_0_0 = addBuildDepends [
+  ghc-exactprint = doDistribute self.ghc-exactprint_1_9_0_0;
+  ghc-exactprint_1_9_0_0 = addBuildDepends [
     self.Diff
     self.extra
     self.ghc-paths
     self.silently
     self.syb
     self.HUnit
-  ] super.ghc-exactprint_1_10_0_0;
+  ] super.ghc-exactprint_1_9_0_0;
 
   #
   # Jailbreaks
@@ -120,4 +123,8 @@ self: super: {
   lukko_0_1_2 = dontCheck super.lukko_0_1_2; # doesn't compile with tasty ==1.4.*
   resolv = dontCheck super.resolv; # doesn't compile with filepath ==1.5.*
   primitive-unlifted = dontCheck super.primitive-unlifted; # doesn't compile with primitive ==0.9.*
+
+  haskell-language-server = disableCabalFlag "retrie" (disableCabalFlag "hlint" (disableCabalFlag "stylishhaskel" (super.haskell-language-server.override {stylish-haskell = null;retrie = null;apply-refact=null;hlint = null;})));
+
+
 }
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index bac7d621854b..cb0e9538c901 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -66,6 +66,7 @@ extra-packages:
   - ghc-exactprint == 1.5.*             # 2023-03-30: needed for GHC == 9.2
   - ghc-exactprint == 1.6.*             # 2023-03-30: needed for GHC == 9.4
   - ghc-exactprint == 1.8.*             # 2024-05-20: needed for GHC == 9.8
+  - ghc-exactprint == 1.9.*             # 2024-08-27: needed for GHC == 9.10
   - ghc-lib == 9.2.*                    # 2022-02-17: preserve for GHC 8.10, 9.0
   - ghc-lib == 9.8.*                    # 2024-05-19: preserve for GHC 9.8
   - ghc-lib-parser == 9.2.*             # 2022-02-17: preserve for GHC 8.10, 9.0
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
index b5c5719ff0d2..6f0206c3e7c7 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
@@ -783,6 +783,7 @@ dont-distribute-packages:
  - category
  - category-extras
  - cattrap
+ - cauldron
  - cctools-workqueue
  - cef3-simple
  - ceilometer-common
@@ -1418,6 +1419,9 @@ dont-distribute-packages:
  - fpnla-examples
  - frame-markdown
  - freckle-app
+ - freckle-http
+ - freckle-memcached
+ - freckle-otel
  - free-functors
  - free-game
  - free-theorems-seq-webui
@@ -2213,6 +2217,8 @@ dont-distribute-packages:
  - hsyslog-tcp
  - html-kure
  - html2hamlet
+ - htmx-lucid
+ - htmx-servant
  - htoml-parse
  - htsn-import
  - http-client-auth
@@ -2585,6 +2591,7 @@ dont-distribute-packages:
  - list-t-html-parser
  - list-tuple
  - list-witnesses
+ - list1
  - listenbrainz-client
  - liszt
  - lit
@@ -2913,7 +2920,7 @@ dont-distribute-packages:
  - nonlinear-optimization-backprop
  - not-gloss
  - not-gloss-examples
- - nothunks_0_2_1_1
+ - nothunks_0_3_0_0
  - notmuch-web
  - now-haskell
  - nri-env-parser
@@ -2963,7 +2970,6 @@ dont-distribute-packages:
  - opc-xml-da-client
  - open-adt-tutorial
  - open-typerep
- - opencv-extra
  - openpgp-Crypto
  - openpgp-crypto-api
  - openssh-github-keys
@@ -3463,6 +3469,7 @@ dont-distribute-packages:
  - rv
  - s-expression
  - safe-coloured-text-layout-gen
+ - safe-coloured-text-layout-gen_0_0_0_1
  - safe-coupling
  - safe-failure
  - safe-failure-cme
@@ -3820,8 +3827,10 @@ dont-distribute-packages:
  - syb-with-class-instances-text
  - sydtest-amqp
  - sydtest-webdriver-screenshot
+ - sydtest-webdriver-screenshot_0_1_0_0
  - sydtest-webdriver-yesod
  - sydtest-yesod
+ - sydtest_0_17_0_0
  - sylvia
  - symantic-atom
  - symantic-http-demo
@@ -4004,6 +4013,7 @@ dont-distribute-packages:
  - type-sub-th
  - typed-admin
  - typed-encoding-encoding
+ - typed-gui
  - typed-streams
  - typedflow
  - typelevel
@@ -4185,6 +4195,9 @@ dont-distribute-packages:
  - wheb-strapped
  - whitespace
  - wholepixels
+ - wikimusic-api
+ - wikimusic-api-spec
+ - wikimusic-ssr
  - wikipedia4epub
  - wild-bind-indicator
  - wild-bind-task-x11
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 4cceafb56bc2..611e8a43805c 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -62683,6 +62683,7 @@ self: {
        ];
        description = "Toy dependency injection framework";
        license = lib.licenses.bsd3;
+       hydraPlatforms = lib.platforms.none;
        mainProgram = "cauldron-example-wiring";
      }) {};
 
@@ -113267,6 +113268,7 @@ self: {
        ];
        description = "...";
        license = lib.licenses.mit;
+       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "freckle-kafka" = callPackage
@@ -113314,6 +113316,7 @@ self: {
        ];
        description = "..";
        license = lib.licenses.mit;
+       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "freckle-otel" = callPackage
@@ -113339,6 +113342,7 @@ self: {
        ];
        description = "...";
        license = lib.licenses.mit;
+       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "freckle-prelude" = callPackage
@@ -120621,6 +120625,19 @@ self: {
        hydraPlatforms = lib.platforms.none;
      }) {};
 
+  "ghc-exactprint_1_9_0_0" = callPackage
+    ({ mkDerivation }:
+     mkDerivation {
+       pname = "ghc-exactprint";
+       version = "1.9.0.0";
+       sha256 = "195y3yy7bjrx3b21nqrhxrnbxidaydb9g28i37wqx5glv8y65v51";
+       isLibrary = true;
+       isExecutable = true;
+       description = "ExactPrint for GHC";
+       license = lib.licenses.bsd3;
+       hydraPlatforms = lib.platforms.none;
+     }) {};
+
   "ghc-exactprint_1_10_0_0" = callPackage
     ({ mkDerivation }:
      mkDerivation {
@@ -165844,6 +165861,7 @@ self: {
        libraryHaskellDepends = [ base htmx lucid2 text ];
        description = "Use htmx with lucid";
        license = lib.licenses.mit;
+       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "htmx-servant" = callPackage
@@ -165857,6 +165875,7 @@ self: {
        ];
        description = "Use htmx with servant";
        license = lib.licenses.mit;
+       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "htn" = callPackage
@@ -195397,6 +195416,7 @@ self: {
        libraryHaskellDepends = [ base smash ];
        description = "Helpers for working with NonEmpty lists";
        license = lib.licenses.bsd3;
+       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "listenbrainz-client" = callPackage
@@ -226391,7 +226411,6 @@ self: {
        ];
        description = "Haskell binding to OpenCV-3.x extra modules";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "opencv-raw" = callPackage
@@ -317054,6 +317073,7 @@ self: {
        testHaskellDepends = [ base ];
        description = "GUI framework based on typed-fsm";
        license = lib.licenses.mit;
+       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "typed-process" = callPackage
@@ -332120,6 +332140,7 @@ self: {
        executableHaskellDepends = [ base ];
        testHaskellDepends = [ base tasty tasty-hunit ];
        license = lib.licenses.gpl3Only;
+       hydraPlatforms = lib.platforms.none;
        mainProgram = "wikimusic-api-exe";
      }) {};
 
@@ -332139,6 +332160,7 @@ self: {
          time uuid vector wikimusic-model-hs
        ];
        license = lib.licenses.gpl3Only;
+       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "wikimusic-model-hs" = callPackage
@@ -332186,6 +332208,7 @@ self: {
        ];
        executableHaskellDepends = [ base relude ];
        license = lib.licenses.gpl3Only;
+       hydraPlatforms = lib.platforms.none;
        mainProgram = "wikimusic-ssr-exe";
      }) {};
 
