From: "Majiir Paktu" <majiir@nabaal.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] (WIP) streamdeck-ui: patch fc-list path
Date: Mon, 20 Nov 2023 01:42:55 +0000
Message-ID: <268616.patch.8e9a2c601c8d@nixpkgs.nixlore.dev>
In-Reply-To: <268616@nixpkgs.nixlore.dev>
References: <268616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268616/commits/8e9a2c601c8ddb7551320addfdc56d99ef047faa
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This currently doesn't work in testing.
---
 .../applications/misc/streamdeck-ui/default.nix |  8 ++++++++
 .../misc/streamdeck-ui/fix-fc-list.patch        | 17 +++++++++++++++++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/applications/misc/streamdeck-ui/fix-fc-list.patch

diff --git a/pkgs/applications/misc/streamdeck-ui/default.nix b/pkgs/applications/misc/streamdeck-ui/default.nix
index 6c6075bd32c3..873a87ca4ae6 100644
--- a/pkgs/applications/misc/streamdeck-ui/default.nix
+++ b/pkgs/applications/misc/streamdeck-ui/default.nix
@@ -1,12 +1,14 @@
 { lib
 , python3Packages
 , fetchFromGitHub
+, substituteAll
 , copyDesktopItems
 , writeText
 , makeDesktopItem
 , wrapGAppsHook
 , xvfb-run
 , qt6
+, fontconfig
 }:
 
 python3Packages.buildPythonApplication rec {
@@ -23,6 +25,12 @@ python3Packages.buildPythonApplication rec {
   patches = [
     # nixpkgs has a newer pillow version
     ./update-pillow.patch
+
+    # fix path to fc-list
+    (substituteAll {
+      src = ./fix-fc-list.patch;
+      fclist = "${fontconfig}/bin/fc-list";
+    })
   ];
 
   desktopItems = let
diff --git a/pkgs/applications/misc/streamdeck-ui/fix-fc-list.patch b/pkgs/applications/misc/streamdeck-ui/fix-fc-list.patch
new file mode 100644
index 000000000000..da92b7e18095
--- /dev/null
+++ b/pkgs/applications/misc/streamdeck-ui/fix-fc-list.patch
@@ -0,0 +1,17 @@
+diff --git a/streamdeck_ui/fonts.py b/streamdeck_ui/fonts.py
+index 89c7ae8..af720ea 100644
+--- a/streamdeck_ui/fonts.py
++++ b/streamdeck_ui/fonts.py
+@@ -34,11 +34,7 @@ def get_system_fonts():
+     fonts_dict = {}
+     try:
+         fclist_locations = [
+-            "/usr/bin/fc-list",
+-            "/usr/sbin/fc-list",
+-            "/bin/fc-list",
+-            "/usr/local/sbin/fc-list",
+-            "/usr/local/bin/fc-list",
++            "@fclist@",
+         ]
+         fclist_path = None
+         for file_path in fclist_locations:
