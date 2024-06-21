From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] switcheroo-control: add gtk wrapper
Date: Fri, 21 Jun 2024 21:23:46 +0000
Message-ID: <321597.patch.646872bc37db@nixpkgs.nixlore.dev>
In-Reply-To: <321597@nixpkgs.nixlore.dev>
References: <321597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321597/commits/646872bc37dbbb839984ca465815f0e76b77d6f7
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/switcheroo-control/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/os-specific/linux/switcheroo-control/default.nix b/pkgs/os-specific/linux/switcheroo-control/default.nix
index a6993af54910..e7fe3f810e07 100644
--- a/pkgs/os-specific/linux/switcheroo-control/default.nix
+++ b/pkgs/os-specific/linux/switcheroo-control/default.nix
@@ -7,6 +7,7 @@
 , pkg-config
 , glib
 , python3Packages
+, wrapGAppsNoGuiHook
 }:
 
 python3Packages.buildPythonApplication rec {
@@ -27,6 +28,7 @@ python3Packages.buildPythonApplication rec {
     ninja
     meson
     pkg-config
+    wrapGAppsNoGuiHook
   ];
 
   buildInputs = [
@@ -44,6 +46,12 @@ python3Packages.buildPythonApplication rec {
     "-Dhwdbdir=${placeholder "out"}/etc/udev/hwdb.d"
   ];
 
+  dontWrapGApps = true;
+
+  makeWrapperArgs = [
+    "\${gappsWrapperArgs[@]}"
+  ];
+
   meta = with lib; {
     description = "D-Bus service to check the availability of dual-GPU";
     mainProgram = "switcherooctl";
