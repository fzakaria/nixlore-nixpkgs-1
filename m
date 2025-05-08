From: "Sapphire" <imsapphire0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libinput: load quirks from /run/current-system/sw/share/libinput
Date: Thu, 08 May 2025 23:35:10 +0000
Message-ID: <405409.patch.e8b59701e0ad@nixpkgs.nixlore.dev>
In-Reply-To: <405409@nixpkgs.nixlore.dev>
References: <405409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405409/commits/e8b59701e0ad481f791c4579a1122ba4b434d4a1
X-GitHub-Login: ImSapphire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/libinput.nix  |  5 ++-
 .../Allow-changing-quirks-directory.diff      | 43 +++++++++++++++++++
 .../libraries/libinput/default.nix            |  2 +
 3 files changed, 49 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/libraries/libinput/Allow-changing-quirks-directory.diff

diff --git a/nixos/modules/services/hardware/libinput.nix b/nixos/modules/services/hardware/libinput.nix
index 47f5a8db327a..e02ea5392a97 100644
--- a/nixos/modules/services/hardware/libinput.nix
+++ b/nixos/modules/services/hardware/libinput.nix
@@ -435,7 +435,10 @@ in
 
     services.xserver.modules = [ pkgs.xorg.xf86inputlibinput ];
 
-    environment.systemPackages = [ pkgs.xorg.xf86inputlibinput ];
+    environment.systemPackages = [
+      pkgs.xorg.xf86inputlibinput
+      pkgs.libinput.out
+    ];
 
     environment.etc =
       let
diff --git a/pkgs/development/libraries/libinput/Allow-changing-quirks-directory.diff b/pkgs/development/libraries/libinput/Allow-changing-quirks-directory.diff
new file mode 100644
index 000000000000..151b77ae2944
--- /dev/null
+++ b/pkgs/development/libraries/libinput/Allow-changing-quirks-directory.diff
@@ -0,0 +1,43 @@
+diff --git a/meson.build b/meson.build
+index 68fb91ee..f12f96c4 100644
+--- a/meson.build
++++ b/meson.build
+@@ -25,6 +25,11 @@ endif
+ dir_udev_callouts = dir_udev
+ dir_udev_rules    = dir_udev / 'rules.d'
+ 
++dir_quirks = get_option('quirks-dir')
++if dir_quirks == ''
++	dir_quirks = dir_data
++endif
++
+ # Collection of man pages, we'll append to that
+ src_man = files()
+ 
+@@ -335,9 +340,9 @@ libfilter = static_library('filter', src_libfilter,
+ dep_libfilter = declare_dependency(link_with : libfilter)
+ 
+ ############ libquirks.a #############
+-libinput_data_path = dir_data
++libinput_data_path = dir_quirks
+ libinput_data_override_path = dir_overrides / 'local-overrides.quirks'
+-config_h.set_quoted('LIBINPUT_QUIRKS_DIR', dir_data)
++config_h.set_quoted('LIBINPUT_QUIRKS_DIR', dir_quirks)
+ config_h.set_quoted('LIBINPUT_QUIRKS_OVERRIDE_FILE', libinput_data_override_path)
+ 
+ config_h.set_quoted('LIBINPUT_QUIRKS_SRCDIR', dir_src_quirks)
+diff --git a/meson_options.txt b/meson_options.txt
+index 047647f7..7d4c0d7d 100644
+--- a/meson_options.txt
++++ b/meson_options.txt
+@@ -2,6 +2,10 @@ option('udev-dir',
+        type: 'string',
+        value: '',
+        description: 'udev base directory [default=$prefix/lib/udev]')
++option('quirks-dir',
++       type: 'string',
++       value: '',
++       description: 'directory to load quirks from [default=$prefix/$datadir/libinput]')
+ option('epoll-dir',
+        type: 'string',
+        value: '',
diff --git a/pkgs/development/libraries/libinput/default.nix b/pkgs/development/libraries/libinput/default.nix
index 65d896214017..dcd51136e17c 100644
--- a/pkgs/development/libraries/libinput/default.nix
+++ b/pkgs/development/libraries/libinput/default.nix
@@ -66,6 +66,7 @@ stdenv.mkDerivation rec {
   };
 
   patches = [
+    ./Allow-changing-quirks-directory.diff
     ./udev-absolute-path.patch
   ];
 
@@ -116,6 +117,7 @@ stdenv.mkDerivation rec {
     (mkFlag documentationSupport "documentation")
     (mkFlag eventGUISupport "debug-gui")
     (mkFlag testsSupport "tests")
+    "-Dquirks-dir=/run/current-system/sw/share/libinput"
     "--sysconfdir=/etc"
     "--libexecdir=${placeholder "bin"}/libexec"
   ];
