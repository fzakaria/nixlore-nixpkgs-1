From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] gallery-dl: move to by-name
Date: Sat, 21 Dec 2024 21:28:18 +0000
Message-ID: <367218.patch.1551e10bf3a7@nixpkgs.nixlore.dev>
In-Reply-To: <367218@nixpkgs.nixlore.dev>
References: <367218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367218/commits/1551e10bf3a79cab60e0f749a0ae976550fa83fb
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 pkgs/applications/misc/gallery-dl/default.nix | 55 -------------------
 pkgs/by-name/ga/gallery-dl/package.nix        | 55 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 55 insertions(+), 57 deletions(-)
 delete mode 100644 pkgs/applications/misc/gallery-dl/default.nix
 create mode 100644 pkgs/by-name/ga/gallery-dl/package.nix

diff --git a/pkgs/applications/misc/gallery-dl/default.nix b/pkgs/applications/misc/gallery-dl/default.nix
deleted file mode 100644
index 18891bb8b339..000000000000
--- a/pkgs/applications/misc/gallery-dl/default.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{
-  lib,
-  buildPythonApplication,
-  fetchPypi,
-  requests,
-  yt-dlp,
-  pytestCheckHook,
-  nix-update-script,
-}:
-
-buildPythonApplication rec {
-  pname = "gallery-dl";
-  version = "1.28.1";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit version;
-    pname = "gallery_dl";
-    hash = "sha256-1UxLZZoDJsaiPqb+zaiWb9TyQIknKlrz6RN21B0sNe4=";
-  };
-
-  propagatedBuildInputs = [
-    requests
-    yt-dlp
-  ];
-
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  disabledTests = [
-    # requires network access
-    "test_init"
-  ];
-
-  pytestFlagsArray = [
-    # requires network access
-    "--ignore=test/test_results.py"
-    "--ignore=test/test_downloader.py"
-
-    # incompatible with pytestCheckHook
-    "--ignore=test/test_ytdl.py"
-  ];
-
-  pythonImportsCheck = [ "gallery_dl" ];
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "Command-line program to download image-galleries and -collections from several image hosting sites";
-    homepage = "https://github.com/mikf/gallery-dl";
-    changelog = "https://github.com/mikf/gallery-dl/blob/v${version}/CHANGELOG.md";
-    license = lib.licenses.gpl2Only;
-    mainProgram = "gallery-dl";
-    maintainers = with lib.maintainers; [ dawidsowa ];
-  };
-}
diff --git a/pkgs/by-name/ga/gallery-dl/package.nix b/pkgs/by-name/ga/gallery-dl/package.nix
new file mode 100644
index 000000000000..18891bb8b339
--- /dev/null
+++ b/pkgs/by-name/ga/gallery-dl/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  buildPythonApplication,
+  fetchPypi,
+  requests,
+  yt-dlp,
+  pytestCheckHook,
+  nix-update-script,
+}:
+
+buildPythonApplication rec {
+  pname = "gallery-dl";
+  version = "1.28.1";
+  format = "setuptools";
+
+  src = fetchPypi {
+    inherit version;
+    pname = "gallery_dl";
+    hash = "sha256-1UxLZZoDJsaiPqb+zaiWb9TyQIknKlrz6RN21B0sNe4=";
+  };
+
+  propagatedBuildInputs = [
+    requests
+    yt-dlp
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  disabledTests = [
+    # requires network access
+    "test_init"
+  ];
+
+  pytestFlagsArray = [
+    # requires network access
+    "--ignore=test/test_results.py"
+    "--ignore=test/test_downloader.py"
+
+    # incompatible with pytestCheckHook
+    "--ignore=test/test_ytdl.py"
+  ];
+
+  pythonImportsCheck = [ "gallery_dl" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Command-line program to download image-galleries and -collections from several image hosting sites";
+    homepage = "https://github.com/mikf/gallery-dl";
+    changelog = "https://github.com/mikf/gallery-dl/blob/v${version}/CHANGELOG.md";
+    license = lib.licenses.gpl2Only;
+    mainProgram = "gallery-dl";
+    maintainers = with lib.maintainers; [ dawidsowa ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 27d706ce16a6..e70ab7b2ed0c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3431,8 +3431,6 @@ with pkgs;
 
   uniscribe = callPackage ../tools/text/uniscribe { };
 
-  gallery-dl = python3Packages.callPackage ../applications/misc/gallery-dl { };
-
   gandi-cli = python3Packages.callPackage ../tools/networking/gandi-cli { };
 
   gaphor = python3Packages.callPackage ../tools/misc/gaphor { };
