From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] gallery-dl: tweak package, add myself as maintainer
Date: Sat, 21 Dec 2024 21:28:19 +0000
Message-ID: <367218.patch.45d6e148358b@nixpkgs.nixlore.dev>
In-Reply-To: <367218@nixpkgs.nixlore.dev>
References: <367218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367218/commits/45d6e148358bffd57a42b08634787f0d0ad355e0
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 pkgs/by-name/ga/gallery-dl/package.nix | 33 +++++++++++++-------------
 1 file changed, 17 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/ga/gallery-dl/package.nix b/pkgs/by-name/ga/gallery-dl/package.nix
index 18891bb8b339..f0c558549afe 100644
--- a/pkgs/by-name/ga/gallery-dl/package.nix
+++ b/pkgs/by-name/ga/gallery-dl/package.nix
@@ -1,30 +1,31 @@
 {
   lib,
-  buildPythonApplication,
-  fetchPypi,
-  requests,
+  fetchFromGitHub,
+  gitUpdater,
   yt-dlp,
-  pytestCheckHook,
-  nix-update-script,
+  python3Packages
 }:
 
-buildPythonApplication rec {
+python3Packages.buildPythonApplication rec {
   pname = "gallery-dl";
   version = "1.28.1";
-  format = "setuptools";
+  pyproject = true;
 
-  src = fetchPypi {
-    inherit version;
-    pname = "gallery_dl";
-    hash = "sha256-1UxLZZoDJsaiPqb+zaiWb9TyQIknKlrz6RN21B0sNe4=";
+  src = fetchFromGitHub {
+    owner = "mikf";
+    repo = "gallery-dl";
+    rev = "v${version}";
+    hash = "sha256-QapWwxaH1WPy4i72E1bAd0MZAAVmvl8XUJgDcuoBX+A=";
   };
 
-  propagatedBuildInputs = [
-    requests
+  build-system = [ python3Packages.setuptools ];
+
+  dependencies = [
+    python3Packages.requests
     yt-dlp
   ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [ python3Packages.pytestCheckHook ];
 
   disabledTests = [
     # requires network access
@@ -42,7 +43,7 @@ buildPythonApplication rec {
 
   pythonImportsCheck = [ "gallery_dl" ];
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
 
   meta = {
     description = "Command-line program to download image-galleries and -collections from several image hosting sites";
@@ -50,6 +51,6 @@ buildPythonApplication rec {
     changelog = "https://github.com/mikf/gallery-dl/blob/v${version}/CHANGELOG.md";
     license = lib.licenses.gpl2Only;
     mainProgram = "gallery-dl";
-    maintainers = with lib.maintainers; [ dawidsowa ];
+    maintainers = [ lib.maintainers.dawidsowa lib.maintainers.lucasew ];
   };
 }
