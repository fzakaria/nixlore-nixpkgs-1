From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] git-cola: refactor
Date: Tue, 04 Feb 2025 23:49:59 +0000
Message-ID: <379443.patch.fa18d4747a8b@nixpkgs.nixlore.dev>
In-Reply-To: <379443@nixpkgs.nixlore.dev>
References: <379443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379443/commits/fa18d4747a8bd1837e2f528cd929462fb8b7a57f
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-cola/package.nix | 62 ++++++++++++++--------------
 1 file changed, 30 insertions(+), 32 deletions(-)

diff --git a/pkgs/by-name/gi/git-cola/package.nix b/pkgs/by-name/gi/git-cola/package.nix
index 963556194c1d..3d1a775161d3 100644
--- a/pkgs/by-name/gi/git-cola/package.nix
+++ b/pkgs/by-name/gi/git-cola/package.nix
@@ -6,7 +6,8 @@
   gettext,
   git,
   qt5,
-  gitUpdater,
+  versionCheckHook,
+  nix-update-script,
 }:
 
 python3Packages.buildPythonApplication rec {
@@ -17,56 +18,53 @@ python3Packages.buildPythonApplication rec {
   src = fetchFromGitHub {
     owner = "git-cola";
     repo = "git-cola";
-    rev = "v${version}";
+    tag = "v${version}";
     hash = "sha256-tOd+LSS6inGLRb6Wm92tta0JbjSZw+88hqFDJmSSJlY=";
   };
 
-  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
-    qt5.qtwayland
-  ];
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ qt5.qtwayland ];
 
-  propagatedBuildInputs = with python3Packages; [
-    setuptools
-    git
-    pyqt5
-    qtpy
-    send2trash
-    polib
-  ];
+  propagatedBuildInputs =
+    [ git ]
+    ++ (with python3Packages; [
+      setuptools
+      pyqt5
+      qtpy
+      send2trash
+      polib
+    ]);
 
-  nativeBuildInputs = with python3Packages; [
-    setuptools-scm
+  nativeBuildInputs = [
     gettext
     qt5.wrapQtAppsHook
+    python3Packages.setuptools-scm
   ];
 
-  nativeCheckInputs = with python3Packages; [
+  nativeCheckInputs = [
     git
-    pytestCheckHook
+    python3Packages.pytestCheckHook
+    versionCheckHook
   ];
 
-  disabledTestPaths =
-    [
-      "qtpy/"
-      "contrib/win32"
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      "cola/inotify.py"
-    ];
+  versionCheckProgramArg = "--version";
+
+  disabledTestPaths = [
+    "qtpy/"
+    "contrib/win32"
+  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ "cola/inotify.py" ];
 
   preFixup = ''
     makeWrapperArgs+=("''${qtWrapperArgs[@]}")
   '';
 
-  passthru.updateScript = gitUpdater {
-    rev-prefix = "v";
-  };
+  passthru.updateScript = nix-update-script { };
 
-  meta = with lib; {
-    homepage = "https://github.com/git-cola/git-cola";
+  meta = {
     description = "Sleek and powerful Git GUI";
-    license = licenses.gpl2;
-    maintainers = [ maintainers.bobvanderlinden ];
+    homepage = "https://git-cola.github.io/";
+    changelog = "https://github.com/git-cola/git-cola/blob/v${version}/CHANGES.rst";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ bobvanderlinden ];
     mainProgram = "git-cola";
   };
 }
