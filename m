From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] protonplus: cleanup + use best practices
Date: Sun, 15 Sep 2024 19:20:05 +0000
Message-ID: <342129.patch.1c9d55eca3a4@nixpkgs.nixlore.dev>
In-Reply-To: <342129@nixpkgs.nixlore.dev>
References: <342129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342129/commits/1c9d55eca3a4d6c60b1b10cae9c05e3d78af22e8
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/protonplus/package.nix | 23 ++++++++++++-----------
 1 file changed, 12 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/pr/protonplus/package.nix b/pkgs/by-name/pr/protonplus/package.nix
index 9e79050c2abf..414533197ae4 100644
--- a/pkgs/by-name/pr/protonplus/package.nix
+++ b/pkgs/by-name/pr/protonplus/package.nix
@@ -2,13 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  nix-update-script,
   desktop-file-utils,
-  wrapGAppsHook4,
-  meson,
-  ninja,
-  pkg-config,
-  vala,
   glib,
   glib-networking,
   gtk4,
@@ -17,7 +11,14 @@
   libarchive,
   libgee,
   libsoup_3,
+  meson,
+  ninja,
+  nix-update-script,
+  pkg-config,
+  vala,
+  wrapGAppsHook4,
 }:
+
 stdenv.mkDerivation (finalAttrs: {
   pname = "protonplus";
   version = "0.4.17";
@@ -53,13 +54,13 @@ stdenv.mkDerivation (finalAttrs: {
     updateScript = nix-update-script { };
   };
 
-  meta = with lib; {
-    mainProgram = "com.vysp3r.ProtonPlus";
+  meta = {
     description = "Simple Wine and Proton-based compatibility tools manager";
     homepage = "https://github.com/Vysp3r/ProtonPlus";
     changelog = "https://github.com/Vysp3r/ProtonPlus/releases/tag/v${finalAttrs.version}";
-    license = licenses.gpl3Only;
-    maintainers = with maintainers; [ getchoo ];
-    platforms = platforms.linux;
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ getchoo ];
+    mainProgram = "com.vysp3r.ProtonPlus";
+    platforms = lib.platforms.linux;
   };
 })
