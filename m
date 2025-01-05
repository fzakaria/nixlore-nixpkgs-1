From: "Honnip" <me@honnip.page>
To: nixpkgs@nixlore.dev
Subject: [PATCH 078/100] gnomeExtensions.tophat: fix build
Date: Sun, 05 Jan 2025 14:48:32 +0000
Message-ID: <371146.patch.3fc4e4fc565c@nixpkgs.nixlore.dev>
In-Reply-To: <371146@nixpkgs.nixlore.dev>
References: <371146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371146/commits/3fc4e4fc565ca178cdc51ca642bf8485787fc84b
X-GitHub-Login: yechielw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As of version 16, libgtop and clutter is not required.
---
 .../gnome/extensions/extensionOverrides.nix   |  9 ---
 .../tophat_at_fflewddur.github.io.patch       | 65 -------------------
 2 files changed, 74 deletions(-)
 delete mode 100644 pkgs/desktops/gnome/extensions/extensionOverridesPatches/tophat_at_fflewddur.github.io.patch

diff --git a/pkgs/desktops/gnome/extensions/extensionOverrides.nix b/pkgs/desktops/gnome/extensions/extensionOverrides.nix
index 0ddd47c12e47..30fef8c4e238 100644
--- a/pkgs/desktops/gnome/extensions/extensionOverrides.nix
+++ b/pkgs/desktops/gnome/extensions/extensionOverrides.nix
@@ -146,15 +146,6 @@ super: lib.trivial.pipe super [
     meta.maintainers = with lib.maintainers; [ andersk ];
   }))
 
-  (patchExtension "tophat@fflewddur.github.io" (old: {
-    patches = [
-      (substituteAll {
-        src = ./extensionOverridesPatches/tophat_at_fflewddur.github.io.patch;
-        gtop_path = "${libgtop}/lib/girepository-1.0";
-      })
-    ];
-  }))
-
   (patchExtension "Vitals@CoreCoding.com" (old: {
     patches = [
       (substituteAll {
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
