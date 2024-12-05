From: "Honnip" <me@honnip.page>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnomeExtensions.pano: 22 -> v23-alpha3
Date: Thu, 05 Dec 2024 12:46:49 +0000
Message-ID: <362067.patch.b4f192383168@nixpkgs.nixlore.dev>
In-Reply-To: <362067@nixpkgs.nixlore.dev>
References: <362067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362067/commits/b4f1923831686ff6c63eaaa8c8662edb54d76879
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b51666b2cc4e3cdc51c9bed4a0f07cf3b3d3e096)
---
 .../gnome/extensions/extensionOverrides.nix   | 20 +++++++++-----
 .../pano_at_elhan.io.patch                    | 27 -------------------
 2 files changed, 13 insertions(+), 34 deletions(-)
 delete mode 100644 pkgs/desktops/gnome/extensions/extensionOverridesPatches/pano_at_elhan.io.patch

diff --git a/pkgs/desktops/gnome/extensions/extensionOverrides.nix b/pkgs/desktops/gnome/extensions/extensionOverrides.nix
index e45aa28bd526..0ddd47c12e47 100644
--- a/pkgs/desktops/gnome/extensions/extensionOverrides.nix
+++ b/pkgs/desktops/gnome/extensions/extensionOverrides.nix
@@ -1,4 +1,5 @@
 { lib
+, fetchzip
 , ddcutil
 , easyeffects
 , gjs
@@ -112,13 +113,18 @@ super: lib.trivial.pipe super [
     ];
   }))
 
-  (patchExtension "pano@elhan.io" (old: {
-    patches = [
-      (substituteAll {
-        src = ./extensionOverridesPatches/pano_at_elhan.io.patch;
-        inherit gsound libgda;
-      })
-    ];
+  (patchExtension "pano@elhan.io" (final: prev: {
+    version = "v23-alpha3";
+    src = fetchzip {
+      url = "https://github.com/oae/gnome-shell-pano/releases/download/${final.version}/pano@elhan.io.zip";
+      hash = "sha256-LYpxsl/PC8hwz0ZdH5cDdSZPRmkniBPUCqHQxB4KNhc=";
+      stripRoot = false;
+    };
+    preInstall = ''
+      substituteInPlace extension.js \
+        --replace-fail "import Gda from 'gi://Gda?version>=5.0'" "imports.gi.GIRepository.Repository.prepend_search_path('${libgda}/lib/girepository-1.0'); const Gda = (await import('gi://Gda')).default" \
+        --replace-fail "import GSound from 'gi://GSound'" "imports.gi.GIRepository.Repository.prepend_search_path('${gsound}/lib/girepository-1.0'); const GSound = (await import('gi://GSound')).default"
+    '';
   }))
 
   (patchExtension "system-monitor@gnome-shell-extensions.gcampax.github.com" (old: {
diff --git a/pkgs/desktops/gnome/extensions/extensionOverridesPatches/pano_at_elhan.io.patch b/pkgs/desktops/gnome/extensions/extensionOverridesPatches/pano_at_elhan.io.patch
deleted file mode 100644
index d5b61dba99aa..000000000000
--- a/pkgs/desktops/gnome/extensions/extensionOverridesPatches/pano_at_elhan.io.patch
+++ /dev/null
@@ -1,27 +0,0 @@
-diff --git a/__nix-prepend-search-paths.js b/__nix-prepend-search-paths.js
-new file mode 100644
-index 0000000..bf3071b
---- /dev/null
-+++ b/__nix-prepend-search-paths.js
-@@ -0,0 +1,3 @@
-+import GIRepository from 'gi://GIRepository';
-+GIRepository.Repository.prepend_search_path('@gsound@/lib/girepository-1.0');
-+GIRepository.Repository.prepend_search_path('@libgda@/lib/girepository-1.0');
-diff --git a/extension.js b/extension.js
-index a3d6741..6a38850 100644
---- a/extension.js
-+++ b/extension.js
-@@ -1,3 +1,4 @@
-+import './__nix-prepend-search-paths.js';
- import Gio from 'gi://Gio';
- import GLib from 'gi://GLib';
- import Shell from 'gi://Shell';
-diff --git a/prefs.js b/prefs.js
-index 5dd94eb..634b2ef 100644
---- a/prefs.js
-+++ b/prefs.js
-@@ -1,3 +1,4 @@
-+import './__nix-prepend-search-paths.js';
- import Gdk from 'gi://Gdk';
- import Gtk from 'gi://Gtk';
- import { ExtensionPreferences } from 'resource:///org/gnome/Shell/Extensions/js/extensions/prefs.js';
