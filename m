From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] garage: use new darwin sdk pattern
Date: Wed, 04 Dec 2024 15:02:36 +0000
Message-ID: <361784.patch.522fe1a08fc3@nixpkgs.nixlore.dev>
In-Reply-To: <361784@nixpkgs.nixlore.dev>
References: <361784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361784/commits/522fe1a08fc39b64fa9aca416d7df1fc6d567b33
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4d74c042ba2a807ffa3374704619e3ad121032f4)
---
 pkgs/tools/filesystems/garage/default.nix | 3 +--
 pkgs/top-level/all-packages.nix           | 4 +---
 2 files changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/filesystems/garage/default.nix b/pkgs/tools/filesystems/garage/default.nix
index 34f9da67ae64..3f8f2389a81d 100644
--- a/pkgs/tools/filesystems/garage/default.nix
+++ b/pkgs/tools/filesystems/garage/default.nix
@@ -6,7 +6,6 @@
 , pkg-config
 , protobuf
 , cacert
-, Security
 , garage
 , nixosTests
 }:
@@ -35,7 +34,7 @@ let
 
     buildInputs = [
       openssl
-    ] ++ lib.optional stdenv.hostPlatform.isDarwin Security;
+    ];
 
     checkInputs = [
       cacert
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d39c0163c3c5..d07d103c6303 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3522,9 +3522,7 @@ with pkgs;
 
   gaphor = python3Packages.callPackage ../tools/misc/gaphor { };
 
-  inherit (callPackages ../tools/filesystems/garage {
-    inherit (darwin.apple_sdk.frameworks) Security;
-  })
+  inherit (callPackages ../tools/filesystems/garage { })
     garage
       garage_0_8 garage_0_9
       garage_0_8_7 garage_0_9_4
