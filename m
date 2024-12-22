From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tuifimanager: 5.0.0 -> 5.0.5
Date: Sun, 22 Dec 2024 20:48:32 +0000
Message-ID: <367449.patch.8ebe7c94579e@nixpkgs.nixlore.dev>
In-Reply-To: <367449@nixpkgs.nixlore.dev>
References: <367449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367449/commits/8ebe7c94579e9d60a96aae75c260fd14a784c0a9
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/tuifimanager/package.nix | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/tu/tuifimanager/package.nix b/pkgs/by-name/tu/tuifimanager/package.nix
index d38c9772fa99..52f2f1efdfd1 100644
--- a/pkgs/by-name/tu/tuifimanager/package.nix
+++ b/pkgs/by-name/tu/tuifimanager/package.nix
@@ -21,21 +21,24 @@ lib.throwIf (enableDragAndDrop && !hasDndSupport)
   python3.pkgs.buildPythonApplication
   rec {
     pname = "tuifimanager";
-    version = "5.0.0";
-    format = "pyproject";
+    version = "5.0.5";
+
+    pyproject = true;
 
     src = fetchFromGitHub {
       owner = "GiorgosXou";
       repo = "TUIFIManager";
       rev = "v.${version}";
-      hash = "sha256-2yYD1YFGoN0uj3HzcYxEs3zbwfUIDLLzvfTcZILx5h4=";
+      hash = "sha256-KwyRGNT3o/Ww+szBI+MmMMw5ZaSPT+G3xJIw5g9iBKo=";
     };
 
+    build-system = with python3.pkgs; [
+      setuptools
+      setuptools-scm
+    ];
+
     nativeBuildInputs =
-      [
-        python3.pkgs.setuptools
-        python3.pkgs.setuptools-scm
-      ]
+      [ ]
       ++ (lib.optionals enableDragAndDrop [
         qt6.wrapQtAppsHook
         makeWrapper
