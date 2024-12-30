From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/47] haskellPackages.alfred-margaret: remove stale broken flag
Date: Mon, 30 Dec 2024 12:11:03 +0000
Message-ID: <369373.patch.8609c05e1526@nixpkgs.nixlore.dev>
In-Reply-To: <369373@nixpkgs.nixlore.dev>
References: <369373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369373/commits/8609c05e152696318c6744a3bafa841829dd00f1
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../configuration-hackage2nix/broken.yaml     |  1 -
 .../transitive-broken.yaml                    | 38 ++++++++++---------
 .../haskell-modules/hackage-packages.nix      | 19 +++++-----
 3 files changed, 30 insertions(+), 28 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
index 7956b48f34cf..51dfe15841b4 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
@@ -129,7 +129,6 @@ broken-packages:
   - alex-prelude # failure in job https://hydra.nixos.org/build/233238387 at 2023-09-02
   - al # failure in job https://hydra.nixos.org/build/252733710 at 2024-03-16
   - alfred # failure in job https://hydra.nixos.org/build/233227316 at 2023-09-02
-  - alfred-margaret # failure in job https://hydra.nixos.org/build/233223038 at 2023-09-02
   - alga # failure in job https://hydra.nixos.org/build/233252723 at 2023-09-02
   - algebra-dag # failure in job https://hydra.nixos.org/build/233191945 at 2023-09-02
   - algebraic-classes # failure in job https://hydra.nixos.org/build/233246872 at 2023-09-02
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
index a27856dac336..00110e0d0086 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
@@ -607,7 +607,7 @@ dont-distribute-packages:
  - bamstats
  - barley
  - base32-bytestring
- - base_4_20_0_1
+ - base_4_21_0_0
  - baserock-schema
  - basic
  - batchd
@@ -798,7 +798,7 @@ dont-distribute-packages:
  - chart-cli
  - chart-svg
  - chart-svg-various
- - chart-svg_0_7_0_0
+ - chart-svg_0_8_0_0
  - chart-unit
  - chassis
  - chatty
@@ -961,14 +961,14 @@ dont-distribute-packages:
  - copilot-cbmc
  - copilot-frp-sketch
  - copilot-language
- - copilot-language_4_0
+ - copilot-language_4_1
  - copilot-libraries
- - copilot-libraries_4_0
+ - copilot-libraries_4_1
  - copilot-sbv
  - copilot-theorem
- - copilot-theorem_4_0
+ - copilot-theorem_4_1
  - copilot-verifier
- - copilot_4_0
+ - copilot_4_1
  - corenlp-parser
  - coroutine-enumerator
  - coroutine-iteratee
@@ -985,7 +985,7 @@ dont-distribute-packages:
  - cqrs-test
  - cqrs-testkit
  - crackNum
- - crackNum_3_14
+ - crackNum_3_15
  - craft
  - craftwerk-cairo
  - craftwerk-gtk
@@ -1733,8 +1733,6 @@ dont-distribute-packages:
  - gore-and-ash-sync
  - gps
  - gps2htmlReport
- - gpu-vulkan
- - gpu-vulkan-middle
  - grab-form
  - graflog
  - grammar-combinators
@@ -1942,7 +1940,6 @@ dont-distribute-packages:
  - haskore-realtime
  - haskore-supercollider
  - haskore-synthesizer
- - hasktorch
  - hasktorch-ffi-thc
  - hasktorch-indef
  - hasktorch-signatures
@@ -2114,6 +2111,7 @@ dont-distribute-packages:
  - hoppy-docs
  - hoppy-runtime
  - hoppy-std
+ - hotel-california
  - hotswap
  - hp2any-graph
  - hp2any-manager
@@ -2144,6 +2142,10 @@ dont-distribute-packages:
  - hs-functors
  - hs-gen-iface
  - hs-ix
+ - hs-opentelemetry-awsxray
+ - hs-opentelemetry-instrumentation-tasty
+ - hs-opentelemetry-sdk
+ - hs-opentelemetry-utils-exceptions
  - hs-pkpass
  - hs-profunctors
  - hs-sdl-term-emulator
@@ -2689,6 +2691,7 @@ dont-distribute-packages:
  - mediabus-fdk-aac
  - mediabus-rtp
  - mediawiki2latex
+ - mello
  - mellon-gpio
  - mellon-web
  - memcache-conduit
@@ -2955,6 +2958,7 @@ dont-distribute-packages:
  - openpgp-crypto-api
  - openssh-github-keys
  - opentelemetry-lightstep
+ - opentelemetry-plugin
  - opentok
  - opentracing-http-client
  - opentracing-jaeger
@@ -3026,7 +3030,7 @@ dont-distribute-packages:
  - perdure
  - perf
  - perf-analysis
- - perf_0_13_0_0
+ - perf_0_14_0_1
  - perfecthash
  - periodic-client
  - periodic-client-exe
@@ -3161,6 +3165,7 @@ dont-distribute-packages:
  - potoki-hasql
  - potoki-zlib
  - powerqueue-sqs
+ - ppad-base58
  - ppad-hmac-drbg
  - ppad-secp256k1
  - pqueue-mtl
@@ -3277,6 +3282,7 @@ dont-distribute-packages:
  - random-extras
  - random-hypergeometric
  - range-space
+ - ranged-list_0_1_2_3
  - rasa
  - rasa-example-config
  - rasa-ext-bufs
@@ -3367,11 +3373,7 @@ dont-distribute-packages:
  - remote-json-client
  - remote-json-server
  - remotion
- - repa-array
- - repa-convert
- - repa-flow
  - repa-plugin
- - repa-stream
  - repa-v4l2
  - replicant
  - repo-based-blog
@@ -3733,6 +3735,7 @@ dont-distribute-packages:
  - sr-extra
  - srt-dhall
  - srt-formatting
+ - srtree_2_0_0_2
  - sscgi
  - sshd-lint
  - sssp
@@ -3814,7 +3817,7 @@ dont-distribute-packages:
  - sydtest-webdriver-screenshot_0_1_0_0
  - sydtest-webdriver-yesod
  - sydtest-yesod
- - sydtest_0_18_0_1
+ - sydtest_0_19_0_0
  - sylvia
  - symantic-atom
  - symantic-http-demo
@@ -3847,7 +3850,6 @@ dont-distribute-packages:
  - tak-ai
  - takahashi
  - tal
- - talash
  - tamarin-prover
  - tamarin-prover-term
  - tamarin-prover-theory
@@ -3996,6 +3998,7 @@ dont-distribute-packages:
  - type-sets
  - type-structure
  - type-sub-th
+ - typecheck-plugin-nat-simple_0_1_0_11
  - typed-admin
  - typed-encoding-encoding
  - typed-gui
@@ -4027,6 +4030,7 @@ dont-distribute-packages:
  - unicoder
  - uniform-io
  - uniform-watch
+ - unimap
  - uniqueness-periods
  - uniqueness-periods-vector-examples
  - uniqueness-periods-vector-filters
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 9c76cc999262..d768c1e5ea75 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -28531,9 +28531,7 @@ self: {
        benchmarkHaskellDepends = [ base criterion deepseq text vector ];
        description = "Fast Aho-Corasick string searching";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
        mainProgram = "dump-automaton";
-       broken = true;
      }) {};
 
   "alg" = callPackage
@@ -132725,7 +132723,6 @@ self: {
        ];
        description = "Vulkan library";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "gpu-vulkan-core" = callPackage
@@ -132771,7 +132768,6 @@ self: {
        ];
        description = "Medium wrapper for Vulkan API";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "gpx-conduit" = callPackage
@@ -145962,7 +145958,6 @@ self: {
        ];
        description = "Haskell bindings to libtorch, supporting both typed and untyped tensors";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "hasktorch-codegen" = callPackage
@@ -160162,6 +160157,7 @@ self: {
          posix-escape text time typed-process unliftio unordered-containers
        ];
        license = lib.licenses.bsd3;
+       hydraPlatforms = lib.platforms.none;
        mainProgram = "hotel";
      }) {};
 
@@ -162333,6 +162329,7 @@ self: {
        ];
        description = "[synopsis]";
        license = lib.licenses.mit;
+       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "hs-opentelemetry-exporter-handle" = callPackage
@@ -162505,6 +162502,7 @@ self: {
          tasty tasty-hunit text
        ];
        license = lib.licenses.bsd3;
+       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "hs-opentelemetry-instrumentation-wai" = callPackage
@@ -162633,6 +162631,7 @@ self: {
        ];
        description = "OpenTelemetry SDK for use in applications";
        license = lib.licenses.bsd3;
+       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "hs-opentelemetry-utils-exceptions" = callPackage
@@ -162648,6 +162647,7 @@ self: {
        ];
        testHaskellDepends = [ base ];
        license = lib.licenses.bsd3;
+       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "hs-opentelemetry-vendor-honeycomb" = callPackage
@@ -207235,6 +207235,7 @@ self: {
        ];
        description = "No-fuss syntax with s-expressions";
        license = lib.licenses.bsd3;
+       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "mellon-core" = callPackage
@@ -230367,6 +230368,7 @@ self: {
        ];
        description = "GHC plugin for open telemetry";
        license = lib.licenses.bsd3;
+       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "opentelemetry-wai" = callPackage
@@ -249328,6 +249330,7 @@ self: {
        benchmarkHaskellDepends = [ base bytestring criterion ];
        description = "base58 and base58check encoding/decoding";
        license = lib.licenses.mit;
+       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "ppad-bech32" = callPackage
@@ -265833,7 +265836,6 @@ self: {
        ];
        description = "Bulk array representations and operators";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "repa-bytestring" = callPackage
@@ -265863,7 +265865,6 @@ self: {
        ];
        description = "Packing and unpacking flat tables";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "repa-devil" = callPackage
@@ -265947,7 +265948,6 @@ self: {
        ];
        description = "Data-parallel data flows";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "repa-io" = callPackage
@@ -266050,7 +266050,6 @@ self: {
        libraryHaskellDepends = [ base mtl primitive repa-scalar vector ];
        description = "Stream functions not present in the vector library";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "repa-v4l2" = callPackage
@@ -305927,7 +305926,6 @@ self: {
        executableHaskellDepends = [ base ];
        description = "Line oriented fast enough text search";
        license = lib.licenses.gpl3Only;
-       hydraPlatforms = lib.platforms.none;
        mainProgram = "talash";
      }) {};
 
@@ -325104,6 +325102,7 @@ self: {
        testHaskellDepends = [ base int-like mtl optics prop-unit ];
        description = "A union-find/map data structure";
        license = lib.licenses.bsd3;
+       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "union" = callPackage
