From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xflux-gui: 1.2.0 -> 2.0
Date: Fri, 06 Jun 2025 02:35:08 +0000
Message-ID: <414403.patch.a9ae6ca01e64@nixpkgs.nixlore.dev>
In-Reply-To: <414403@nixpkgs.nixlore.dev>
References: <414403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414403/commits/a9ae6ca01e64ff98536e1cfddb6e2c8a611519d0
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/xflux-gui/xflux-gui/compare/v1.2.0...v2.0
---
 pkgs/tools/misc/xflux/gui.nix   | 63 +++++++++++++++++----------------
 pkgs/top-level/all-packages.nix |  2 +-
 2 files changed, 33 insertions(+), 32 deletions(-)

diff --git a/pkgs/tools/misc/xflux/gui.nix b/pkgs/tools/misc/xflux/gui.nix
index dd511b708481..7707db3e7333 100644
--- a/pkgs/tools/misc/xflux/gui.nix
+++ b/pkgs/tools/misc/xflux/gui.nix
@@ -1,8 +1,7 @@
 {
   lib,
+  python3Packages,
   fetchFromGitHub,
-  buildPythonApplication,
-  python,
   wrapGAppsHook3,
   xflux,
   gtk3,
@@ -10,32 +9,24 @@
   pango,
   gdk-pixbuf,
   atk,
-  pexpect,
-  pygobject3,
-  pyxdg,
-  libappindicator-gtk3,
+  libayatana-appindicator,
+  redshift,
 }:
-buildPythonApplication rec {
+
+python3Packages.buildPythonApplication rec {
   pname = "xflux-gui";
-  version = "1.2.0";
+  version = "2.0";
 
   src = fetchFromGitHub {
     repo = "xflux-gui";
     owner = "xflux-gui";
-    rev = "v${version}";
-    sha256 = "09zphcd9821ink63636swql4g85hg6lpsazqg1mawlk9ikc8zbps";
+    tag = "v${version}";
+    hash = "sha256-/hIJYfumpPtkgiQD2leAwym1yxMSis6M6rlIpWu1Qcc=";
   };
 
-  propagatedBuildInputs = [
-    pyxdg
-    pexpect
-    pygobject3
-  ];
-
-  buildInputs = [
-    xflux
-    gtk3
-  ];
+  postPatch = ''
+    patchPythonScript src/fluxgui/fluxapp.py
+  '';
 
   nativeBuildInputs = [
     wrapGAppsHook3
@@ -43,24 +34,34 @@ buildPythonApplication rec {
     pango
     gdk-pixbuf
     atk
-    libappindicator-gtk3
   ];
 
-  postPatch = ''
-    substituteInPlace src/fluxgui/xfluxcontroller.py \
-      --replace "pexpect.spawn(\"xflux\"" "pexpect.spawn(\"${xflux}/bin/xflux\""
-  '';
+  buildInputs = [
+    xflux
+    gtk3
+  ];
 
-  postFixup = ''
-    wrapGAppsHook
-    wrapPythonPrograms
-    patchPythonScript $out/${python.sitePackages}/fluxgui/fluxapp.py
-  '';
+  dependencies =
+    with python3Packages;
+    [
+      pyxdg
+      pexpect
+      pygobject3
+    ]
+    ++ [ libayatana-appindicator ];
+
+  dontWrapGApps = true;
+
+  makeWrapperArgs = [
+    "\${gappsWrapperArgs[@]}"
+    "--prefix PATH : ${lib.makeBinPath [ redshift ]}"
+  ];
 
   meta = {
     description = "Better lighting for Linux. Open source GUI for xflux";
     homepage = "https://justgetflux.com/linux.html";
-    license = lib.licenses.unfree; # marked as unfree since the source code contains a copy of the unfree xflux binary
+    mainProgram = "fluxgui";
+    license = lib.licenses.mit;
     maintainers = [ lib.maintainers.sheenobu ];
     platforms = lib.platforms.linux;
   };
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 81a5eebc1b17..737297b2ecf6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4781,7 +4781,7 @@ with pkgs;
   xdot = with python3Packages; toPythonApplication xdot;
 
   xflux = callPackage ../tools/misc/xflux { };
-  xflux-gui = python3Packages.callPackage ../tools/misc/xflux/gui.nix { };
+  xflux-gui = callPackage ../tools/misc/xflux/gui.nix { };
 
   libxfs = xfsprogs.dev;
 
