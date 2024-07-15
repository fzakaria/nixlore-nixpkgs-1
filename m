From: "Dan Callaghan" <dan.callaghan@morsemicro.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] networkd-notify: fix gobject-introspection typelib lookup
Date: Mon, 15 Jul 2024 07:13:20 +0000
Message-ID: <327285.patch.128e0642d007@nixpkgs.nixlore.dev>
In-Reply-To: <327285@nixpkgs.nixlore.dev>
References: <327285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327285/commits/128e0642d007fae94cc35c44adb849dd5c64e56c
X-GitHub-Login: danc86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Similar to PR #309377, PR #310514, etc. Use wrapGAppsNoGuiHook to let
gobject-introspection find the GLib typelib. Otherwise networkd-notify
crashes like this:

    Traceback (most recent call last):
      File "/nix/store/7rh628ajc4f0jlrwk3pnm43s7nk8pgg9-networkd-notify-unstable-2022-11-29/bin/.networkd-notify-wrapped", line 14, in <module>
        from gi.repository import GLib as glib
      File "/nix/store/0x1rkqvaiddldc1si8wjwphz7wbny269-python3.11-pygobject-3.48.2/lib/python3.11/site-packages/gi/importer.py", line 133, in create_module
        raise ImportError('cannot import name %s, '
    ImportError: cannot import name GLib, introspection typelib not found
---
 pkgs/tools/networking/networkd-notify/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/tools/networking/networkd-notify/default.nix b/pkgs/tools/networking/networkd-notify/default.nix
index 120bb8111f02..c3476dfa37dd 100644
--- a/pkgs/tools/networking/networkd-notify/default.nix
+++ b/pkgs/tools/networking/networkd-notify/default.nix
@@ -5,6 +5,7 @@
 , pygobject3
 , systemd
 , wirelesstools
+, wrapGAppsNoGuiHook
 }:
 
 buildPythonApplication rec {
@@ -20,6 +21,9 @@ buildPythonApplication rec {
     hash = "sha256-fanP1EWERT2Jy4OnMo8OMdR9flginYUgMw+XgmDve3o=";
   };
 
+  nativeBuildInputs = [
+    wrapGAppsNoGuiHook
+  ];
   propagatedBuildInputs = [
     dbus-python
     pygobject3
@@ -39,6 +43,13 @@ buildPythonApplication rec {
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
