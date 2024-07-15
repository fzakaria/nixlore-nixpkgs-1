From: "Dan Callaghan" <dan.callaghan@morsemicro.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 096/100] networkd-notify: fix gobject-introspection typelib lookup (#327285)
Date: Mon, 15 Jul 2024 13:39:54 +0000
Message-ID: <327372.patch.e168aafb52d1@nixpkgs.nixlore.dev>
In-Reply-To: <327372@nixpkgs.nixlore.dev>
References: <327372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327372/commits/e168aafb52d11d8b41d109d7eec0091b740b060e
X-GitHub-Login: mindstorms6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/tools/networking/networkd-notify/default.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/tools/networking/networkd-notify/default.nix b/pkgs/tools/networking/networkd-notify/default.nix
index 120bb8111f02..6671983e1e7d 100644
--- a/pkgs/tools/networking/networkd-notify/default.nix
+++ b/pkgs/tools/networking/networkd-notify/default.nix
@@ -5,6 +5,7 @@
 , pygobject3
 , systemd
 , wirelesstools
+, wrapGAppsNoGuiHook
 }:
 
 buildPythonApplication rec {
@@ -20,6 +21,10 @@ buildPythonApplication rec {
     hash = "sha256-fanP1EWERT2Jy4OnMo8OMdR9flginYUgMw+XgmDve3o=";
   };
 
+  nativeBuildInputs = [
+    wrapGAppsNoGuiHook
+  ];
+
   propagatedBuildInputs = [
     dbus-python
     pygobject3
@@ -39,6 +44,13 @@ buildPythonApplication rec {
     install -D -m0644 networkd-notify.desktop -t "$out/share/applications/"
   '';
 
+  # Let the Python wrapper add gappsWrapperArgs, to avoid two layers of wrapping.
+  dontWrapGApps = true;
+
+  preFixup = ''
+    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
+
   meta = with lib; {
     description = "Desktop notification integration for systemd-networkd";
     mainProgram = "networkd-notify";
