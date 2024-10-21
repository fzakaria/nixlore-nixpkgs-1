From: "Honnip" <me@honnip.page>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gnomeExtensions.tophat: fix importing clutter
Date: Mon, 21 Oct 2024 06:08:34 +0000
Message-ID: <350152.patch.cde20c4f8f7c@nixpkgs.nixlore.dev>
In-Reply-To: <350152@nixpkgs.nixlore.dev>
References: <350152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350152/commits/cde20c4f8f7c8f1cac14ca091413c54fed0f0ec3
X-GitHub-Login: honnip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gnome/extensions/extensionOverrides.nix   | 14 ++--
 .../tophat_at_fflewddur.github.io.patch       | 65 -------------------
 2 files changed, 8 insertions(+), 71 deletions(-)
 delete mode 100644 pkgs/desktops/gnome/extensions/extensionOverridesPatches/tophat_at_fflewddur.github.io.patch

diff --git a/pkgs/desktops/gnome/extensions/extensionOverrides.nix b/pkgs/desktops/gnome/extensions/extensionOverrides.nix
index ca96a3831325..5da26969bf3e 100644
--- a/pkgs/desktops/gnome/extensions/extensionOverrides.nix
+++ b/pkgs/desktops/gnome/extensions/extensionOverrides.nix
@@ -22,6 +22,7 @@
 , vte
 , wrapGAppsHook3
 , xdg-utils
+, mutter
 }:
 let
   # Helper method to reduce redundancy
@@ -141,12 +142,13 @@ super: lib.trivial.pipe super [
   }))
 
   (patchExtension "tophat@fflewddur.github.io" (old: {
-    patches = [
-      (substituteAll {
-        src = ./extensionOverridesPatches/tophat_at_fflewddur.github.io.patch;
-        gtop_path = "${libgtop}/lib/girepository-1.0";
-      })
-    ];
+    postPatch = ''
+      for js in lib/*.js; do
+        substituteInPlace $js \
+          --replace-quiet "import GTop from 'gi://GTop'" "imports.gi.GIRepository.Repository.prepend_search_path('${libgtop}/lib/girepository-1.0'); const GTop = (await import('gi://GTop')).default" \
+          --replace-quiet "import Clutter from 'gi://Clutter'" "imports.gi.GIRepository.Repository.prepend_search_path('${mutter.passthru.libdir}'); const Clutter = (await import('gi://Clutter')).default";
+      done
+    '';
   }))
 
   (patchExtension "Vitals@CoreCoding.com" (old: {
diff --git a/pkgs/desktops/gnome/extensions/extensionOverridesPatches/tophat_at_fflewddur.github.io.patch b/pkgs/desktops/gnome/extensions/extensionOverridesPatches/tophat_at_fflewddur.github.io.patch
deleted file mode 100644
index b880d66150cf..000000000000
--- a/pkgs/desktops/gnome/extensions/extensionOverridesPatches/tophat_at_fflewddur.github.io.patch
+++ /dev/null
@@ -1,65 +0,0 @@
-diff --git a/lib/cpu.js b/lib/cpu.js
---- a/lib/cpu.js
-+++ b/lib/cpu.js
-@@ -21,7 +21,8 @@ import Clutter from 'gi://Clutter';
- import Gio from 'gi://Gio';
- import GLib from 'gi://GLib';
- import GObject from 'gi://GObject';
--import GTop from 'gi://GTop';
-+imports.gi.GIRepository.Repository.prepend_search_path('@gtop_path@');
-+const {default: GTop} = await import('gi://GTop');
- import St from 'gi://St';
- 
- import {gettext as _, ngettext} from 'resource:///org/gnome/shell/extensions/extension.js';
-diff --git a/lib/fs.js b/lib/fs.js
---- a/lib/fs.js
-+++ b/lib/fs.js
-@@ -21,7 +21,8 @@ import Clutter from 'gi://Clutter';
- import Gio from 'gi://Gio';
- import GLib from 'gi://GLib';
- import GObject from 'gi://GObject';
--import GTop from 'gi://GTop';
-+imports.gi.GIRepository.Repository.prepend_search_path('@gtop_path@');
-+const {default: GTop} = await import('gi://GTop');
- import St from 'gi://St';
- 
- import * as Config from './config.js';
-diff --git a/lib/mem.js b/lib/mem.js
---- a/lib/mem.js
-+++ b/lib/mem.js
-@@ -21,7 +21,8 @@ import Clutter from 'gi://Clutter';
- import Gio from 'gi://Gio';
- import GLib from 'gi://GLib';
- import GObject from 'gi://GObject';
--import GTop from 'gi://GTop';
-+imports.gi.GIRepository.Repository.prepend_search_path('@gtop_path@');
-+const {default: GTop} = await import('gi://GTop');
- import St from 'gi://St';
- 
- import {gettext as _, ngettext} from 'resource:///org/gnome/shell/extensions/extension.js';
-diff --git a/lib/net.js b/lib/net.js
---- a/lib/net.js
-+++ b/lib/net.js
-@@ -21,7 +21,8 @@ import Clutter from 'gi://Clutter';
- import Gio from 'gi://Gio';
- import GLib from 'gi://GLib';
- import GObject from 'gi://GObject';
--import GTop from 'gi://GTop';
-+imports.gi.GIRepository.Repository.prepend_search_path('@gtop_path@');
-+const {default: GTop} = await import('gi://GTop');
- import St from 'gi://St';
- 
- import {gettext as _, ngettext} from 'resource:///org/gnome/shell/extensions/extension.js';
-diff --git a/lib/shared.js b/lib/shared.js
---- a/lib/shared.js
-+++ b/lib/shared.js
-@@ -18,7 +18,8 @@
- // along with TopHat. If not, see <https://www.gnu.org/licenses/>.
- 
- import Gio from 'gi://Gio';
--import GTop from 'gi://GTop';
-+imports.gi.GIRepository.Repository.prepend_search_path('@gtop_path@');
-+const {default: GTop} = await import('gi://GTop');
- import Clutter from 'gi://Clutter';
- 
- export const SECOND_AS_MICROSECONDS = 1000000;
