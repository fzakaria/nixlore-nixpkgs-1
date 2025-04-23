From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 47/53] haskellPackages: unbreak various packages
Date: Wed, 23 Apr 2025 11:36:11 +0000
Message-ID: <401105.patch.1eab52fe3cfb@nixpkgs.nixlore.dev>
In-Reply-To: <401105@nixpkgs.nixlore.dev>
References: <401105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401105/commits/1eab52fe3cfbc7bf8b5d44278acd5d6d99c98fda
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the result of running the unbreak.nu script.
---
 .../configuration-hackage2nix/broken.yaml     | 13 --------
 .../transitive-broken.yaml                    |  6 ----
 .../haskell-modules/hackage-packages.nix      | 32 -------------------
 3 files changed, 51 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
index b6659ba1d818..233b188fd881 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
@@ -681,7 +681,6 @@ broken-packages:
   - call-alloy # failure in job https://hydra.nixos.org/build/233249056 at 2023-09-02
   - cal-layout # failure in job https://hydra.nixos.org/build/233191194 at 2023-09-02
   - call-haskell-from-anything # failure in job https://hydra.nixos.org/build/233222493 at 2023-09-02
-  - calligraphy # only supports ghc < 9.6
   - call-plantuml # failure in job https://hydra.nixos.org/build/233241670 at 2023-09-02
   - candid # failure in job https://hydra.nixos.org/build/295092213 at 2025-04-22
   - canon # failure in job https://hydra.nixos.org/build/233235027 at 2023-09-02
@@ -737,7 +736,6 @@ broken-packages:
   - CC-delcont-ref-tf # failure in job https://hydra.nixos.org/build/233257768 at 2023-09-02
   - cci # failure in job https://hydra.nixos.org/build/233244756 at 2023-09-02
   - ccnx # failure in job https://hydra.nixos.org/build/233237732 at 2023-09-02
-  - cdar-mBound # failure in job https://hydra.nixos.org/build/295092219 at 2025-04-22
   - cdp # failure in job https://hydra.nixos.org/build/233251735 at 2023-09-02
   - c-dsl # failure in job https://hydra.nixos.org/build/233236075 at 2023-09-02
   - cedict # failure in job https://hydra.nixos.org/build/233206454 at 2023-09-02
@@ -1074,7 +1072,6 @@ broken-packages:
   - cr # failure in job https://hydra.nixos.org/build/233235318 at 2023-09-02
   - critbit # failure in job https://hydra.nixos.org/build/233237880 at 2023-09-02
   - criterion-cmp # failure in job https://hydra.nixos.org/build/233192619 at 2023-09-02
-  - criterion-compare # failure in job https://hydra.nixos.org/build/233257858 at 2023-09-02
   - criterion-plus # failure in job https://hydra.nixos.org/build/233194095 at 2023-09-02
   - criterion-to-html # failure in job https://hydra.nixos.org/build/233209983 at 2023-09-02
   - criu-rpc-types # failure in job https://hydra.nixos.org/build/252715844 at 2024-03-16
@@ -1192,7 +1189,6 @@ broken-packages:
   - data-pprint # failure in job https://hydra.nixos.org/build/233221300 at 2023-09-02
   - data-quotientref # failure in job https://hydra.nixos.org/build/233258168 at 2023-09-02
   - data-reify-cse # failure in job https://hydra.nixos.org/build/233240126 at 2023-09-02
-  - data-reify-gadt # failure in job https://hydra.nixos.org/build/295092744 at 2025-04-22
   - data-repr # failure in job https://hydra.nixos.org/build/233255402 at 2023-09-02
   - data-rev # failure in job https://hydra.nixos.org/build/233239036 at 2023-09-02
   - datarobot # failure in job https://hydra.nixos.org/build/233206913 at 2023-09-02
@@ -1580,7 +1576,6 @@ broken-packages:
   - enum-text # failure in job https://hydra.nixos.org/build/233194373 at 2023-09-02
   - enum-utf8 # failure in job https://hydra.nixos.org/build/233234628 at 2023-09-02
   - envelope # failure in job https://hydra.nixos.org/build/233199309 at 2023-09-02
-  - env-extra # failure in job https://hydra.nixos.org/build/295093099 at 2025-04-22
   - env-parser # failure in job https://hydra.nixos.org/build/233237933 at 2023-09-02
   - envstatus # failure in job https://hydra.nixos.org/build/233257940 at 2023-09-02
   - envy-extensible # failure in job https://hydra.nixos.org/build/233229313 at 2023-09-02
@@ -1902,7 +1897,6 @@ broken-packages:
   - freetype-simple # failure in job https://hydra.nixos.org/build/233249707 at 2023-09-02
   - free-v-bucks-generator-no-survey # failure in job https://hydra.nixos.org/build/233208419 at 2023-09-02
   - free-v-bucks-generator-ps4-no-survey # failure in job https://hydra.nixos.org/build/233190747 at 2023-09-02
-  - free-vector-spaces # failure in job https://hydra.nixos.org/build/295093364 at 2025-04-22
   - fregel # failure in job https://hydra.nixos.org/build/252734327 at 2024-03-16
   - freq # failure in job https://hydra.nixos.org/build/233247154 at 2023-09-02
   - fresh # failure in job https://hydra.nixos.org/build/233196569 at 2023-09-02
@@ -3192,7 +3186,6 @@ broken-packages:
   - injections # failure in job https://hydra.nixos.org/build/233207796 at 2023-09-02
   - inline-c-cuda # failure in job https://hydra.nixos.org/build/237234701 at 2023-10-21
   - inline-c-objc # failure in job https://hydra.nixos.org/build/233223704 at 2023-09-02
-  - inline-python # failure in job https://hydra.nixos.org/build/295094702 at 2025-04-22
   - inline-r # failure in job https://hydra.nixos.org/build/233210520 at 2023-09-02
   - in-other-words # failure in job https://hydra.nixos.org/build/252711798 at 2024-03-16
   - in-other-words-plugin # failure in job https://hydra.nixos.org/build/233202396 at 2023-09-02
@@ -3715,7 +3708,6 @@ broken-packages:
   - L-seed # failure in job https://hydra.nixos.org/build/233222324 at 2023-09-02
   - lsfrom # failure in job https://hydra.nixos.org/build/233211705 at 2023-09-02
   - lsh # failure in job https://hydra.nixos.org/build/233256686 at 2023-09-02
-  - ltext # failure in job https://hydra.nixos.org/build/255686825 at 2024-04-16
   - lti13 # failure in job https://hydra.nixos.org/build/252715722 at 2024-03-16
   - ltiv1p1 # failure in job https://hydra.nixos.org/build/233200883 at 2023-09-02
   - ltk # failure in job https://hydra.nixos.org/build/233244152 at 2023-09-02
@@ -3841,7 +3833,6 @@ broken-packages:
   - memcached # failure in job https://hydra.nixos.org/build/233190993 at 2023-09-02
   - memcache-haskell # failure in job https://hydra.nixos.org/build/233211839 at 2023-09-02
   - memfd # failure in job https://hydra.nixos.org/build/295095297 at 2025-04-22
-  - meminfo # failure in job https://hydra.nixos.org/build/233201130 at 2023-09-02
   - memis # failure in job https://hydra.nixos.org/build/233207107 at 2023-09-02
   - memoization-utils # failure in job https://hydra.nixos.org/build/233220093 at 2023-09-02
   - memoize # failure in job https://hydra.nixos.org/build/295095333 at 2025-04-22
@@ -4292,7 +4283,6 @@ broken-packages:
   - om-http # failure in job https://hydra.nixos.org/build/233245328 at 2023-09-02
   - om-http-logging # failure in job https://hydra.nixos.org/build/233218069 at 2023-09-02
   - omnifmt # failure in job https://hydra.nixos.org/build/233219763 at 2023-09-02
-  - om-socket # failure in job https://hydra.nixos.org/build/233235423 at 2023-09-02
   - on-a-horse # failure in job https://hydra.nixos.org/build/233199193 at 2023-09-02
   - ONC-RPC # failure in job https://hydra.nixos.org/build/233225207 at 2023-09-02
   - on-demand-ssh-tunnel # failure in job https://hydra.nixos.org/build/233197181 at 2023-09-02
@@ -4310,7 +4300,6 @@ broken-packages:
   - OpenAFP # failure in job https://hydra.nixos.org/build/233249295 at 2023-09-02
   - openai # failure in job https://hydra.nixos.org/build/295095863 at 2025-04-22
   - openai-servant-gen # failure in job https://hydra.nixos.org/build/295095800 at 2025-04-22
-  - openapi3-code-generator # failure in job https://hydra.nixos.org/build/233255628 at 2023-09-02
   - openapi-petstore # failure in job https://hydra.nixos.org/build/233221722 at 2023-09-02
   - openapi-typed # failure in job https://hydra.nixos.org/build/233226830 at 2023-09-02
   - opencc # failure in job https://hydra.nixos.org/build/233211902 at 2023-09-02
@@ -5597,7 +5586,6 @@ broken-packages:
   - skemmtun # failure in job https://hydra.nixos.org/build/233223893 at 2023-09-02
   - sketch-frp-copilot # copilot >=4.3 && <4.4,
   - skew-list # failure in job https://hydra.nixos.org/build/295097034 at 2025-04-22
-  - skews # failure in job https://hydra.nixos.org/build/295097063 at 2025-04-22
   - skopedate # failure in job https://hydra.nixos.org/build/233220634 at 2023-09-02
   - skulk # failure in job https://hydra.nixos.org/build/233258672 at 2023-09-02
   - skylighting-extensions # failure in job https://hydra.nixos.org/build/233221387 at 2023-09-02
@@ -5824,7 +5812,6 @@ broken-packages:
   - stm-firehose # failure in job https://hydra.nixos.org/build/233220943 at 2023-09-02
   - stm-lifted # failure in job https://hydra.nixos.org/build/252726872 at 2024-03-16
   - stm-promise # failure in job https://hydra.nixos.org/build/233204293 at 2023-09-02
-  - stm-queue # failure in job https://hydra.nixos.org/build/295097230 at 2025-04-22
   - stm-stats # failure in job https://hydra.nixos.org/build/233214914 at 2023-09-02
   - stochastic # failure in job https://hydra.nixos.org/build/233242019 at 2023-09-02
   - Stomp # failure in job https://hydra.nixos.org/build/233252583 at 2023-09-02
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
index 6a7855a99e35..15ea1c571ebb 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
@@ -427,10 +427,6 @@ dont-distribute-packages:
  - adhoc-network
  - adict
  - adp-multi-monadiccp
- - aern2-fun
- - aern2-mfun
- - aern2-mp
- - aern2-real
  - aeson-native
  - aeson_1_5_6_0
  - affine
@@ -1024,7 +1020,6 @@ dont-distribute-packages:
  - ddc-tools
  - ddc-war
  - ddci-core
- - dde
  - debug
  - decimal-arithmetic
  - dedukti
@@ -2589,7 +2584,6 @@ dont-distribute-packages:
  - ois-input-manager
  - olwrapper
  - om-kubernetes
- - om-legion
  - one-time-password
  - online-csv
  - oops-examples
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 974f41a99a72..f6faa7e7d6c1 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -53312,7 +53312,6 @@ self: {
       ];
       description = "Generic operations for real functions";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -53350,7 +53349,6 @@ self: {
       ];
       description = "Multi-variate real function optimisation and proving";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
       mainProgram = "aern2-mfun-benchmark-optimisation";
     }
   ) { };
@@ -53402,7 +53400,6 @@ self: {
       ];
       description = "Multi-precision ball (interval) arithmetic";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -53441,7 +53438,6 @@ self: {
       ];
       description = "Real numbers as convergent sequences of intervals";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -127923,9 +127919,7 @@ self: {
       ];
       description = "HIE-based Haskell call graph and source code visualizer";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
       mainProgram = "calligraphy";
-      broken = true;
     }
   ) { };
 
@@ -132976,8 +132970,6 @@ self: {
       ];
       description = "Exact real arithmetic using Centred Dyadic Approximations";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { };
 
@@ -166650,9 +166642,7 @@ self: {
       ];
       description = "A simple tool for visualising differences in Criterion benchmark results";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
       mainProgram = "criterion-compare";
-      broken = true;
     }
   ) { };
 
@@ -178421,9 +178411,7 @@ self: {
       ];
       description = "Data.Reify for GADTs";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
       mainProgram = "example-ast";
-      broken = true;
     }
   ) { };
 
@@ -182198,7 +182186,6 @@ self: {
       ];
       description = "Delay differential equations";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -214909,8 +214896,6 @@ self: {
       ];
       description = "Safe helpers for accessing and modifying environment variables";
       license = lib.licenses.mit;
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { };
 
@@ -242898,8 +242883,6 @@ self: {
       ];
       description = "Instantiate the classes from the vector-space package with types from linear";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { };
 
@@ -377862,8 +377845,6 @@ self: {
       doHaddock = false;
       description = "Python interpreter embedded into haskell";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { inherit (pkgs) python3; };
 
@@ -429208,9 +429189,7 @@ self: {
       ];
       description = "Parameterized file evaluator";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
       mainProgram = "ltext";
-      broken = true;
     }
   ) { };
 
@@ -441610,8 +441589,6 @@ self: {
       ];
       description = "Library for reading `/proc/meminfo`";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { };
 
@@ -486315,7 +486292,6 @@ self: {
       ];
       description = "Legion Framework";
       license = lib.licenses.mit;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -486459,8 +486435,6 @@ self: {
       ];
       description = "Socket utilities";
       license = lib.licenses.mit;
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { };
 
@@ -488721,9 +488695,7 @@ self: {
       ];
       description = "OpenAPI3 Haskell Client Code Generator";
       license = lib.licenses.mit;
-      hydraPlatforms = lib.platforms.none;
       mainProgram = "openapi3-code-generator-exe";
-      broken = true;
     }
   ) { };
 
@@ -611068,8 +611040,6 @@ self: {
       ];
       description = "A very quick-and-dirty WebSocket server";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { };
 
@@ -632651,8 +632621,6 @@ self: {
       ];
       description = "An implementation of a real-time concurrent queue";
       license = lib.licenses.mit;
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { };
 
