From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] budgie-desktop: passthru nixosTests.budgie
Date: Mon, 15 Jul 2024 15:38:18 +0000
Message-ID: <327402.patch.4bd01dd76948@nixpkgs.nixlore.dev>
In-Reply-To: <327402@nixpkgs.nixlore.dev>
References: <327402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327402/commits/4bd01dd76948a71de6bfd9ccaadcbc0de9d9f9f3
X-GitHub-Login: Montmorency
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/budgie-desktop/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/bu/budgie-desktop/package.nix b/pkgs/by-name/bu/budgie-desktop/package.nix
index 7ba153090d30..e75704944f7a 100644
--- a/pkgs/by-name/bu/budgie-desktop/package.nix
+++ b/pkgs/by-name/bu/budgie-desktop/package.nix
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
 
