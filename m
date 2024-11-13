From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] picom-pijulius: nixfmt, order attrs
Date: Wed, 13 Nov 2024 08:20:09 +0000
Message-ID: <355617.patch.3d381bc1a352@nixpkgs.nixlore.dev>
In-Reply-To: <355617@nixpkgs.nixlore.dev>
References: <355617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355617/commits/3d381bc1a352ead7543e390e76a8b3fb5f002c0d
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/picom-pijulius/package.nix | 25 ++++++++++++----------
 1 file changed, 14 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/pi/picom-pijulius/package.nix b/pkgs/by-name/pi/picom-pijulius/package.nix
index d12a245c3226..442e32fda0dc 100644
--- a/pkgs/by-name/pi/picom-pijulius/package.nix
+++ b/pkgs/by-name/pi/picom-pijulius/package.nix
@@ -3,8 +3,9 @@
   lib,
   writeShellScript,
   fetchFromGitHub,
-  unstableGitUpdater
+  unstableGitUpdater,
 }:
+
 picom.overrideAttrs (previousAttrs: {
   pname = "picom-pijulius";
   version = "8.2-unstable-2024-11-12";
@@ -18,23 +19,25 @@ picom.overrideAttrs (previousAttrs: {
 
   dontVersionCheck = true;
 
+  passthru.updateScript = unstableGitUpdater {
+    tagFormat = "v([A-Z]+)([a-z]+)|v([1-9]).([1-9])|v([1-9])-rc([1-9])";
+    tagConverter = writeShellScript "picom-pijulius-tag-converter.sh" ''
+      sed -e 's/v//g' -e 's/([A-Z])([a-z])+/8.2/g' -e 's/-rc([1-9])|-rc//g' -e 's/0/8.2/g'
+    '';
+  };
+
   meta = {
     inherit (previousAttrs.meta)
       license
-      platforms
-      mainProgram
       longDescription
+      mainProgram
+      platforms
       ;
 
     description = "Pijulius's picom fork with extensive animation support";
     homepage = "https://github.com/pijulius/picom";
-    maintainers = with lib.maintainers; [ YvesStraten ];
-  };
-
-  passthru.updateScript = unstableGitUpdater {
-    tagFormat = "v([A-Z]+)([a-z]+)|v([1-9]).([1-9])|v([1-9])-rc([1-9])";
-    tagConverter = writeShellScript "picom-pijulius-tag-converter.sh" ''
-sed -e 's/v//g' -e 's/([A-Z])([a-z])+/8.2/g' -e 's/-rc([1-9])|-rc//g' -e 's/0/8.2/g'
-'';
+    maintainers = with lib.maintainers; [
+      YvesStraten
+    ];
   };
 })
