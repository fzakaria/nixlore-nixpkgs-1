From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] labelImg: cleanup
Date: Mon, 26 May 2025 14:28:19 +0000
Message-ID: <411128.patch.5bc0591cec19@nixpkgs.nixlore.dev>
In-Reply-To: <411128@nixpkgs.nixlore.dev>
References: <411128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411128/commits/5bc0591cec19c440ce3a4c66479ce0b75e4d561b
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/labelImg/package.nix | 21 +++++++++++++++------
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/la/labelImg/package.nix b/pkgs/by-name/la/labelImg/package.nix
index 280bb02d1b75..9a6b6d033be0 100644
--- a/pkgs/by-name/la/labelImg/package.nix
+++ b/pkgs/by-name/la/labelImg/package.nix
@@ -8,16 +8,19 @@
 python3Packages.buildPythonApplication rec {
   pname = "labelImg";
   version = "1.8.6";
+
   src = fetchFromGitHub {
     owner = "HumanSignal";
     repo = "labelImg";
     tag = "v${version}";
     hash = "sha256-RJxCtiDOePajlrjy9cpKETSKsWlH/Dlu1iFMj2aO4XU=";
   };
+
   nativeBuildInputs = with python3Packages; [
     pyqt5
     qt5.wrapQtAppsHook
   ];
+
   patches = [
     # fixes https://github.com/heartexlabs/labelImg/issues/838
     # can be removed after next upstream version bump
@@ -26,27 +29,33 @@ python3Packages.buildPythonApplication rec {
       hash = "sha256-BmbnJS95RBfoNQT0E6JDJ/IZfBa+tv1C69+RVOSFdRA=";
     })
   ];
-  propagatedBuildInputs = with python3Packages; [
+
+  dependencies = with python3Packages; [
     distutils
     pyqt5
     lxml
   ];
+
   preBuild = ''
     make qt5py3
   '';
+
   postInstall = ''
-    cp libs/resources.py $out/${python3Packages.python.sitePackages}/libs
+    install -Dm644 libs/resources.py $out/${python3Packages.python.sitePackages}/libs
   '';
+
   dontWrapQtApps = true;
+
   preFixup = ''
     makeWrapperArgs+=("''${qtWrapperArgs[@]}")
   '';
-  meta = with lib; {
+
+  meta = {
     description = "Graphical image annotation tool and label object bounding boxes in images";
     mainProgram = "labelImg";
-    license = licenses.mit;
-    platforms = platforms.linux;
-    maintainers = [ maintainers.cmcdragonkai ];
     homepage = "https://github.com/HumanSignal/labelImg";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    maintainers = [ lib.maintainers.cmcdragonkai ];
   };
 }
