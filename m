From: =?utf-8?q?Andr=C3=A9_Silva?= <andrerfosilva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] polkadot: stable2409-1 -> stable2409-2
Date: Thu, 14 Nov 2024 14:43:27 +0000
Message-ID: <355920.patch.656293fcd574@nixpkgs.nixlore.dev>
In-Reply-To: <355920@nixpkgs.nixlore.dev>
References: <355920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355920/commits/656293fcd57441f7386907d7b1142271e7870b5d
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../blockchains/polkadot/Cargo.lock           | 21 ++++++++++---------
 .../blockchains/polkadot/default.nix          |  4 ++--
 2 files changed, 13 insertions(+), 12 deletions(-)

diff --git a/pkgs/applications/blockchains/polkadot/Cargo.lock b/pkgs/applications/blockchains/polkadot/Cargo.lock
index 1c9bff41d013..32a3c4b8f98c 100644
--- a/pkgs/applications/blockchains/polkadot/Cargo.lock
+++ b/pkgs/applications/blockchains/polkadot/Cargo.lock
@@ -788,7 +788,7 @@ dependencies = [
 
 [[package]]
 name = "asset-hub-rococo-runtime"
-version = "0.22.1"
+version = "0.22.2"
 dependencies = [
  "asset-test-utils",
  "assets-common",
@@ -920,7 +920,7 @@ dependencies = [
 
 [[package]]
 name = "asset-hub-westend-runtime"
-version = "0.26.1"
+version = "0.26.2"
 dependencies = [
  "asset-test-utils",
  "assets-common",
@@ -1034,7 +1034,7 @@ dependencies = [
 
 [[package]]
 name = "assets-common"
-version = "0.18.0"
+version = "0.18.1"
 dependencies = [
  "cumulus-primitives-core",
  "frame-support",
@@ -5119,7 +5119,7 @@ dependencies = [
 
 [[package]]
 name = "emulated-integration-tests-common"
-version = "14.1.0"
+version = "14.2.0"
 dependencies = [
  "asset-test-utils",
  "bp-messages",
@@ -10846,7 +10846,7 @@ dependencies = [
 
 [[package]]
 name = "pallet-message-queue"
-version = "41.0.1"
+version = "41.0.2"
 dependencies = [
  "environmental",
  "frame-benchmarking",
@@ -11963,7 +11963,7 @@ dependencies = [
 
 [[package]]
 name = "pallet-xcm"
-version = "17.0.0"
+version = "17.0.1"
 dependencies = [
  "bounded-collections",
  "frame-benchmarking",
@@ -11983,6 +11983,7 @@ dependencies = [
  "staging-xcm",
  "staging-xcm-builder",
  "staging-xcm-executor",
+ "tracing",
  "xcm-runtime-apis",
 ]
 
@@ -13454,7 +13455,7 @@ dependencies = [
 
 [[package]]
 name = "polkadot-node-core-prospective-parachains"
-version = "17.0.0"
+version = "17.0.1"
 dependencies = [
  "assert_matches",
  "fatality",
@@ -13697,7 +13698,7 @@ dependencies = [
 
 [[package]]
 name = "polkadot-node-network-protocol"
-version = "18.0.1"
+version = "18.0.2"
 dependencies = [
  "async-channel",
  "async-trait",
@@ -18218,7 +18219,7 @@ dependencies = [
 
 [[package]]
 name = "sc-rpc-server"
-version = "17.0.0"
+version = "17.1.0"
 dependencies = [
  "dyn-clone",
  "forwarded-header-value",
@@ -23458,7 +23459,7 @@ dependencies = [
 
 [[package]]
 name = "westend-runtime"
-version = "18.0.0"
+version = "18.0.1"
 dependencies = [
  "binary-merkle-tree",
  "bitvec",
diff --git a/pkgs/applications/blockchains/polkadot/default.nix b/pkgs/applications/blockchains/polkadot/default.nix
index 89cac46971b0..9467ec957c4e 100644
--- a/pkgs/applications/blockchains/polkadot/default.nix
+++ b/pkgs/applications/blockchains/polkadot/default.nix
@@ -18,13 +18,13 @@ let
 in
 rustPlatform.buildRustPackage rec {
   pname = "polkadot";
-  version = "stable2409-1";
+  version = "stable2409-2";
 
   src = fetchFromGitHub {
     owner = "paritytech";
     repo = "polkadot-sdk";
     rev = "polkadot-${version}";
-    hash = "sha256-SbQaauElMNuCg0q6aN0ckg39huNZyiq8px9iXWFFtyc=";
+    hash = "sha256-nCxnQ243afj9Bq8LMXEvn5ZGYw2SonfeJMd0OOi/GZ0=";
 
     # the build process of polkadot requires a .git folder in order to determine
     # the git commit hash that is being built and add it to the version string.
