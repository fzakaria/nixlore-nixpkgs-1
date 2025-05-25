From: "NilaTheDragon" <nilathedragon@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] high-tide: 0-unstable-2025-05-01 -> 0.1.5
Date: Sun, 25 May 2025 15:29:07 +0000
Message-ID: <410827.patch.1a031647f732@nixpkgs.nixlore.dev>
In-Reply-To: <410827@nixpkgs.nixlore.dev>
References: <410827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410827/commits/1a031647f73275cc2357864a8bdb580fcf8f1131
X-GitHub-Login: nilathedragon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/high-tide/package.nix | 23 +++++++++++++++--------
 1 file changed, 15 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/hi/high-tide/package.nix b/pkgs/by-name/hi/high-tide/package.nix
index 439e050cecf2..7e87e49f879b 100644
--- a/pkgs/by-name/hi/high-tide/package.nix
+++ b/pkgs/by-name/hi/high-tide/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  python3Packages,
+  python313Packages,
   fetchFromGitHub,
   wrapGAppsHook4,
   meson,
@@ -11,18 +11,20 @@
   libadwaita,
   gst_all_1,
   libsecret,
+  libportal,
+  nix-update-script,
 }:
 
-python3Packages.buildPythonApplication {
+python313Packages.buildPythonApplication rec {
   pname = "high-tide";
-  version = "0-unstable-2025-05-01";
+  version = "0.1.5";
   pyproject = false;
 
   src = fetchFromGitHub {
     owner = "Nokse22";
     repo = "high-tide";
-    rev = "6278ff9471b7481cf0291ab2a9f6d06322506dfc";
-    hash = "sha256-4pVRVXEwz0ngjS1Vpt/o00lLYsZ6SvTCk4ivyGoQ4lQ=";
+    tag = "v${version}";
+    hash = "sha256-HoPyqsLPLfqyQbrhoPzr3n81yX1MHZVUVmq5RKDN5pI=";
   };
 
   nativeBuildInputs = [
@@ -35,7 +37,10 @@ python3Packages.buildPythonApplication {
   ];
 
   buildInputs =
-    [ libadwaita ]
+    [
+      libadwaita
+      libportal
+    ]
     ++ (with gst_all_1; [
       gstreamer
       gst-plugins-base
@@ -45,7 +50,7 @@ python3Packages.buildPythonApplication {
       libsecret
     ]);
 
-  dependencies = with python3Packages; [
+  dependencies = with python313Packages; [
     pygobject3
     tidalapi
     requests
@@ -56,11 +61,13 @@ python3Packages.buildPythonApplication {
 
   makeWrapperArgs = [ "\${gappsWrapperArgs[@]}" ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Libadwaita TIDAL client for Linux";
     homepage = "https://github.com/Nokse22/high-tide";
     license = with lib.licenses; [ gpl3Plus ];
-    mainProgram = "HighTide";
+    mainProgram = "high-tide";
     maintainers = with lib.maintainers; [
       nilathedragon
       nyabinary
