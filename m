From: "Youwen Wu" <youwenw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] manga-tui: 0.4.0 -> 0.5.0
Date: Fri, 17 Jan 2025 02:45:25 +0000
Message-ID: <374442.patch.9c090cbce0bd@nixpkgs.nixlore.dev>
In-Reply-To: <374442@nixpkgs.nixlore.dev>
References: <374442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374442/commits/9c090cbce0bd7b848e461108bdda49f0c65a1a48
X-GitHub-Login: youwen5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/manga-tui/package.nix | 18 +++++-------------
 1 file changed, 5 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/ma/manga-tui/package.nix b/pkgs/by-name/ma/manga-tui/package.nix
index 81fddfde4874..1db78d9952e3 100644
--- a/pkgs/by-name/ma/manga-tui/package.nix
+++ b/pkgs/by-name/ma/manga-tui/package.nix
@@ -3,7 +3,7 @@
   rustPlatform,
   fetchFromGitHub,
   pkg-config,
-  fetchpatch,
+  dbus,
   openssl,
   sqlite,
   stdenv,
@@ -11,7 +11,7 @@
   nix-update-script,
 }:
 let
-  version = "0.4.0";
+  version = "0.5.0";
 in
 rustPlatform.buildRustPackage {
   pname = "manga-tui";
@@ -21,19 +21,10 @@ rustPlatform.buildRustPackage {
     owner = "josueBarretogit";
     repo = "manga-tui";
     rev = "v${version}";
-    hash = "sha256-Se0f5jfYBmvemrYRKduDr1yT3fB2wfQP1fDpa/qrYlI=";
+    hash = "sha256-kmJrr1Gi1z9v2gkFmvcCAtBST+AkofVJSxyvAFnUZKQ=";
   };
 
-  patches = [
-    # apply patches to fix failing tests <https://github.com/josueBarretogit/manga-tui/pull/56>
-    (fetchpatch {
-      url = "https://github.com/josueBarretogit/manga-tui/commit/131a5208e6a3d74a9ad852baab75334e4a1ebf34.patch";
-      hash = "sha256-RIliZcaRVUOb33Cl+uBkMH4b34S1JpvnPGv+QCFQZ58=";
-    })
-    ./0001-fix-remove-flaky-test.patch
-  ];
-
-  cargoHash = "sha256-IufJPCvUEWR5p4PrFlaiQPW9wyIFj/Pd/JHki69L6Es=";
+  cargoHash = "sha256-3/dTaZ7meIPjtvxPm+nkhsqJVgi4fN6WgCGsIBTZtf8=";
 
   nativeBuildInputs = [ pkg-config ];
 
@@ -41,6 +32,7 @@ rustPlatform.buildRustPackage {
     [
       openssl
       sqlite
+      dbus
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin (
       with darwin.apple_sdk.frameworks;
