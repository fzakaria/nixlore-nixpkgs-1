From: "Alex Wied" <centromere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lighthouse: 5.3.0 -> 6.0.1
Date: Mon, 02 Dec 2024 19:17:58 +0000
Message-ID: <361181.patch.31f9dd3d3b06@nixpkgs.nixlore.dev>
In-Reply-To: <361181@nixpkgs.nixlore.dev>
References: <361181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361181/commits/31f9dd3d3b0670da4de31b1b9f74ed4d349d032f
X-GitHub-Login: centromere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: John Titor <50095635+JohnRTitor@users.noreply.github.com>
---
 pkgs/applications/blockchains/lighthouse/default.nix  |  7 +++----
 .../blockchains/lighthouse/fix-dep-lazy_static.patch  | 11 -----------
 2 files changed, 3 insertions(+), 15 deletions(-)
 delete mode 100644 pkgs/applications/blockchains/lighthouse/fix-dep-lazy_static.patch

diff --git a/pkgs/applications/blockchains/lighthouse/default.nix b/pkgs/applications/blockchains/lighthouse/default.nix
index 5fac7b05434c..b5fc77c9187c 100644
--- a/pkgs/applications/blockchains/lighthouse/default.nix
+++ b/pkgs/applications/blockchains/lighthouse/default.nix
@@ -19,7 +19,7 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "lighthouse";
-  version = "5.3.0";
+  version = "6.0.1";
 
   # lighthouse/common/deposit_contract/build.rs
   depositContractSpecVersion = "0.12.1";
@@ -29,15 +29,14 @@ rustPlatform.buildRustPackage rec {
     owner = "sigp";
     repo = "lighthouse";
     rev = "v${version}";
-    hash = "sha256-wIj+YabyUrgLjWCfjCAH/Xb8jUG6ss+5SwnE2M82a+4=";
+    hash = "sha256-8jHNm/MGpHGOt52rLMXLMWIVn8AXqnpAr+Wvk7DH6gc=";
   };
 
   patches = [
     ./use-system-sqlite.patch
-    ./fix-dep-lazy_static.patch
   ];
 
-  cargoHash = "sha256-v/gOTbkzcwmqV8XCzkLzAl6LyshVBWxUclZxx1mr53o=";
+  cargoHash = "sha256-Opkz3EVKw0M4LeWMsn1NlSw/Fg7cWVqnDJRRTPYYlLo=";
   useFetchCargoVendor = true;
 
   buildFeatures = [ "modern" "gnosis" ];
diff --git a/pkgs/applications/blockchains/lighthouse/fix-dep-lazy_static.patch b/pkgs/applications/blockchains/lighthouse/fix-dep-lazy_static.patch
deleted file mode 100644
index bc0b4b51a10d..000000000000
--- a/pkgs/applications/blockchains/lighthouse/fix-dep-lazy_static.patch
+++ /dev/null
@@ -1,11 +0,0 @@
-diff --git a/common/lighthouse_metrics/Cargo.toml b/common/lighthouse_metrics/Cargo.toml
-index fe966f4a9..f4153fec2 100644
---- a/common/lighthouse_metrics/Cargo.toml
-+++ b/common/lighthouse_metrics/Cargo.toml
-@@ -8,3 +8,6 @@ edition = { workspace = true }
- 
- [dependencies]
- prometheus = "0.13.0"
-+
-+[dev-dependencies]
-+lazy_static.workspace = true
