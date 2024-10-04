From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] pulseaudio: internalize darwin dependencies
Date: Fri, 04 Oct 2024 02:18:09 +0000
Message-ID: <346301.patch.41d60c4c9fc5@nixpkgs.nixlore.dev>
In-Reply-To: <346301@nixpkgs.nixlore.dev>
References: <346301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346301/commits/41d60c4c9fc583953ea6b1638188748016e61e38
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Further, rename patch.
---
 ...d-option-for-installation-sysconfdir.patch | 93 +++++++++++++++++++
 ...d-option-for-installation-sysconfdir.patch | 93 -------------------
 pkgs/servers/pulseaudio/default.nix           |  7 +-
 pkgs/top-level/all-packages.nix               |  4 +-
 4 files changed, 99 insertions(+), 98 deletions(-)
 create mode 100644 pkgs/servers/pulseaudio/0000-add-option-for-installation-sysconfdir.patch
 delete mode 100644 pkgs/servers/pulseaudio/add-option-for-installation-sysconfdir.patch

diff --git a/pkgs/servers/pulseaudio/0000-add-option-for-installation-sysconfdir.patch b/pkgs/servers/pulseaudio/0000-add-option-for-installation-sysconfdir.patch
new file mode 100644
index 000000000000..920c2593d285
--- /dev/null
+++ b/pkgs/servers/pulseaudio/0000-add-option-for-installation-sysconfdir.patch
@@ -0,0 +1,93 @@
+--- a/meson.build
++++ b/meson.build
+@@ -67,6 +67,11 @@ datadir = join_paths(prefix, get_option('datadir'))
+ localedir = join_paths(prefix, get_option('localedir'))
+ localstatedir = join_paths(prefix, get_option('localstatedir'))
+ sysconfdir = join_paths(prefix, get_option('sysconfdir'))
++if get_option('sysconfdir_install') != ''
++  sysconfdir_install = join_paths(get_option('prefix'), get_option('sysconfdir_install'))
++else
++  sysconfdir_install = sysconfdir
++endif
+ privlibdir = join_paths(libdir, 'pulseaudio')
+ 
+ if host_machine.system() == 'windows'
+@@ -82,6 +87,11 @@ endif
+ pkgconfigdir = join_paths(libdir, 'pkgconfig')
+ pulselibexecdir = join_paths(libexecdir, 'pulse')
+ pulsesysconfdir = join_paths(sysconfdir, 'pulse')
++if get_option('sysconfdir_install') != ''
++  pulsesysconfdir_install = join_paths(get_option('prefix'),  get_option('sysconfdir_install'), 'pulse')
++else
++  pulsesysconfdir_install = pulsesysconfdir
++endif
+ 
+ modlibexecdir = get_option('modlibexecdir')
+ if modlibexecdir == ''
+--- a/meson_options.txt
++++ b/meson_options.txt
+@@ -72,6 +72,9 @@ option('bashcompletiondir',
+ option('zshcompletiondir',
+        type : 'string',
+        description : 'Directory for zsh completion scripts ["no" disables]')
++option('sysconfdir_install',
++       type: 'string', value: '',
++       description: 'sysconfdir to use during installation')
+ 
+ # Optional features
+ 
+--- a/src/daemon/meson.build
++++ b/src/daemon/meson.build
+@@ -52,7 +52,7 @@ if x11_dep.found()
+     output : '00-pulseaudio-x11',
+     configuration : conf,
+     install : true,
+-    install_dir : join_paths(sysconfdir, 'xdg', 'Xwayland-session.d'),
++    install_dir : join_paths(sysconfdir_install, 'xdg', 'Xwayland-session.d'),
+   )
+ 
+   desktop_file = i18n.merge_file(
+@@ -61,7 +61,7 @@ if x11_dep.found()
+     po_dir : po_dir,
+     type : 'desktop',
+     install : true,
+-    install_dir : join_paths(sysconfdir, 'xdg', 'autostart'),
++    install_dir : join_paths(sysconfdir_install, 'xdg', 'autostart'),
+   )
+ 
+   desktop_utils = find_program('desktop-file-validate', required: false)
+@@ -93,7 +93,7 @@ custom_target('daemon.conf',
+   command : [m4, '@INPUT@'],
+   build_by_default : true,
+   install : true,
+-  install_dir : pulsesysconfdir,
++  install_dir : pulsesysconfdir_install,
+ )
+ 
+ default_conf = configuration_data()
+@@ -117,7 +117,7 @@ custom_target('default.pa',
+   command : [m4, '@INPUT@'],
+   build_by_default : true,
+   install : true,
+-  install_dir : pulsesysconfdir,
++  install_dir : pulsesysconfdir_install,
+ )
+ 
+ system_conf = configuration_data()
+@@ -136,6 +136,6 @@ custom_target('system.pa',
+   command : [m4, '@INPUT@'],
+   build_by_default : true,
+   install : true,
+-  install_dir : pulsesysconfdir,
++  install_dir : pulsesysconfdir_install,
+ )
+ 
+--- a/src/pulse/meson.build
++++ b/src/pulse/meson.build
+@@ -134,5 +134,5 @@ client_conf_file = configure_file(
+   input : 'client.conf.in',
+   output : 'client.conf',
+   configuration : client_conf,
+-  install_dir : pulsesysconfdir,
++  install_dir : pulsesysconfdir_install,
+ )
diff --git a/pkgs/servers/pulseaudio/add-option-for-installation-sysconfdir.patch b/pkgs/servers/pulseaudio/add-option-for-installation-sysconfdir.patch
deleted file mode 100644
index 920c2593d285..000000000000
--- a/pkgs/servers/pulseaudio/add-option-for-installation-sysconfdir.patch
+++ /dev/null
@@ -1,93 +0,0 @@
---- a/meson.build
-+++ b/meson.build
-@@ -67,6 +67,11 @@ datadir = join_paths(prefix, get_option('datadir'))
- localedir = join_paths(prefix, get_option('localedir'))
- localstatedir = join_paths(prefix, get_option('localstatedir'))
- sysconfdir = join_paths(prefix, get_option('sysconfdir'))
-+if get_option('sysconfdir_install') != ''
-+  sysconfdir_install = join_paths(get_option('prefix'), get_option('sysconfdir_install'))
-+else
-+  sysconfdir_install = sysconfdir
-+endif
- privlibdir = join_paths(libdir, 'pulseaudio')
- 
- if host_machine.system() == 'windows'
-@@ -82,6 +87,11 @@ endif
- pkgconfigdir = join_paths(libdir, 'pkgconfig')
- pulselibexecdir = join_paths(libexecdir, 'pulse')
- pulsesysconfdir = join_paths(sysconfdir, 'pulse')
-+if get_option('sysconfdir_install') != ''
-+  pulsesysconfdir_install = join_paths(get_option('prefix'),  get_option('sysconfdir_install'), 'pulse')
-+else
-+  pulsesysconfdir_install = pulsesysconfdir
-+endif
- 
- modlibexecdir = get_option('modlibexecdir')
- if modlibexecdir == ''
---- a/meson_options.txt
-+++ b/meson_options.txt
-@@ -72,6 +72,9 @@ option('bashcompletiondir',
- option('zshcompletiondir',
-        type : 'string',
-        description : 'Directory for zsh completion scripts ["no" disables]')
-+option('sysconfdir_install',
-+       type: 'string', value: '',
-+       description: 'sysconfdir to use during installation')
- 
- # Optional features
- 
---- a/src/daemon/meson.build
-+++ b/src/daemon/meson.build
-@@ -52,7 +52,7 @@ if x11_dep.found()
-     output : '00-pulseaudio-x11',
-     configuration : conf,
-     install : true,
--    install_dir : join_paths(sysconfdir, 'xdg', 'Xwayland-session.d'),
-+    install_dir : join_paths(sysconfdir_install, 'xdg', 'Xwayland-session.d'),
-   )
- 
-   desktop_file = i18n.merge_file(
-@@ -61,7 +61,7 @@ if x11_dep.found()
-     po_dir : po_dir,
-     type : 'desktop',
-     install : true,
--    install_dir : join_paths(sysconfdir, 'xdg', 'autostart'),
-+    install_dir : join_paths(sysconfdir_install, 'xdg', 'autostart'),
-   )
- 
-   desktop_utils = find_program('desktop-file-validate', required: false)
-@@ -93,7 +93,7 @@ custom_target('daemon.conf',
-   command : [m4, '@INPUT@'],
-   build_by_default : true,
-   install : true,
--  install_dir : pulsesysconfdir,
-+  install_dir : pulsesysconfdir_install,
- )
- 
- default_conf = configuration_data()
-@@ -117,7 +117,7 @@ custom_target('default.pa',
-   command : [m4, '@INPUT@'],
-   build_by_default : true,
-   install : true,
--  install_dir : pulsesysconfdir,
-+  install_dir : pulsesysconfdir_install,
- )
- 
- system_conf = configuration_data()
-@@ -136,6 +136,6 @@ custom_target('system.pa',
-   command : [m4, '@INPUT@'],
-   build_by_default : true,
-   install : true,
--  install_dir : pulsesysconfdir,
-+  install_dir : pulsesysconfdir_install,
- )
- 
---- a/src/pulse/meson.build
-+++ b/src/pulse/meson.build
-@@ -134,5 +134,5 @@ client_conf_file = configure_file(
-   input : 'client.conf.in',
-   output : 'client.conf',
-   configuration : client_conf,
--  install_dir : pulsesysconfdir,
-+  install_dir : pulsesysconfdir_install,
- )
diff --git a/pkgs/servers/pulseaudio/default.nix b/pkgs/servers/pulseaudio/default.nix
index 44f89234ec6d..0df2e1630620 100644
--- a/pkgs/servers/pulseaudio/default.nix
+++ b/pkgs/servers/pulseaudio/default.nix
@@ -34,9 +34,12 @@
 , # Whether to build only the library.
   libOnly ? false
 
-, AudioUnit, Cocoa, CoreServices, CoreAudio
+, darwin
 }:
 
+let
+  inherit (darwin.apple_sdk.frameworks) CoreServices AudioUnit Cocoa CoreAudio;
+in
 stdenv.mkDerivation rec {
   pname = "${lib.optionalString libOnly "lib"}pulseaudio";
   version = "17.0";
@@ -49,7 +52,7 @@ stdenv.mkDerivation rec {
   patches = [
     # Install sysconfdir files inside of the nix store,
     # but use a conventional runtime sysconfdir outside the store
-    ./add-option-for-installation-sysconfdir.patch
+    ./0000-add-option-for-installation-sysconfdir.patch
 
     # Fix crashes with some UCM devices
     # See https://gitlab.archlinux.org/archlinux/packaging/packages/pulseaudio/-/issues/4
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8198b782e9a9..ef8cec3812bc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24766,9 +24766,7 @@ with pkgs;
 
   hsphfpd = callPackage ../servers/pulseaudio/hsphfpd.nix { };
 
-  pulseaudio = callPackage ../servers/pulseaudio {
-    inherit (darwin.apple_sdk.frameworks) CoreServices AudioUnit Cocoa CoreAudio;
-  };
+  pulseaudio = callPackage ../servers/pulseaudio { };
 
   qpaeq = libsForQt5.callPackage ../servers/pulseaudio/qpaeq.nix { };
 
