From: "DontEatOreo" <57304299+DontEatOreo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gallery-dl: refactor
Date: Sun, 12 Jan 2025 17:06:49 +0000
Message-ID: <373237.patch.7cb48f8223eb@nixpkgs.nixlore.dev>
In-Reply-To: <373237@nixpkgs.nixlore.dev>
References: <373237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373237/commits/7cb48f8223ebe3b36e28115ff694039ad072e83a
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gallery-dl/package.nix | 19 +++++++++++--------
 1 file changed, 11 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ga/gallery-dl/package.nix b/pkgs/by-name/ga/gallery-dl/package.nix
index 5c9d91b42bf6..c0c162d5e324 100644
--- a/pkgs/by-name/ga/gallery-dl/package.nix
+++ b/pkgs/by-name/ga/gallery-dl/package.nix
@@ -1,20 +1,23 @@
 {
   lib,
   fetchFromGitHub,
-  gitUpdater,
+  nix-update-script,
   yt-dlp,
   python3Packages,
 }:
 
-python3Packages.buildPythonApplication rec {
+let
   pname = "gallery-dl";
   version = "1.28.4";
+in
+python3Packages.buildPythonApplication {
+  inherit pname version;
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mikf";
     repo = "gallery-dl";
-    rev = "v${version}";
+    tag = "v${version}";
     hash = "sha256-bfE3QUu+ytxd4YkWxsnQ3hTEDE1OgJN8zJxSah2u08I=";
   };
 
@@ -43,17 +46,17 @@ python3Packages.buildPythonApplication rec {
 
   pythonImportsCheck = [ "gallery_dl" ];
 
-  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
+    changelog = "https://github.com/mikf/gallery-dl/blob/v${version}/CHANGELOG.md";
     description = "Command-line program to download image-galleries and -collections from several image hosting sites";
     homepage = "https://github.com/mikf/gallery-dl";
-    changelog = "https://github.com/mikf/gallery-dl/blob/v${version}/CHANGELOG.md";
     license = lib.licenses.gpl2Only;
     mainProgram = "gallery-dl";
-    maintainers = [
-      lib.maintainers.dawidsowa
-      lib.maintainers.lucasew
+    maintainers = with lib.maintainers; [
+      dawidsowa
+      lucasew
     ];
   };
 }
