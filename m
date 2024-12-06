From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] jprofiler: 13.0.6 -> 14.0.5
Date: Fri, 06 Dec 2024 00:17:03 +0000
Message-ID: <362251.patch.8337ec8b2030@nixpkgs.nixlore.dev>
In-Reply-To: <362251@nixpkgs.nixlore.dev>
References: <362251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362251/commits/8337ec8b20301b9244569ce52d474051dc6239fa
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit be9066a7f3c12597302c9795732b447e109965f1)
---
 .../development/tools/java/jprofiler/default.nix | 16 +++++-----------
 1 file changed, 5 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/tools/java/jprofiler/default.nix b/pkgs/development/tools/java/jprofiler/default.nix
index e49a6f5927fa..4c2dd406e4ec 100644
--- a/pkgs/development/tools/java/jprofiler/default.nix
+++ b/pkgs/development/tools/java/jprofiler/default.nix
@@ -11,8 +11,7 @@
 
 let
   pname = "jprofiler";
-
-  version = "13.0.6";
+  version = "14.0.5";
   nameApp = "JProfiler";
 
   meta = {
@@ -29,24 +28,19 @@ let
   src =
     if stdenv.hostPlatform.isLinux then
       fetchurl {
-        url = "https://download-gcdn.ej-technologies.com/jprofiler/jprofiler_linux_${
+        url = "https://download.ej-technologies.com/jprofiler/jprofiler_linux_${
           lib.replaceStrings [ "." ] [ "_" ] version
         }.tar.gz";
-        hash = "sha256-orjBSaC7NvKcak+RSEa9V05oL3EZIBnp7TyaX/8XFyg=";
+        hash = "sha256-S7e2WurDJ0ePzpMg0YK94Mn0eHfb8/jNmf0kYts2Y0M=";
       }
     else
       fetchurl {
         url = "https://download-gcdn.ej-technologies.com/jprofiler/jprofiler_macos_${
           lib.replaceStrings [ "." ] [ "_" ] version
         }.dmg";
-        hash = "sha256-OI6NSPqYws5Rv25U5jIPzkyJtB8LF04qHB3NPR9XBWg=";
+        hash = "sha256-HPGh+dRfLuQprpgnu8oFboHUB1xvFqPblJcowqgZ5KA=";
       };
 
-  srcIcon = fetchurl {
-    url = "https://www.ej-technologies.com/assets/content/header-product-jprofiler@2x-24bc4d84bd2a4eb641a5c8531758ff7c.png";
-    hash = "sha256-4T0j2ctHmgWOSCmFG2PZCLJS57nIa5MxmJBpMYzy9FI=";
-  };
-
   desktopItems = [
     (makeDesktopItem {
       name = pname;
@@ -86,7 +80,7 @@ let
         wrapProgram $f --set JAVA_HOME "${jdk.home}"
       done
 
-      install -Dm644 "${srcIcon}" \
+      install -Dm644 "./.install4j/i4j_extf_7_1u09tly_16qtnph.png" \
         "$out/share/icons/hicolor/scalable/apps/jprofiler.png"
 
       runHook postInstall
