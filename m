From: "Logger" <ido.samuelson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lenovo-legion-app: 0.0.12 -> 0.0.18
Date: Sun, 13 Oct 2024 01:35:01 +0000
Message-ID: <348177.patch.66a0d987fa91@nixpkgs.nixlore.dev>
In-Reply-To: <348177@nixpkgs.nixlore.dev>
References: <348177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348177/commits/66a0d987fa9197ec9e20a35f56afd374bd8f84c5
X-GitHub-Login: i-am-logger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/lenovo-legion/app.nix | 23 +++++++++++++-------
 1 file changed, 15 insertions(+), 8 deletions(-)

diff --git a/pkgs/os-specific/linux/lenovo-legion/app.nix b/pkgs/os-specific/linux/lenovo-legion/app.nix
index 66212124e987..affd5ebb1845 100644
--- a/pkgs/os-specific/linux/lenovo-legion/app.nix
+++ b/pkgs/os-specific/linux/lenovo-legion/app.nix
@@ -1,14 +1,21 @@
-{ lib, fetchFromGitHub, xorg, libsForQt5, wrapQtAppsHook, python3 }:
+{
+  lib,
+  fetchFromGitHub,
+  xorg,
+  libsForQt5,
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
+    rev = "v${version}";
+    hash = "sha256-Tn94oW400XMwWde1G3OR7Eyrc0LVPAo9UA1daIChjVo=";
   };
 
   sourceRoot = "${src.name}/python/legion_linux";
@@ -28,8 +35,6 @@ python3.pkgs.buildPythonApplication rec {
   postPatch = ''
     substituteInPlace ./setup.cfg \
       --replace-fail "_VERSION" "${version}"
-    substituteInPlace ../../extra/service/fancurve-set \
-      --replace-fail "FOLDER=/etc/legion_linux/" "FOLDER=$out/share/legion_linux"
     substituteInPlace ./legion_linux/legion.py \
       --replace-fail "/etc/legion_linux" "$out/share/legion_linux"
     substituteInPlace ./legion_linux/legion_gui.desktop \
@@ -47,8 +52,10 @@ python3.pkgs.buildPythonApplication rec {
     homepage = "https://github.com/johnfanv2/LenovoLegionLinux";
     license = lib.licenses.gpl2Only;
     platforms = lib.platforms.linux;
-    maintainers = [ lib.maintainers.ulrikstrid ];
+    maintainers = with lib.maintainers; [
+      ulrikstrid
+      realsnick
+    ];
     mainProgram = "legion_gui";
   };
 }
-
