From: "Bu Kun" <65808665+pokon548@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] todoist: Add aarch64-linux support
Date: Mon, 04 Dec 2023 03:22:10 +0000
Message-ID: <271969.patch.723e70a47df0@nixpkgs.nixlore.dev>
In-Reply-To: <271969@nixpkgs.nixlore.dev>
References: <271969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271969/commits/723e70a47df0a52dbbc020904da320a1bdcf84ca
X-GitHub-Login: pokon548
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/todoist-electron/default.nix          | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/misc/todoist-electron/default.nix b/pkgs/applications/misc/todoist-electron/default.nix
index d9306ce7d187..c0ef1d020b5f 100644
--- a/pkgs/applications/misc/todoist-electron/default.nix
+++ b/pkgs/applications/misc/todoist-electron/default.nix
@@ -1,11 +1,17 @@
-{ lib, appimageTools, fetchurl, asar }: let
+{ lib, stdenv, appimageTools, fetchurl, asar }: let
   pname = "todoist-electron";
   version = "8.10.1";
 
-  src = fetchurl {
-    url = "https://electron-dl.todoist.com/linux/Todoist-linux-x86_64-${version}.AppImage";
-    hash = "sha256-Yp4wfibymHLGlaPDzu2rhSXxanwdXoNpF/d6+S0r+1U=";
-  };
+  src = {
+    x86_64-linux = fetchurl {
+      url = "https://electron-dl.todoist.com/linux/Todoist-linux-x86_64-${version}.AppImage";
+      hash = "sha256-2HdS6h2Gvc7SFrZ6RcDwBRFR9saBL7EMf6Au+DRXTs4=";
+    };
+    aarch64-linux = fetchurl {
+      url = "https://electron-dl.todoist.com/linux/Todoist-linux-arm64-${version}.AppImage";
+      hash = "sha256-Yp4wfibymHLGlaPDzu2rhSXxanwdXoNpF/d6+S0r+1U=";
+    };
+  }.${stdenv.system} or (throw "${pname}-${version}: ${stdenv.system} is unsupported.");
 
   appimageContents = (appimageTools.extract { inherit pname version src; }).overrideAttrs (oA: {
     buildCommand = ''
@@ -38,7 +44,7 @@ in appimageTools.wrapAppImage {
   meta = with lib; {
     homepage = "https://todoist.com";
     description = "The official Todoist electron app";
-    platforms = [ "x86_64-linux" ];
+    platforms = [ "x86_64-linux" "aarch64-linux" ];
     license = licenses.unfree;
     maintainers = with maintainers; [ kylesferrazza pokon548 ];
   };
