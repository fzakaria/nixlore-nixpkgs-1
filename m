From: "Lucas Hazel" <lucas@hazel.id.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Update tophat_at_fflewddur.github.io.patch
Date: Mon, 13 Nov 2023 07:37:33 +0000
Message-ID: <267160.patch.d877ac72374e@nixpkgs.nixlore.dev>
In-Reply-To: <267160@nixpkgs.nixlore.dev>
References: <267160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267160/commits/d877ac72374e70cc0b0db18519a23f1ee4c45543
X-GitHub-Login: lugeha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

more gtop path patches
---
 .../tophat_at_fflewddur.github.io.patch       | 34 ++++++++++++++++---
 1 file changed, 30 insertions(+), 4 deletions(-)

diff --git a/pkgs/desktops/gnome/extensions/extensionOverridesPatches/tophat_at_fflewddur.github.io.patch b/pkgs/desktops/gnome/extensions/extensionOverridesPatches/tophat_at_fflewddur.github.io.patch
index 03b016cae249..a74645d6de38 100644
--- a/pkgs/desktops/gnome/extensions/extensionOverridesPatches/tophat_at_fflewddur.github.io.patch
+++ b/pkgs/desktops/gnome/extensions/extensionOverridesPatches/tophat_at_fflewddur.github.io.patch
@@ -1,7 +1,7 @@
-diff --git a/extension.js b/extension.js
-index 60396f8..b044872 100644
---- a/extension.js
-+++ b/extension.js
+diff --git a/tophat@fflewddur.github.io/extension.js b/tophat@fflewddur.github.io/extension.js
+index 400a4cd..25b4456 100644
+--- a/tophat@fflewddur.github.io/extension.js
++++ b/tophat@fflewddur.github.io/extension.js
 @@ -20,6 +20,8 @@
  
  /* exported init, enable, disable */
@@ -11,3 +11,29 @@ index 60396f8..b044872 100644
  let depFailures = [];
  let missingLibs = [];
  
+diff --git a/tophat@fflewddur.github.io/lib/shared.js b/tophat@fflewddur.github.io/lib/shared.js
+index 0f19efa..a3f6e02 100644
+--- a/tophat@fflewddur.github.io/lib/shared.js
++++ b/tophat@fflewddur.github.io/lib/shared.js
+@@ -21,6 +21,8 @@
+ /* exported getProcessList, getProcessName, bytesToHumanString, getPartitions */
+ /* exported roundMax */
+ 
++imports.gi.GIRepository.Repository.prepend_search_path('@gtop_path@');
++
+ const {Gio, GTop} = imports.gi;
+ const ExtensionUtils = imports.misc.extensionUtils;
+ const Me = ExtensionUtils.getCurrentExtension();
+diff --git a/tophat@fflewddur.github.io/prefs.js b/tophat@fflewddur.github.io/prefs.js
+index 4775e18..856545e 100644
+--- a/tophat@fflewddur.github.io/prefs.js
++++ b/tophat@fflewddur.github.io/prefs.js
+@@ -19,6 +19,8 @@
+ 
+ /* exported init, fillPreferencesWindow, buildPrefsWidget */
+ 
++imports.gi.GIRepository.Repository.prepend_search_path('@gtop_path@');
++
+ const {Gdk, Gio, Gtk} = imports.gi;
+ const gtkVersion = Gtk.get_major_version();
+ const ExtensionUtils = imports.misc.extensionUtils;
