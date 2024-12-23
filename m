From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nym: 2024.13-magura-patched -> 2024.14-crunch-patched
Date: Mon, 23 Dec 2024 02:50:45 +0000
Message-ID: <367534.patch.7a42f23530e7@nixpkgs.nixlore.dev>
In-Reply-To: <367534@nixpkgs.nixlore.dev>
References: <367534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367534/commits/7a42f23530e7edad07d63316ffed1355efaf9c19
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c1443d2ef6581a5e718ace69f29982b2b7c1825e)
---
 pkgs/by-name/ny/nym/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ny/nym/package.nix b/pkgs/by-name/ny/nym/package.nix
index 68a866106bb3..09a3c5ec6177 100644
--- a/pkgs/by-name/ny/nym/package.nix
+++ b/pkgs/by-name/ny/nym/package.nix
@@ -6,20 +6,20 @@
   pkg-config,
   openssl,
   darwin,
-  nix-update-script,
+  gitUpdater,
   rustc,
   fetchurl,
 }:
 
 rustPlatform.buildRustPackage rec {
   pname = "nym";
-  version = "2024.13-magura-patched";
+  version = "2024.14-crunch-patched";
 
   src = fetchFromGitHub {
     owner = "nymtech";
     repo = "nym";
     tag = "nym-binaries-v${version}";
-    hash = "sha256-N9nnDtTIvKJX1wpiAEJ2X7Dv5Qc5V6CiTR/TjJAnv3s=";
+    hash = "sha256-ze0N+Hg+jVFKaoreCrZUUA3cHGtUZFtxCh5RwTqOdsc=";
   };
 
   swagger-ui = fetchurl {
@@ -27,7 +27,7 @@ rustPlatform.buildRustPackage rec {
     hash = "sha256-SBJE0IEgl7Efuu73n3HZQrFxYX+cn5UU5jrL4T5xzNw=";
   };
 
-  cargoHash = "sha256-tkP65GG1E5356lePLVrZdPqx/b9k1lgJ1LoxCgQf08k=";
+  cargoHash = "sha256-51QdzV4eYnA+pC1b7TagSF1g+n67IvZw3euJyI3ZRtM=";
   useFetchCargoVendor = true;
 
   env = {
@@ -45,7 +45,9 @@ rustPlatform.buildRustPackage rec {
 
   checkType = "debug";
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "nym-binaries-v";
+  };
 
   env = {
     VERGEN_BUILD_TIMESTAMP = "0";
