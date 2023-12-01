From: "Lucas da Costa" <lcscosta@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] Update to 0.9.2 and include per-platform hashes
Date: Fri, 01 Dec 2023 17:43:39 +0000
Message-ID: <271493.patch.0c29cfcf56c0@nixpkgs.nixlore.dev>
In-Reply-To: <271493@nixpkgs.nixlore.dev>
References: <271493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271493/commits/0c29cfcf56c07d9ef935e68b6cd4206efe30b84d
X-GitHub-Login: lcscosta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/en-croissant/Cargo.lock  | 43 ++++++++++++++----------
 pkgs/by-name/en/en-croissant/package.nix | 10 +++---
 2 files changed, 32 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/en/en-croissant/Cargo.lock b/pkgs/by-name/en/en-croissant/Cargo.lock
index 9673fc8911c5..3561f06fda00 100644
--- a/pkgs/by-name/en/en-croissant/Cargo.lock
+++ b/pkgs/by-name/en/en-croissant/Cargo.lock
@@ -630,7 +630,7 @@ dependencies = [
  "bitflags 1.3.2",
  "clap_lex",
  "indexmap",
- "strsim",
+ "strsim 0.10.0",
  "termcolor",
  "textwrap",
 ]
@@ -902,7 +902,7 @@ dependencies = [
  "ident_case",
  "proc-macro2",
  "quote",
- "strsim",
+ "strsim 0.10.0",
  "syn 2.0.37",
 ]
 
@@ -1073,7 +1073,7 @@ checksum = "4ef6b89e5b37196644d8796de5268852ff179b44e96276cf4290264843743bb7"
 
 [[package]]
 name = "en-croissant"
-version = "0.8.0"
+version = "0.9.2"
 dependencies = [
  "axum",
  "bincode",
@@ -1090,7 +1090,7 @@ dependencies = [
  "oauth2",
  "once_cell",
  "pgn-reader",
- "quick-xml 0.30.0",
+ "quick-xml 0.31.0",
  "rand 0.8.5",
  "rayon",
  "reqwest",
@@ -1099,7 +1099,7 @@ dependencies = [
  "serde_json",
  "shakmaty",
  "specta",
- "strsim",
+ "strsim 0.11.0",
  "sysinfo",
  "tar",
  "tauri",
@@ -3115,9 +3115,9 @@ dependencies = [
 
 [[package]]
 name = "quick-xml"
-version = "0.30.0"
+version = "0.31.0"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "eff6510e86862b57b210fd8cbe8ed3f0d7d600b9c2863cd4549a2e033c66e956"
+checksum = "1004a344b30a54e2ee58d66a71b32d2db2feb0a31f9a2d302bf0536f15de2a33"
 dependencies = [
  "memchr",
  "serde",
@@ -3874,8 +3874,9 @@ dependencies = [
 
 [[package]]
 name = "specta"
-version = "2.0.0-rc.5"
-source = "git+https://github.com/oscartbeaumont/specta?rev=034a9c028639881878455f21c5d8667bbe53c42b#034a9c028639881878455f21c5d8667bbe53c42b"
+version = "2.0.0-rc.7"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "18938fc0c7c0e8b7c8f4702e8cb53c218d4442f5b7420dd8b3d9640ca9a46712"
 dependencies = [
  "once_cell",
  "paste",
@@ -3887,8 +3888,9 @@ dependencies = [
 
 [[package]]
 name = "specta-macros"
-version = "2.0.0-rc.5"
-source = "git+https://github.com/oscartbeaumont/specta?rev=034a9c028639881878455f21c5d8667bbe53c42b#034a9c028639881878455f21c5d8667bbe53c42b"
+version = "2.0.0-rc.7"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "05080358d47cc706229b854d51c6477208de2b022ec0e16f1572c8cdc5263c8e"
 dependencies = [
  "Inflector",
  "proc-macro2",
@@ -3961,6 +3963,12 @@ version = "0.10.0"
 source = "registry+https://github.com/rust-lang/crates.io-index"
 checksum = "73473c0e59e6d5812c5dfe2a064a6444949f089e20eec9a2e5506596494e4623"
 
+[[package]]
+name = "strsim"
+version = "0.11.0"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "5ee073c9e4cd00e28217186dbe12796d692868f432bf2e97ee73bed0c56dfa01"
+
 [[package]]
 name = "subtle"
 version = "2.5.0"
@@ -4301,9 +4309,9 @@ dependencies = [
 
 [[package]]
 name = "tauri-specta"
-version = "2.0.0-rc.2"
+version = "2.0.0-rc.4"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "9abd71b1215ede2c49195cab3fa091d5c48ab5fc42dc7392acf894131045a567"
+checksum = "9c9c8e4e35bb01f7b53df4bd7f747626e45c67f41bf40b51a648c953ec779b5c"
 dependencies = [
  "heck 0.4.1",
  "indoc",
@@ -4317,9 +4325,9 @@ dependencies = [
 
 [[package]]
 name = "tauri-specta-macros"
-version = "2.0.0-rc.2"
+version = "2.0.0-rc.4"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "b5c495b1af3441017cf63ec96e4e872d3573751af20dbf47ff0478829464b1dd"
+checksum = "2098cb9333e5ae46629ef74ce89b2fce3978bdcaf9dea6dd0fcb1aca85934ddd"
 dependencies = [
  "heck 0.4.1",
  "proc-macro2",
@@ -4830,12 +4838,13 @@ checksum = "d92ccd67fb88503048c01b59152a04effd0782d035a83a6d256ce6085f08f4a3"
 [[package]]
 name = "vampirc-uci"
 version = "0.11.1"
-source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "ced16af195de99405781df968745703aca931dc2062ef6e5ebed8b00f4c4e214"
+source = "git+https://github.com/franciscoBSalgueiro/vampirc-uci?rev=b16a8d0986253a49ba866182b8fc857a5b8f65d1#b16a8d0986253a49ba866182b8fc857a5b8f65d1"
 dependencies = [
  "chrono",
  "pest",
  "pest_derive",
+ "serde",
+ "specta",
 ]
 
 [[package]]
diff --git a/pkgs/by-name/en/en-croissant/package.nix b/pkgs/by-name/en/en-croissant/package.nix
index 97e7209da17c..61b8cb2737df 100644
--- a/pkgs/by-name/en/en-croissant/package.nix
+++ b/pkgs/by-name/en/en-croissant/package.nix
@@ -20,13 +20,13 @@
 
 stdenv.mkDerivation rec {
   pname = "en-croissant";
-  version = "0.8.0";
+  version = "0.9.2";
 
   src = fetchFromGitHub {
     owner = "franciscoBSalgueiro";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-imM7sPV2Yfmi2N/YqOhbiVRBGE/bzuIaqHI0aBHLmTU=";
+    hash = "sha256-5Qt/OvsMw5G6Q9WN+OTdWVlJQlEz/F6C6z3zO05uOlM=";
   };
 
   sourceRoot = "${src.name}/src-tauri";
@@ -70,13 +70,15 @@ stdenv.mkDerivation rec {
 
     dontFixup = true;
     outputHashMode = "recursive";
-    outputHash = "sha256-VfX5333MYqjCI2+8cTlr6313TojDFSYlytYb0Us2olA=";
+    outputHash = {
+      x86_64-linux = "sha256-Q1VyEUFeUrcyGkMDl360839QHfzSbbWthqj6akYaP+k=";
+    }.${stdenv.system} or (throw "Unsupported system: ${stdenv.system}");
   };
 
   cargoDeps = rustPlatform.importCargoLock {
     lockFile = ./Cargo.lock;
     outputHashes = {
-      "specta-2.0.0-rc.5" = "sha256-ddavOnvUg1LwPJDBIrwydJKYU2E1d5SwHNF6InMvphQ=";
+      "vampirc-uci-0.11.1" = "sha256-I6Wgshyztuh5nEfTjd4ISqef8nXj1SOxi+fwbhO+1ic=";
       "tauri-plugin-log-0.0.0" = "sha256-vNX3Sv3AcmaoejC7ulkznXmWLmjKVtL2z40cQ6fPjWM=";
     };
   };
