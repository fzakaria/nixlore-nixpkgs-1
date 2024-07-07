From: "Honnip" <me@honnip.page>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gnomeExtensions.tophat: update the patch
Date: Sun, 07 Jul 2024 12:56:51 +0000
Message-ID: <325257.patch.9d9385d8e4a4@nixpkgs.nixlore.dev>
In-Reply-To: <325257@nixpkgs.nixlore.dev>
References: <325257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325257/commits/9d9385d8e4a4f5afeae286e177ccf41672ef4131
X-GitHub-Login: honnip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tophat_at_fflewddur.github.io.patch       | 70 ++++++++++++++++---
 1 file changed, 61 insertions(+), 9 deletions(-)

diff --git a/pkgs/desktops/gnome/extensions/extensionOverridesPatches/tophat_at_fflewddur.github.io.patch b/pkgs/desktops/gnome/extensions/extensionOverridesPatches/tophat_at_fflewddur.github.io.patch
index 03b016cae249..b880d66150cf 100644
--- a/pkgs/desktops/gnome/extensions/extensionOverridesPatches/tophat_at_fflewddur.github.io.patch
+++ b/pkgs/desktops/gnome/extensions/extensionOverridesPatches/tophat_at_fflewddur.github.io.patch
@@ -1,13 +1,65 @@
-diff --git a/extension.js b/extension.js
-index 60396f8..b044872 100644
---- a/extension.js
-+++ b/extension.js
-@@ -20,6 +20,8 @@
+diff --git a/lib/cpu.js b/lib/cpu.js
+--- a/lib/cpu.js
++++ b/lib/cpu.js
+@@ -21,7 +21,8 @@ import Clutter from 'gi://Clutter';
+ import Gio from 'gi://Gio';
+ import GLib from 'gi://GLib';
+ import GObject from 'gi://GObject';
+-import GTop from 'gi://GTop';
++imports.gi.GIRepository.Repository.prepend_search_path('@gtop_path@');
++const {default: GTop} = await import('gi://GTop');
+ import St from 'gi://St';
+ 
+ import {gettext as _, ngettext} from 'resource:///org/gnome/shell/extensions/extension.js';
+diff --git a/lib/fs.js b/lib/fs.js
+--- a/lib/fs.js
++++ b/lib/fs.js
+@@ -21,7 +21,8 @@ import Clutter from 'gi://Clutter';
+ import Gio from 'gi://Gio';
+ import GLib from 'gi://GLib';
+ import GObject from 'gi://GObject';
+-import GTop from 'gi://GTop';
++imports.gi.GIRepository.Repository.prepend_search_path('@gtop_path@');
++const {default: GTop} = await import('gi://GTop');
+ import St from 'gi://St';
+ 
+ import * as Config from './config.js';
+diff --git a/lib/mem.js b/lib/mem.js
+--- a/lib/mem.js
++++ b/lib/mem.js
+@@ -21,7 +21,8 @@ import Clutter from 'gi://Clutter';
+ import Gio from 'gi://Gio';
+ import GLib from 'gi://GLib';
+ import GObject from 'gi://GObject';
+-import GTop from 'gi://GTop';
++imports.gi.GIRepository.Repository.prepend_search_path('@gtop_path@');
++const {default: GTop} = await import('gi://GTop');
+ import St from 'gi://St';
+ 
+ import {gettext as _, ngettext} from 'resource:///org/gnome/shell/extensions/extension.js';
+diff --git a/lib/net.js b/lib/net.js
+--- a/lib/net.js
++++ b/lib/net.js
+@@ -21,7 +21,8 @@ import Clutter from 'gi://Clutter';
+ import Gio from 'gi://Gio';
+ import GLib from 'gi://GLib';
+ import GObject from 'gi://GObject';
+-import GTop from 'gi://GTop';
++imports.gi.GIRepository.Repository.prepend_search_path('@gtop_path@');
++const {default: GTop} = await import('gi://GTop');
+ import St from 'gi://St';
  
- /* exported init, enable, disable */
+ import {gettext as _, ngettext} from 'resource:///org/gnome/shell/extensions/extension.js';
+diff --git a/lib/shared.js b/lib/shared.js
+--- a/lib/shared.js
++++ b/lib/shared.js
+@@ -18,7 +18,8 @@
+ // along with TopHat. If not, see <https://www.gnu.org/licenses/>.
  
+ import Gio from 'gi://Gio';
+-import GTop from 'gi://GTop';
 +imports.gi.GIRepository.Repository.prepend_search_path('@gtop_path@');
-+
- let depFailures = [];
- let missingLibs = [];
++const {default: GTop} = await import('gi://GTop');
+ import Clutter from 'gi://Clutter';
  
+ export const SECOND_AS_MICROSECONDS = 1000000;
