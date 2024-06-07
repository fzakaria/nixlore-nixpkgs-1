From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pithos: cleanup propagations
Date: Fri, 07 Jun 2024 16:24:44 +0000
Message-ID: <318048.patch.e465b64108d4@nixpkgs.nixlore.dev>
In-Reply-To: <318048@nixpkgs.nixlore.dev>
References: <318048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318048/commits/e465b64108d4d3c9fd37fa6adc84fe981ddc67b8
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

add glib to not depend on propagation

https://www.github.com/pithos/pithos/blob/0c5ca80c67ed18d292827f7582e2a9c935d50bea/pithos/util.py#L21-L26
---
 pkgs/applications/audio/pithos/default.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/audio/pithos/default.nix b/pkgs/applications/audio/pithos/default.nix
index 933d17361459..dbcc99d7de56 100644
--- a/pkgs/applications/audio/pithos/default.nix
+++ b/pkgs/applications/audio/pithos/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchFromGitHub, meson, ninja, pkg-config, appstream-glib
+{ stdenv, lib, fetchFromGitHub, meson, ninja, pkg-config, appstream-glib, glib
 , wrapGAppsHook3, pythonPackages, gtk3, adwaita-icon-theme, gobject-introspection
 , libnotify, libsecret, gst_all_1 }:
 
@@ -20,15 +20,13 @@ pythonPackages.buildPythonApplication rec {
     patchShebangs meson_post_install.py
   '';
 
-  nativeBuildInputs = [ meson ninja pkg-config appstream-glib wrapGAppsHook3 ];
+  nativeBuildInputs = [ meson ninja pkg-config appstream-glib wrapGAppsHook3 gobject-introspection ];
 
-  propagatedNativeBuildInputs = [
-    gobject-introspection
-  ];
+  buildInputs = [ gtk3 libnotify libsecret glib ]
+    ++ (with gst_all_1; [ gstreamer gst-plugins-base gst-plugins-good gst-plugins-ugly gst-plugins-bad ]);
 
   propagatedBuildInputs =
-    [ gtk3 gobject-introspection libnotify libsecret adwaita-icon-theme ] ++
-    (with gst_all_1; [ gstreamer gst-plugins-base gst-plugins-good gst-plugins-ugly gst-plugins-bad ]) ++
+    [ adwaita-icon-theme ] ++
     (with pythonPackages; [ pygobject3 pylast ]);
 
   meta = with lib; {
