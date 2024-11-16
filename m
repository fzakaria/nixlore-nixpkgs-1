From: "Noa Aarts" <noa@voorwaarts.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] remove old Darwin SDK pattern (#354146)
Date: Sat, 16 Nov 2024 16:17:26 +0000
Message-ID: <356504.patch.7ce39af03733@nixpkgs.nixlore.dev>
In-Reply-To: <356504@nixpkgs.nixlore.dev>
References: <356504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356504/commits/7ce39af03733eac843aad4757607c8704d0f3316
X-GitHub-Login: itepastra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qs/qsv/package.nix | 23 +++++------------------
 1 file changed, 5 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/qs/qsv/package.nix b/pkgs/by-name/qs/qsv/package.nix
index 0c3762d00305..a3a7b66f1af4 100644
--- a/pkgs/by-name/qs/qsv/package.nix
+++ b/pkgs/by-name/qs/qsv/package.nix
@@ -1,5 +1,4 @@
 {
-  darwin,
   fetchFromGitHub,
   file,
   lib,
@@ -27,23 +26,11 @@ rustPlatform.buildRustPackage {
   useFetchCargoVendor = true;
   cargoHash = "sha256-tu9HCFAxmmYVgmJyHunBtGSqKGzwbX2vi6ju4cv33wc=";
 
-  buildInputs =
-    [
-      file
-      sqlite
-      zstd
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin (
-      with darwin.apple_sdk.frameworks;
-      [
-        AppKit
-        CoreFoundation
-        CoreGraphics
-        IOKit
-        Security
-        SystemConfiguration
-      ]
-    );
+  buildInputs = [
+    file
+    sqlite
+    zstd
+  ];
 
   nativeBuildInputs = [
     pkg-config
