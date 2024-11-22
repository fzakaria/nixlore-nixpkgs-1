From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] garage: use new darwin sdk pattern
Date: Fri, 22 Nov 2024 22:27:38 +0000
Message-ID: <358263.patch.4d74c042ba2a@nixpkgs.nixlore.dev>
In-Reply-To: <358263@nixpkgs.nixlore.dev>
References: <358263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358263/commits/4d74c042ba2a807ffa3374704619e3ad121032f4
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
index 02fe78d397cc..f84daf2d6f8b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3483,9 +3483,7 @@ with pkgs;
 
   gaphor = python3Packages.callPackage ../tools/misc/gaphor { };
 
-  inherit (callPackages ../tools/filesystems/garage {
-    inherit (darwin.apple_sdk.frameworks) Security;
-  })
+  inherit (callPackages ../tools/filesystems/garage { })
     garage
       garage_0_8 garage_0_9
       garage_0_8_7 garage_0_9_4
