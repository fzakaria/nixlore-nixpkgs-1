From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.highdicom: restore pylibjpeg-openjpeg optional dependency
Date: Thu, 23 Jan 2025 22:23:33 +0000
Message-ID: <376244.patch.63a37dd5ed60@nixpkgs.nixlore.dev>
In-Reply-To: <376244@nixpkgs.nixlore.dev>
References: <376244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376244/commits/63a37dd5ed6093fe1e3a4fdf3823b5996cadc69f
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/highdicom/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/highdicom/default.nix b/pkgs/development/python-modules/highdicom/default.nix
index fd3a9318b8ca..9310cb72eedd 100644
--- a/pkgs/development/python-modules/highdicom/default.nix
+++ b/pkgs/development/python-modules/highdicom/default.nix
@@ -10,6 +10,7 @@
   pydicom,
   pylibjpeg,
   pylibjpeg-libjpeg,
+  pylibjpeg-openjpeg,
   setuptools,
 }:
 
@@ -50,7 +51,7 @@ buildPythonPackage rec {
     libjpeg = [
       pylibjpeg
       pylibjpeg-libjpeg
-      #pylibjpeg-openjpeg  # broken on aarch64-linux
+      pylibjpeg-openjpeg
     ];
   };
 
