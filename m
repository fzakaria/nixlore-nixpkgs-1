From: "chn" <chn@chn.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lenovo-legion: 0.0.12 -> 0.0.18 with patches in master
Date: Mon, 14 Oct 2024 03:27:24 +0000
Message-ID: <348417.patch.f9d8517d5d23@nixpkgs.nixlore.dev>
In-Reply-To: <348417@nixpkgs.nixlore.dev>
References: <348417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348417/commits/f9d8517d5d23305d82ef2ec7dd7659603b9812c5
X-GitHub-Login: CHN-beta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/lenovo-legion/app.nix | 31 +++++++++++++-------
 1 file changed, 21 insertions(+), 10 deletions(-)

diff --git a/pkgs/os-specific/linux/lenovo-legion/app.nix b/pkgs/os-specific/linux/lenovo-legion/app.nix
index 66212124e987..22aaaab92b8f 100644
--- a/pkgs/os-specific/linux/lenovo-legion/app.nix
+++ b/pkgs/os-specific/linux/lenovo-legion/app.nix
@@ -1,14 +1,20 @@
-{ lib, fetchFromGitHub, xorg, libsForQt5, wrapQtAppsHook, python3 }:
+{
+  lib,
+  fetchFromGitHub,
+  xorg,
+  wrapQtAppsHook,
+  python3,
+}:
 
 python3.pkgs.buildPythonApplication rec {
   pname = "lenovo-legion-app";
-  version = "0.0.12";
+  version = "0.0.18";
 
   src = fetchFromGitHub {
     owner = "johnfanv2";
     repo = "LenovoLegionLinux";
-    rev = "v${version}-prerelease";
-    hash = "sha256-BNrRv9EBmNINQbAw+BzVxKl/XoDgH1tsNZHJxfSpNoU=";
+    rev = "e9c1d8157a7b25e4334d0b1d887338c670e39f6a";
+    hash = "sha256-6JYOTDzz9/flyEDQo1UPjWT5+Cuea5fsdbdc6AooDxU=";
   };
 
   sourceRoot = "${src.name}/python/legion_linux";
@@ -16,22 +22,24 @@ python3.pkgs.buildPythonApplication rec {
   nativeBuildInputs = [ wrapQtAppsHook ];
 
   propagatedBuildInputs = with python3.pkgs; [
-    pyqt5
     pyqt6
     argcomplete
     pyyaml
     darkdetect
     xorg.libxcb
-    libsForQt5.qtbase
   ];
 
   postPatch = ''
+    # only fixup application (legion-linux-gui), service (legiond) currently not installed so do not fixup
+    # version
     substituteInPlace ./setup.cfg \
       --replace-fail "_VERSION" "${version}"
-    substituteInPlace ../../extra/service/fancurve-set \
-      --replace-fail "FOLDER=/etc/legion_linux/" "FOLDER=$out/share/legion_linux"
+
+    # /etc
     substituteInPlace ./legion_linux/legion.py \
       --replace-fail "/etc/legion_linux" "$out/share/legion_linux"
+
+    # /usr
     substituteInPlace ./legion_linux/legion_gui.desktop \
       --replace-fail "Icon=/usr/share/pixmaps/legion_logo.png" "Icon=legion_logo"
   '';
@@ -47,8 +55,11 @@ python3.pkgs.buildPythonApplication rec {
     homepage = "https://github.com/johnfanv2/LenovoLegionLinux";
     license = lib.licenses.gpl2Only;
     platforms = lib.platforms.linux;
-    maintainers = [ lib.maintainers.ulrikstrid ];
+    maintainers = with lib.maintainers; [
+      ulrikstrid
+      realsnick
+      chn
+    ];
     mainProgram = "legion_gui";
   };
 }
-
