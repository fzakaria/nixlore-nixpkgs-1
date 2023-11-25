From: "SamLukeYes" <samlukeyes123@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] onedrivegui: add wayland support
Date: Sat, 25 Nov 2023 06:14:59 +0000
Message-ID: <269798.patch.433a763589a1@nixpkgs.nixlore.dev>
In-Reply-To: <269798@nixpkgs.nixlore.dev>
References: <269798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269798/commits/433a763589a15a80e1b1104627efee13f16ad987
X-GitHub-Login: SamLukeYes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/on/onedrivegui/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/on/onedrivegui/package.nix b/pkgs/by-name/on/onedrivegui/package.nix
index 6ffd81584f3e..7fa4facdc4c3 100644
--- a/pkgs/by-name/on/onedrivegui/package.nix
+++ b/pkgs/by-name/on/onedrivegui/package.nix
@@ -4,8 +4,8 @@
 , writeText
 , copyDesktopItems
 , makeDesktopItem
-, makeWrapper
 , onedrive
+, qt6
 }:
 
 let
@@ -34,12 +34,17 @@ python3Packages.buildPythonApplication rec {
     hash = "sha256-HutziAzhIDYP8upNPieL2GNrxPBHUCVs09FFxdSqeBs=";
   };
 
-  nativeBuildInputs = [ copyDesktopItems makeWrapper ];
+  nativeBuildInputs = [ copyDesktopItems qt6.wrapQtAppsHook ];
+
+  buildInputs = with qt6; [
+    qtbase qtwayland
+  ];
 
   propagatedBuildInputs = with python3Packages; [ pyside6 requests ];
 
   # wrap manually to avoid having a bash script in $out/bin with a .py extension
   dontWrapPythonPrograms = true;
+  dontWrapQtApps = true;
 
   doCheck = false; # No tests defined
   pythonImportsCheck = [ "OneDriveGUI" ];
@@ -71,7 +76,7 @@ python3Packages.buildPythonApplication rec {
     # we put our own executable wrapper in place instead
     rm -r $out/bin/*
 
-    makeWrapper ${python3Packages.python.interpreter} $out/bin/onedrivegui \
+    makeQtWrapper ${python3Packages.python.interpreter} $out/bin/onedrivegui \
       --prefix PATH : ${lib.makeBinPath [ onedrive ]} \
       --prefix PYTHONPATH : ${python3Packages.makePythonPath (propagatedBuildInputs ++ [(placeholder "out")])} \
       --add-flags $out/lib/${python3Packages.python.libPrefix}/site-packages/OneDriveGUI.py
