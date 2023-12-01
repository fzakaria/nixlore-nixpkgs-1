From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] plasma-hud: fix runtime errors
Date: Fri, 01 Dec 2023 16:31:57 +0000
Message-ID: <271479.patch.1b9da8a9e2aa@nixpkgs.nixlore.dev>
In-Reply-To: <271479@nixpkgs.nixlore.dev>
References: <271479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271479/commits/1b9da8a9e2aae1c3fff56f0f5d315799f3bf3f6e
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/plasma-hud/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/misc/plasma-hud/default.nix b/pkgs/misc/plasma-hud/default.nix
index c0cf771da849..87f112e152fb 100644
--- a/pkgs/misc/plasma-hud/default.nix
+++ b/pkgs/misc/plasma-hud/default.nix
@@ -1,4 +1,4 @@
-{ lib, python3, fetchFromGitHub, rofi, gobject-introspection }:
+{ wrapGAppsHook, lib, python3, fetchFromGitHub, rofi, gobject-introspection }:
 
 python3.pkgs.buildPythonApplication rec{
   pname = "plasma-hud";
@@ -11,13 +11,17 @@ python3.pkgs.buildPythonApplication rec{
     sha256 = "19vlc156jfdamw7q1pc78fmlf0h3sff5ar3di9j316vbb60js16l";
   };
 
+  nativeBuildInputs = [
+    gobject-introspection
+    wrapGAppsHook
+  ];
+
   propagatedBuildInputs = with python3.pkgs; [
     rofi
     dbus-python
+    pygobject3
     setproctitle
     xlib
-    pygobject3
-    gobject-introspection
   ];
   format = "other";
   postPatch = ''
