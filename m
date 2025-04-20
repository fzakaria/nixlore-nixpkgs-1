From: "azahi" <azat@bahawi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] qzdl: refactor
Date: Sun, 20 Apr 2025 22:15:12 +0000
Message-ID: <400405.patch.95c618640bb9@nixpkgs.nixlore.dev>
In-Reply-To: <400405@nixpkgs.nixlore.dev>
References: <400405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400405/commits/95c618640bb9a182d798a28d9ef9a1862a7277e0
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qz/qzdl/package.nix | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/qz/qzdl/package.nix b/pkgs/by-name/qz/qzdl/package.nix
index 3b708036d9e0..19f979187856 100644
--- a/pkgs/by-name/qz/qzdl/package.nix
+++ b/pkgs/by-name/qz/qzdl/package.nix
@@ -3,17 +3,16 @@
   stdenv,
   fetchFromGitHub,
   cmake,
+  copyDesktopItems,
   inih,
-  ninja,
-  pkg-config,
   libsForQt5,
   makeDesktopItem,
-  copyDesktopItems,
+  ninja,
+  pkg-config,
 }:
-
 stdenv.mkDerivation {
   pname = "qzdl";
-  version = "unstable-2025-01-04";
+  version = "3.3.0.0-unstable-2025-01-04";
 
   src = fetchFromGitHub {
     owner = "qbasicer";
@@ -54,12 +53,12 @@ stdenv.mkDerivation {
     })
   ];
 
-  meta = with lib; {
+  meta = {
     description = "ZDoom WAD Launcher";
     homepage = "https://zdl.vectec.net";
-    license = licenses.gpl3Only;
+    license = lib.licenses.gpl3Only;
     inherit (libsForQt5.qtbase.meta) platforms;
-    maintainers = with maintainers; [ azahi ];
+    maintainers = [ lib.maintainers.azahi ];
     mainProgram = "zdl";
   };
 }
