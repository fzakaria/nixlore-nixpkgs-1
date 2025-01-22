From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 048/100] siril: 1.2.4 -> 1.2.6
Date: Wed, 22 Jan 2025 21:28:51 +0000
Message-ID: <375938.patch.5f6bb8b49071@nixpkgs.nixlore.dev>
In-Reply-To: <375938@nixpkgs.nixlore.dev>
References: <375938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375938/commits/5f6bb8b49071c48f770b372f03d961824267442b
X-GitHub-Login: nadiaholmquist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/siril/package.nix | 30 +++++++++++++++++++++---------
 1 file changed, 21 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/si/siril/package.nix b/pkgs/by-name/si/siril/package.nix
index 7e4e3e11fca2..1526d82ff48f 100644
--- a/pkgs/by-name/si/siril/package.nix
+++ b/pkgs/by-name/si/siril/package.nix
@@ -28,17 +28,19 @@
   ffms,
   wrapGAppsHook3,
   curl,
+  versionCheckHook,
+  nix-update-script,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "siril";
-  version = "1.2.4";
+  version = "1.2.6";
 
   src = fetchFromGitLab {
     owner = "free-astro";
     repo = "siril";
-    rev = version;
-    hash = "sha256-orNu9qo7sutMUPeIPPhxKETEKbCm4D6nAuo4Hc/8Bdo=";
+    tag = "${finalAttrs.version}";
+    hash = "sha256-pSJp4Oj8x4pKuwPSaSyGbyGfpnanoWBxAdXtzGTP7uA=";
   };
 
   nativeBuildInputs = [
@@ -86,12 +88,22 @@ stdenv.mkDerivation rec {
     cd nixbld
   '';
 
-  meta = with lib; {
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgramArg = [ "--version" ];
+  doInstallCheck = true;
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
     homepage = "https://www.siril.org/";
     description = "Astrophotographic image processing tool";
-    license = licenses.gpl3Plus;
+    license = lib.licenses.gpl3Plus;
     changelog = "https://gitlab.com/free-astro/siril/-/blob/HEAD/ChangeLog";
-    maintainers = with maintainers; [ hjones2199 ];
-    platforms = platforms.linux;
+    maintainers = with lib.maintainers; [ hjones2199 ];
+    platforms = lib.platforms.linux;
   };
-}
+})
