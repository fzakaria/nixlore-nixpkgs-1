From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] budgiePackages.budgie-desktop: passthru nixosTests.budgie
Date: Thu, 11 Jul 2024 18:34:20 +0000
Message-ID: <326366.patch.32378c271070@nixpkgs.nixlore.dev>
In-Reply-To: <326366@nixpkgs.nixlore.dev>
References: <326366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326366/commits/32378c271070a625063dec37f1d239bdb0bafc72
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/budgie/budgie-desktop/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/desktops/budgie/budgie-desktop/default.nix b/pkgs/desktops/budgie/budgie-desktop/default.nix
index 11ed357f9f34..b3f8ade0645e 100644
--- a/pkgs/desktops/budgie/budgie-desktop/default.nix
+++ b/pkgs/desktops/budgie/budgie-desktop/default.nix
@@ -28,6 +28,7 @@
   meson,
   ninja,
   nix-update-script,
+  nixosTests,
   pkg-config,
   polkit,
   sassc,
@@ -108,7 +109,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     providedSessions = [ "budgie-desktop" ];
-    tests.pkg-config = testers.hasPkgConfigModules { package = finalAttrs.finalPackage; };
+
+    tests = {
+      inherit (nixosTests) budgie;
+      pkg-config = testers.hasPkgConfigModules { package = finalAttrs.finalPackage; };
+    };
+
     updateScript = nix-update-script { };
   };
 
