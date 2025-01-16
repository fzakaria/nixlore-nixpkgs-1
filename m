From: "PerchunPak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vala-panel-appmenu: init at 25.04
Date: Thu, 16 Jan 2025 13:13:46 +0000
Message-ID: <374302.patch.154b0f290fa8@nixpkgs.nixlore.dev>
In-Reply-To: <374302@nixpkgs.nixlore.dev>
References: <374302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374302/commits/154b0f290fa8880bdc23e43145d5f7a17b623696
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/va/vala-panel-appmenu/package.nix | 137 ++++++++++++++++++
 .../proper-install-dirs.patch                 |  95 ++++++++++++
 2 files changed, 232 insertions(+)
 create mode 100644 pkgs/by-name/va/vala-panel-appmenu/package.nix
 create mode 100644 pkgs/by-name/va/vala-panel-appmenu/proper-install-dirs.patch

diff --git a/pkgs/by-name/va/vala-panel-appmenu/package.nix b/pkgs/by-name/va/vala-panel-appmenu/package.nix
new file mode 100644
index 000000000000..c67f08d296af
--- /dev/null
+++ b/pkgs/by-name/va/vala-panel-appmenu/package.nix
@@ -0,0 +1,137 @@
+# to prevent bloating this package, please choose what integration you want
+# to use manually, like this:
+#   vala-panel-appmenu.override { enableMate = true; }
+# the package compiles very quickly, so there is no sense to have every
+# single combination to be build by hydra
+{
+  lib,
+  budgie-desktop,
+  fetchFromGitLab,
+  glib,
+  gobject-introspection,
+  gtk3,
+  jdk,
+  libdbusmenu,
+  libwnck,
+  libxkbcommon,
+  mate,
+  meson,
+  ninja,
+  nix-update-script,
+  pkg-config,
+  stdenv,
+  stripJavaArchivesHook,
+  vala,
+  vala-panel-appmenu,
+  wrapGAppsHook3,
+  xfce,
+
+  enableXfce ? false,
+  enableBudgie ? false,
+  enableValapanel ? false, # NOTE: requires https://github.com/rilian-la-te/vala-panel which is not packaged
+  enableMate ? false,
+  enableJayatana ? false,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "vala-panel-appmenu";
+  version = "25.04";
+
+  src = fetchFromGitLab {
+    owner = "vala-panel-project";
+    repo = "vala-panel-appmenu";
+    tag = finalAttrs.version;
+    fetchSubmodules = true;
+    hash = "sha256-v5J3nwViNiSKRPdJr+lhNUdKaPG82fShPDlnmix5tlY=";
+  };
+
+  patches = [
+    # for some weird reason, upstream tries to install its content
+    # into library files that it uses. this is not allowed on linux
+    ./proper-install-dirs.patch
+  ];
+
+  nativeBuildInputs =
+    [
+      meson
+      ninja
+
+      pkg-config
+      vala
+      wrapGAppsHook3
+    ]
+    ++ lib.optionals enableXfce [
+      xfce.xfce4-panel
+      xfce.xfconf
+    ]
+    ++ lib.optional enableBudgie budgie-desktop
+    ++ lib.optional enableMate mate.mate-panel-with-applets
+    ++ lib.optionals enableJayatana [
+      jdk
+      stripJavaArchivesHook
+    ];
+
+  buildInputs =
+    [
+      glib
+      gobject-introspection
+      gtk3
+      libwnck
+    ]
+    ++ lib.optionals enableJayatana [
+      libdbusmenu
+      libxkbcommon
+    ];
+
+  mesonAutoFeatures = "auto";
+  mesonFlags = [
+    (lib.mesonEnable "xfce" enableXfce)
+    (lib.mesonEnable "budgie" enableBudgie)
+    (lib.mesonEnable "valapanel" enableValapanel)
+    (lib.mesonEnable "mate" enableMate)
+    (lib.mesonEnable "jayatana" enableJayatana)
+    (lib.mesonEnable "appmenu-gtk-module" true)
+    (lib.mesonOption "appmenu-gtk-module:gtk" "3")
+  ];
+
+  passthru = {
+    updateScript = nix-update-script { };
+
+    # this just generates all possible combinations for `enable*` flags
+    tests =
+      let
+        combinations =
+          n: items:
+          if n == 0 then
+            [ [ ] ]
+          else
+            builtins.concatMap (b: map (l: [ b ] ++ l) (combinations (n - 1) items)) items;
+        allArgs = combinations 4 [
+          true
+          false
+        ];
+      in
+      lib.listToAttrs (
+        lib.forEach allArgs (args: {
+          name = lib.foldl (acc: a: acc + lib.boolToString a + "-") "" args;
+          value = vala-panel-appmenu.override {
+            enableXfce = builtins.elemAt args 0;
+            enableBudgie = builtins.elemAt args 1;
+            enableValapanel = false;
+            enableMate = builtins.elemAt args 2;
+            enableJayatana = builtins.elemAt args 3;
+          };
+        })
+      );
+  };
+
+  meta = {
+    description = "Global Menu for Vala Panel/XFCE/Budgie/Mate";
+    homepage = "https://gitlab.com/vala-panel-project/vala-panel-appmenu";
+    license = lib.licenses.lgpl3;
+    maintainers = with lib.maintainers; [ perchun ];
+    platforms = lib.platforms.linux;
+    # needs https://github.com/rilian-la-te/vala-panel
+    broken = enableValapanel;
+  };
+})
diff --git a/pkgs/by-name/va/vala-panel-appmenu/proper-install-dirs.patch b/pkgs/by-name/va/vala-panel-appmenu/proper-install-dirs.patch
new file mode 100644
index 000000000000..6b93a8ad3fb6
--- /dev/null
+++ b/pkgs/by-name/va/vala-panel-appmenu/proper-install-dirs.patch
@@ -0,0 +1,95 @@
+diff --git a/applets/meson.build b/applets/meson.build
+index fd29a9f..56f89dd 100644
+--- a/applets/meson.build
++++ b/applets/meson.build
+@@ -4,7 +4,6 @@ if vala_panel_found
+     vpp = shared_module('appmenu', vp_sources, libres,
+                     dependencies: [appmenu_dep, vp],
+                     install: true,
+-                    install_dir: vp_applets_libdir
+                   )
+ endif
+ 
+@@ -14,7 +13,6 @@ if mate_found
+     mpp = shared_module('appmenu-mate', mp_sources, libres,
+                     dependencies: [appmenu_dep, mp],
+                     install: true,
+-                    install_dir: mate_applet_libdir
+                   )
+ endif
+ 
+@@ -24,7 +22,6 @@ if xfce_found
+     xpp = shared_module('appmenu-xfce', xp_sources, libres,
+                     dependencies: [appmenu_dep, xc,xp],
+                     install: true,
+-                    install_dir: xfce_applet_libdir
+                   )
+ endif
+ 
+@@ -34,6 +31,5 @@ if budgie_found
+     bpp = shared_module('appmenu-budgie', bp_sources, libres,
+                     dependencies: [appmenu_dep, bp],
+                     install: true,
+-                    install_dir: budgie_applet_libdir
+                   )
+ endif
+diff --git a/data/meson.build b/data/meson.build
+index fa3df0c..18470ad 100644
+--- a/data/meson.build
++++ b/data/meson.build
+@@ -3,7 +3,7 @@ cdata.set('CMAKE_INSTALL_FULL_LIBDIR', join_paths(prefix,get_option('libdir')))
+ cdata.set('CMAKE_INSTALL_FULL_DATAROOTDIR', join_paths(prefix,datadir))
+ 
+ if vala_panel_found
+-    vp_applets_datadir = vp.get_variable(pkgconfig:'applets_data')
++    vp_applets_datadir = get_option('datadir') / 'vala-panel' / 'applications'
+     desktop = vcs_tag(
+ 	    command : ['git','describe','--tags'],
+ 	    input: 'appmenu.plugin.desktop.in',
+@@ -19,7 +19,7 @@ if vala_panel_found
+ endif
+ 
+ if mate_found
+-    mate_applet_datadir = join_paths(mp.get_variable(pkgconfig:'prefix'),datadir,'mate-panel','applets')
++    mate_applet_datadir = get_option('datadir') / 'mate-panel' / 'applications'
+     mate_desktop = configure_file(input : 'appmenu-mate.plugin.desktop.in',
+                output : 'appmenu-mate.desktop.in',
+ 			   configuration : cdata)
+@@ -32,7 +32,7 @@ if mate_found
+ endif
+ 
+ if xfce_found
+-    xfce_applet_datadir = join_paths(xp.get_variable(pkgconfig:'prefix'),datadir,'xfce4','panel','plugins')
++    xfce_applet_datadir = get_option('datadir') / 'xfce' / 'panel' / 'plugins'
+     i18n.merge_file(
+       input: 'appmenu.desktop.in',
+       output: 'appmenu.desktop',
+@@ -46,7 +46,7 @@ if budgie_found
+       input: 'appmenu-budgie.desktop.in',
+       output: 'appmenu-budgie.plugin',
+       kwargs: desktop_kwargs,
+-      install_dir: budgie_applet_libdir
++      install_dir: get_option('datadir') / 'budgie-desktop' / 'plugins' / 'budgie-appmenu-plugin'
+     )
+ endif
+ 
+diff --git a/subprojects/appmenu-gtk-module/src/gtk-2.0/meson.build b/subprojects/appmenu-gtk-module/src/gtk-2.0/meson.build
+index 505d547..43e1714 100644
+--- a/subprojects/appmenu-gtk-module/src/gtk-2.0/meson.build
++++ b/subprojects/appmenu-gtk-module/src/gtk-2.0/meson.build
+@@ -3,5 +3,4 @@ gtk2_module = shared_module(
+     dependencies: gtk2_parser_dep,
+     c_args: '-Wno-deprecated-declarations',
+     install: true,
+-    install_dir: join_paths(gtk2.get_variable(pkgconfig:'libdir'),'gtk-2.0','modules')
+ )
+diff --git a/subprojects/appmenu-gtk-module/src/gtk-3.0/meson.build b/subprojects/appmenu-gtk-module/src/gtk-3.0/meson.build
+index dff3bf3..cb90daf 100644
+--- a/subprojects/appmenu-gtk-module/src/gtk-3.0/meson.build
++++ b/subprojects/appmenu-gtk-module/src/gtk-3.0/meson.build
+@@ -2,5 +2,4 @@ gtk3_module = shared_module(
+     'appmenu-gtk-module', module_sources,
+     dependencies: gtk3_parser_dep,
+     install: true,
+-    install_dir: join_paths(gtk3.get_variable(pkgconfig:'libdir'),'gtk-3.0','modules')
+ )
