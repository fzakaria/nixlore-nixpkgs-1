From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] pablodraw: prefer dotnetFlags over patching
Date: Mon, 17 Mar 2025 19:14:28 +0000
Message-ID: <390735.patch.98871e7b8b43@nixpkgs.nixlore.dev>
In-Reply-To: <390735@nixpkgs.nixlore.dev>
References: <390735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390735/commits/98871e7b8b4332e040688bbf83016bb162768cf3
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pablodraw/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/pa/pablodraw/package.nix b/pkgs/by-name/pa/pablodraw/package.nix
index 24092a3b15a7..aa870aef3c70 100644
--- a/pkgs/by-name/pa/pablodraw/package.nix
+++ b/pkgs/by-name/pa/pablodraw/package.nix
@@ -22,11 +22,6 @@ buildDotnetModule rec {
     hash = "sha256-p2YeWC3ZZOI5zDpgDmEX3C5ByAAjLxJ0CqFAqKeoJ0Q=";
   };
 
-  postPatch = ''
-    substituteInPlace ${projectFile} \
-      --replace-warn '<EnableCompressionInSingleFile>True</EnableCompressionInSingleFile>' ""
-  '';
-
   projectFile = "Source/PabloDraw/PabloDraw.csproj";
 
   executables = [ "PabloDraw" ];
@@ -36,6 +31,10 @@ buildDotnetModule rec {
 
   nugetDeps = ./deps.json;
 
+  dotnetFlags = [
+    "-p:EnableCompressionInSingleFile=false"
+  ];
+
   nativeBuildInputs = [
     wrapGAppsHook3
     copyDesktopItems
