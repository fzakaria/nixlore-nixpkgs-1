From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] corrscope: 0.10.1 -> 0.11.0, migrate to Qt6
Date: Sat, 31 May 2025 12:33:54 +0000
Message-ID: <412658.patch.6a01ad2ec64b@nixpkgs.nixlore.dev>
In-Reply-To: <412658@nixpkgs.nixlore.dev>
References: <412658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412658/commits/6a01ad2ec64b96c7d176181ade076b9423b2a688
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/corrscope/package.nix | 66 +++++++++++++--------------
 1 file changed, 33 insertions(+), 33 deletions(-)

diff --git a/pkgs/by-name/co/corrscope/package.nix b/pkgs/by-name/co/corrscope/package.nix
index a4a2ddd9523e..5c2d087fa2a3 100644
--- a/pkgs/by-name/co/corrscope/package.nix
+++ b/pkgs/by-name/co/corrscope/package.nix
@@ -1,45 +1,40 @@
 {
   stdenv,
   lib,
-  python3Packages,
   fetchFromGitHub,
   ffmpeg,
-  libsForQt5,
+  python3Packages,
+  qt6Packages,
   testers,
   corrscope,
 }:
 
 python3Packages.buildPythonApplication rec {
   pname = "corrscope";
-  version = "0.10.1";
+  version = "0.11.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "corrscope";
     repo = "corrscope";
     tag = version;
-    hash = "sha256-WSv65jEu/w6iNrL/f5PN147FBjmR0j30H1D39dd+KN8=";
+    hash = "sha256-76qa4jOSncK1eDly/uXJzpWWdsEz7Hg3DyFb7rmrQBc=";
   };
 
-  pythonRelaxDeps = [
-    "attrs"
-    "ruamel.yaml"
+  nativeBuildInputs = with qt6Packages; [
+    wrapQtAppsHook
   ];
 
-  nativeBuildInputs =
-    (with libsForQt5; [
-      wrapQtAppsHook
-    ])
-    ++ (with python3Packages; [
-      poetry-core
-    ]);
+  build-system = with python3Packages; [
+    hatchling
+  ];
 
   buildInputs =
     [
       ffmpeg
     ]
     ++ (
-      with libsForQt5;
+      with qt6Packages;
       [
         qtbase
       ]
@@ -48,20 +43,24 @@ python3Packages.buildPythonApplication rec {
       ]
     );
 
-  propagatedBuildInputs = with python3Packages; [
-    appdirs
-    appnope
-    atomicwrites
-    attrs
-    click
-    matplotlib
-    numpy
-    packaging
-    qtpy
-    pyqt5
-    ruamel-yaml
-    colorspacious
-  ];
+  dependencies = (
+    with python3Packages;
+    [
+      appdirs
+      atomicwrites
+      attrs
+      click
+      colorspacious
+      matplotlib
+      numpy
+      qtpy
+      pyqt6
+      ruamel-yaml
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      appnope
+    ]
+  );
 
   dontWrapQtApps = true;
 
@@ -80,7 +79,7 @@ python3Packages.buildPythonApplication rec {
     command = "env HOME=$TMPDIR ${lib.getExe corrscope} --version";
   };
 
-  meta = with lib; {
+  meta = {
     description = "Render wave files into oscilloscope views, featuring advanced correlation-based triggering algorithm";
     longDescription = ''
       Corrscope renders oscilloscope views of WAV files recorded from chiptune (game music from
@@ -90,9 +89,10 @@ python3Packages.buildPythonApplication rec {
       Genesis/FM synthesis) which jump around on other oscilloscope programs.
     '';
     homepage = "https://github.com/corrscope/corrscope";
-    license = licenses.bsd2;
-    maintainers = with maintainers; [ OPNA2608 ];
-    platforms = platforms.all;
+    changelog = "https://github.com/corrscope/corrscope/releases/tag/${version}";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ OPNA2608 ];
+    platforms = lib.platforms.all;
     mainProgram = "corr";
   };
 }
