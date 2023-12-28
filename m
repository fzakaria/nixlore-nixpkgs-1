From: "t4ccer" <t4ccer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] measureme: 11.0.0 -> 11.0.1
Date: Thu, 28 Dec 2023 10:10:45 +0000
Message-ID: <277296.patch.2188655d64b4@nixpkgs.nixlore.dev>
In-Reply-To: <277296@nixpkgs.nixlore.dev>
References: <277296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277296/commits/2188655d64b4524e8ce1e1a9de09c0cc3ee2f161
X-GitHub-Login: t4ccer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/rust/measureme/Cargo.lock           | 140 ++++++++----------
 .../tools/rust/measureme/default.nix          |   4 +-
 2 files changed, 64 insertions(+), 80 deletions(-)

diff --git a/pkgs/development/tools/rust/measureme/Cargo.lock b/pkgs/development/tools/rust/measureme/Cargo.lock
index 9b184a274b3f..20f1f96a10b2 100644
--- a/pkgs/development/tools/rust/measureme/Cargo.lock
+++ b/pkgs/development/tools/rust/measureme/Cargo.lock
@@ -10,11 +10,15 @@ checksum = "f26201604c87b1e01bd3d98f8d5d9a8fcbb815e8cedb41ffccbeb4bf593a35fe"
 
 [[package]]
 name = "ahash"
-version = "0.3.8"
+version = "0.8.7"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "e8fd72866655d1904d6b0997d0b07ba561047d070fbe29de039031c641b61217"
+checksum = "77c3a9648d43b9cd48db467b3f87fdd6e146bcc88ab0180006cef2179fe11d01"
 dependencies = [
- "const-random",
+ "cfg-if",
+ "getrandom",
+ "once_cell",
+ "version_check",
+ "zerocopy",
 ]
 
 [[package]]
@@ -41,14 +45,14 @@ dependencies = [
 
 [[package]]
 name = "analyzeme"
-version = "11.0.0"
+version = "11.0.1"
 dependencies = [
  "analyzeme 9.2.0",
  "decodeme 10.1.2",
- "decodeme 11.0.0",
+ "decodeme 11.0.1",
  "flate2",
  "measureme 10.1.2",
- "measureme 11.0.0",
+ "measureme 11.0.1",
  "memchr",
  "rustc-hash",
  "serde",
@@ -146,26 +150,6 @@ dependencies = [
  "os_str_bytes",
 ]
 
-[[package]]
-name = "const-random"
-version = "0.1.17"
-source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "5aaf16c9c2c612020bcfd042e170f6e32de9b9d75adb5277cdbbd2e2c8c8299a"
-dependencies = [
- "const-random-macro",
-]
-
-[[package]]
-name = "const-random-macro"
-version = "0.1.16"
-source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "f9d839f2a20b0aee515dc581a6172f2321f96cab76c1a38a4c584a194955390e"
-dependencies = [
- "getrandom",
- "once_cell",
- "tiny-keccak",
-]
-
 [[package]]
 name = "crc32fast"
 version = "1.3.2"
@@ -177,22 +161,16 @@ dependencies = [
 
 [[package]]
 name = "crox"
-version = "11.0.0"
+version = "11.0.1"
 dependencies = [
- "analyzeme 11.0.0",
+ "analyzeme 11.0.1",
  "clap",
- "measureme 11.0.0",
+ "measureme 11.0.1",
  "rustc-hash",
  "serde",
  "serde_json",
 ]
 
-[[package]]
-name = "crunchy"
-version = "0.2.2"
-source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "7a81dae078cea95a014a339291cec439d2f232ebe854a9d672b796c6afafa9b7"
-
 [[package]]
 name = "csv"
 version = "1.3.0"
@@ -200,7 +178,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
 checksum = "ac574ff4d437a7b5ad237ef331c17ccca63c46479e5b5453eb8e10bb99a759fe"
 dependencies = [
  "csv-core",
- "itoa 1.0.10",
+ "itoa",
  "ryu",
  "serde",
 ]
@@ -228,9 +206,9 @@ dependencies = [
 
 [[package]]
 name = "decodeme"
-version = "11.0.0"
+version = "11.0.1"
 dependencies = [
- "measureme 11.0.0",
+ "measureme 11.0.1",
  "memchr",
  "rustc-hash",
  "serde",
@@ -276,12 +254,12 @@ dependencies = [
 
 [[package]]
 name = "flamegraph"
-version = "11.0.0"
+version = "11.0.1"
 dependencies = [
- "analyzeme 11.0.0",
+ "analyzeme 11.0.1",
  "clap",
  "inferno",
- "measureme 11.0.0",
+ "measureme 11.0.1",
 ]
 
 [[package]]
@@ -350,15 +328,16 @@ dependencies = [
 
 [[package]]
 name = "inferno"
-version = "0.9.9"
+version = "0.11.19"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "2b2a71c56e4c218f2a1d36bc5177cbfdedf89697ac68610ac3c8452cde152231"
+checksum = "321f0f839cd44a4686e9504b0a62b4d69a50b62072144c71c68f5873c167b8d9"
 dependencies = [
  "ahash",
- "itoa 0.4.8",
- "lazy_static",
+ "is-terminal",
+ "itoa",
  "log",
  "num-format",
+ "once_cell",
  "quick-xml",
  "rgb",
  "str_stack",
@@ -384,12 +363,6 @@ dependencies = [
  "windows-sys 0.48.0",
 ]
 
-[[package]]
-name = "itoa"
-version = "0.4.8"
-source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "b71991ff56294aa922b450139ee08b3bfc70982c6b2c7562771375cf73542dd4"
-
 [[package]]
 name = "itoa"
 version = "1.0.10"
@@ -469,7 +442,7 @@ dependencies = [
 
 [[package]]
 name = "measureme"
-version = "11.0.0"
+version = "11.0.1"
 dependencies = [
  "log",
  "memmap2",
@@ -505,20 +478,20 @@ dependencies = [
 
 [[package]]
 name = "mmedit"
-version = "11.0.0"
+version = "11.0.1"
 dependencies = [
  "clap",
- "decodeme 11.0.0",
- "measureme 11.0.0",
+ "decodeme 11.0.1",
+ "measureme 11.0.1",
 ]
 
 [[package]]
 name = "mmview"
-version = "11.0.0"
+version = "11.0.1"
 dependencies = [
- "analyzeme 11.0.0",
+ "analyzeme 11.0.1",
  "clap",
- "measureme 11.0.0",
+ "measureme 11.0.1",
 ]
 
 [[package]]
@@ -528,7 +501,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
 checksum = "a652d9771a63711fd3c3deb670acfbe5c30a4072e664d7a3bf5a9e1056ac72c3"
 dependencies = [
  "arrayvec",
- "itoa 1.0.10",
+ "itoa",
 ]
 
 [[package]]
@@ -658,9 +631,9 @@ dependencies = [
 
 [[package]]
 name = "quick-xml"
-version = "0.18.1"
+version = "0.26.0"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "3cc440ee4802a86e357165021e3e255a9143724da31db1e2ea540214c96a0f82"
+checksum = "7f50b1c63b38611e7d4d7f68b82d3ad0cc71a2ad2e7f61fc10f1328d917c93cd"
 dependencies = [
  "memchr",
 ]
@@ -804,7 +777,7 @@ version = "1.0.108"
 source = "registry+https://github.com/rust-lang/crates.io-index"
 checksum = "3d1c7e3eac408d115102c4c24ad393e0821bb3a5df4d506a80f85f7a742a526b"
 dependencies = [
- "itoa 1.0.10",
+ "itoa",
  "ryu",
  "serde",
 ]
@@ -817,11 +790,11 @@ checksum = "4dccd0940a2dcdf68d092b8cbab7dc0ad8fa938bf95787e1b916b0e3d0e8e970"
 
 [[package]]
 name = "stack_collapse"
-version = "11.0.0"
+version = "11.0.1"
 dependencies = [
- "analyzeme 11.0.0",
+ "analyzeme 11.0.1",
  "clap",
- "measureme 11.0.0",
+ "measureme 11.0.1",
 ]
 
 [[package]]
@@ -838,11 +811,11 @@ checksum = "73473c0e59e6d5812c5dfe2a064a6444949f089e20eec9a2e5506596494e4623"
 
 [[package]]
 name = "summarize"
-version = "11.0.0"
+version = "11.0.1"
 dependencies = [
- "analyzeme 11.0.0",
+ "analyzeme 11.0.1",
  "clap",
- "measureme 11.0.0",
+ "measureme 11.0.1",
  "prettytable-rs",
  "rustc-hash",
  "serde",
@@ -917,15 +890,6 @@ dependencies = [
  "syn 2.0.43",
 ]
 
-[[package]]
-name = "tiny-keccak"
-version = "2.0.2"
-source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "2c9d3793400a45f954c52e73d068316d76b6f4e36977e3fcebb13a2721e80237"
-dependencies = [
- "crunchy",
-]
-
 [[package]]
 name = "unicode-ident"
 version = "1.0.12"
@@ -946,7 +910,7 @@ checksum = "49874b5167b65d7193b8aba1567f5c7d93d001cafc34600cee003eda787e483f"
 
 [[package]]
 name = "version_checker"
-version = "11.0.0"
+version = "11.0.1"
 dependencies = [
  "glob",
  "regex",
@@ -1120,3 +1084,23 @@ name = "windows_x86_64_msvc"
 version = "0.52.0"
 source = "registry+https://github.com/rust-lang/crates.io-index"
 checksum = "dff9641d1cd4be8d1a070daf9e3773c5f67e78b4d9d42263020c057706765c04"
+
+[[package]]
+name = "zerocopy"
+version = "0.7.32"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "74d4d3961e53fa4c9a25a8637fc2bfaf2595b3d3ae34875568a5cf64787716be"
+dependencies = [
+ "zerocopy-derive",
+]
+
+[[package]]
+name = "zerocopy-derive"
+version = "0.7.32"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "9ce1b18ccd8e73a9321186f97e46f9f04b778851177567b1975109d26a08d2a6"
+dependencies = [
+ "proc-macro2",
+ "quote",
+ "syn 2.0.43",
+]
diff --git a/pkgs/development/tools/rust/measureme/default.nix b/pkgs/development/tools/rust/measureme/default.nix
index da1e89dd111a..0c97a189478d 100644
--- a/pkgs/development/tools/rust/measureme/default.nix
+++ b/pkgs/development/tools/rust/measureme/default.nix
@@ -2,13 +2,13 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "measureme";
-  version = "11.0.0";
+  version = "11.0.1";
 
   src = fetchFromGitHub {
     owner = "rust-lang";
     repo = "measureme";
     rev = version;
-    hash = "sha256-UNplJWx2mww6o76BGpmFbCRFnU2v2VpqYdIkrBoiMHM=";
+    hash = "sha256-p8XSe/LyHrEHEuxe1uK0Iy1YoJFw/jWtFvTDMhJMmnM=";
   };
 
   cargoLock = {
