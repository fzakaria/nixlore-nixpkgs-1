From: "4JX" <4JX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.arcmenu: 44 -> 52
Date: Mon, 27 Nov 2023 18:26:32 +0000
Message-ID: <270142.c1828388542@nixpkgs.nixlore.dev>
In-Reply-To: <270142@nixpkgs.nixlore.dev>
References: <270142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270142#issuecomment-1828388542
X-GitHub-Login: 4JX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is a slightly cleaner method in [#269588 (comment)](https://github.com/NixOS/nixpkgs/pull/269588#issuecomment-1825981800)

Originally wanted to avoid the separate file method because it resulted in an even bigger patch file, though I guess creating the file could be moved to a derivation phase but that's still more involved than just having some duplicate setup code.

  Updated Diff
```diff
diff --git a/Makefile b/Makefile
index ffce4b9..12347b5 100644
--- a/Makefile
+++ b/Makefile
@@ -1,7 +1,7 @@
 # Basic Makefile
 
 UUID = arcmenu@arcmenu.com
-BASE_MODULES = COPYING extension.js keybinder.js metadata.json README.md stylesheet.css theming.js
+BASE_MODULES = COPYING extension.js keybinder.js metadata.json README.md stylesheet.css theming.js __nix-prepend-search-paths.js
 EXTRA_MODULES = appMenu.js arcmenuManager.js constants.js controller.js menuButton.js menuWidgets.js placeDisplay.js prefs.js prefsWidgets.js recentFilesManager.js search.js standaloneRunner.js utils.js
 
 TOLOCALIZE = $(EXTRA_MODULES) menulayouts/* settings/*
diff --git a/__nix-prepend-search-paths.js b/__nix-prepend-search-paths.js
new file mode 100644
index 0000000..2b37072
--- /dev/null
+++ b/__nix-prepend-search-paths.js
@@ -0,0 +1,3 @@
+import GIRepository from 'gi://GIRepository';
+GIRepository.Repository.prepend_search_path('@gmenu_path@');
\ No newline at end of file
diff --git a/menuWidgets.js b/menuWidgets.js
index 45d510a..881b1e2 100644
--- a/menuWidgets.js
+++ b/menuWidgets.js
@@ -1,9 +1,11 @@
+import './__nix-prepend-search-paths.js';
+
 import AccountsService from 'gi://AccountsService';
 import Atk from 'gi://Atk';
 import Clutter from 'gi://Clutter';
 import Gio from 'gi://Gio';
 import GLib from 'gi://GLib';
-import GMenu from 'gi://GMenu';
+const {default: GMenu} = await import('gi://GMenu');
 import GObject from 'gi://GObject';
 import Graphene from 'gi://Graphene';
 import Pango from 'gi://Pango';
diff --git a/menulayouts/baseMenuLayout.js b/menulayouts/baseMenuLayout.js
index bb27f39..a4f22f4 100644
--- a/menulayouts/baseMenuLayout.js
+++ b/menulayouts/baseMenuLayout.js
@@ -1,7 +1,9 @@
+import '../__nix-prepend-search-paths.js';
+
 import Clutter from 'gi://Clutter';
 import Gio from 'gi://Gio';
 import GLib from 'gi://GLib';
-import GMenu from 'gi://GMenu';
+const {default: GMenu} = await import('gi://GMenu');
 import GObject from 'gi://GObject';
 import Shell from 'gi://Shell';
 import St from 'gi://St';
```
Also my first time dealing with dynamic imports, but after some googling it would seem that the altered import statements need to stay regardless (?).
