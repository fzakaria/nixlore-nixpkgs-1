From: "Noa Aarts" <noa@voorwaarts.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] remove old Darwin SDK pattern (#354146)
Date: Mon, 02 Dec 2024 14:57:38 +0000
Message-ID: <361116.patch.3a26cd0c58f7@nixpkgs.nixlore.dev>
In-Reply-To: <361116@nixpkgs.nixlore.dev>
References: <361116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361116/commits/3a26cd0c58f71531c864a94c38e41a6ed7309715
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7ce39af03733eac843aad4757607c8704d0f3316)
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
