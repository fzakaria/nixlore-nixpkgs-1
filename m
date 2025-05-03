From: "Andrew Bruce" <me@andrewbruce.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matchbox-keyboard: init at 5f6aa66
Date: Sat, 03 May 2025 10:28:03 +0000
Message-ID: <403868.patch.71bf5f0df667@nixpkgs.nixlore.dev>
In-Reply-To: <403868@nixpkgs.nixlore.dev>
References: <403868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403868/commits/71bf5f0df66786f0e29e56d711f3153c11c448d0
X-GitHub-Login: camelpunch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ultimately I want to add this so that KlipperScreen can make use of it
(see https://github.com/NixOS/nixpkgs/pull/403654), but felt that it
made sense to add matchbox-keyboard in its own PR.

I've copy+pasted a Debian packaging patch to make the build go through.
There are two other patches added by Debian but didn't think they were
relevant (xmonad support could be added later):

https://sources.debian.org/patches/matchbox-keyboard/0.2%2Bgit20160713-1.1/

matchbox-keyboard apparently doesn't have normal releases, and it looks
like it's normally built from HEAD. As such I've set the version to a
shortened git SHA. Totally open to inventing a version instead, which
looks like what Debian does.
---
 .../implicit-functions.patch                  | 47 ++++++++++++++++
 pkgs/by-name/ma/matchbox-keyboard/package.nix | 53 +++++++++++++++++++
 2 files changed, 100 insertions(+)
 create mode 100644 pkgs/by-name/ma/matchbox-keyboard/implicit-functions.patch
 create mode 100644 pkgs/by-name/ma/matchbox-keyboard/package.nix

diff --git a/pkgs/by-name/ma/matchbox-keyboard/implicit-functions.patch b/pkgs/by-name/ma/matchbox-keyboard/implicit-functions.patch
new file mode 100644
index 000000000000..a4d3e85718ef
--- /dev/null
+++ b/pkgs/by-name/ma/matchbox-keyboard/implicit-functions.patch
@@ -0,0 +1,47 @@
+--- a/src/matchbox-keyboard-ui-xft-backend.h
++++ b/src/matchbox-keyboard-ui-xft-backend.h
+@@ -27,6 +27,9 @@
+ MBKeyboardUIBackend*
+ mb_kbd_ui_xft_init(MBKeyboardUI *ui);
+ 
++void
++mb_kbd_ui_xft_destroy (MBKeyboardUI *ui);
++
+ #define MB_KBD_UI_BACKEND_INIT_FUNC(ui)  mb_kbd_ui_xft_init((ui))
+ #define MB_KBD_UI_BACKEND_DESTROY_FUNC(ui)  mb_kbd_ui_xft_destroy((ui))
+ 
+--- a/src/matchbox-keyboard.h
++++ b/src/matchbox-keyboard.h
+@@ -332,6 +332,12 @@
+ void
+ mb_kbd_ui_handle_widget_xevent (MBKeyboardUI *ui, XEvent *xev);
+ 
++void
++mb_kbd_ui_handle_configure(MBKeyboardUI *ui, int width, int height);
++
++void
++mb_kbd_ui_update_display_size(MBKeyboardUI *ui);
++
+ #ifdef WANT_CAIRO
+ #define mb_kbd_image_width(x) cairo_image_surface_get_width (x)
+ #define mb_kbd_image_height(x) cairo_image_surface_get_height (x)
+@@ -379,6 +385,9 @@
+             int x, int y, int w, int h);
+ #endif
+ 
++void
++mb_kbd_destroy (MBKeyboard *kb);
++
+ int
+ mb_kbd_row_spacing(MBKeyboard *kb);
+ 
+@@ -647,6 +656,9 @@
+ void
+ mb_kbd_key_dump_key(MBKeyboardKey *key);
+ 
++MBKeyboardKeyActionType
++mb_kbd_key_get_action_type(MBKeyboardKey *key, MBKeyboardKeyStateType state);
++
+ #define mb_kdb_key_foreach_state(k,s)                     \
+        for((s)=0; (s) < N_MBKeyboardKeyStateTypes; (s)++) \
+             if (mb_kdb_key_has_state((k), (s)))
diff --git a/pkgs/by-name/ma/matchbox-keyboard/package.nix b/pkgs/by-name/ma/matchbox-keyboard/package.nix
new file mode 100644
index 000000000000..dff57730bf0d
--- /dev/null
+++ b/pkgs/by-name/ma/matchbox-keyboard/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  stdenv,
+  autoconf,
+  automake,
+  expat,
+  fetchFromGitHub,
+  libfakekey,
+  libtool,
+  libXft,
+  pkg-config,
+  xorg,
+}:
+
+stdenv.mkDerivation {
+  pname = "matchbox-keyboard";
+  version = "5f6aa66";
+
+  src = fetchFromGitHub {
+    owner = "mwilliams03";
+    repo = "matchbox-keyboard";
+    rev = "5f6aa668bfe8fa26af0524e45893832fb804541d";
+    hash = "sha256-XDs6EYYwCTgNTNQN4Q1mkH1j0DAMwZD9axsjV9qqXo4=";
+  };
+
+  patches = [
+    ./implicit-functions.patch
+  ];
+
+  nativeBuildInputs = [
+    autoconf
+    automake
+    expat
+    libfakekey
+    libtool
+    libXft
+    pkg-config
+    xorg.libXtst
+    xorg.libXi
+  ];
+
+  postUnpack = ''
+    autoreconf -v --install source
+  '';
+
+  meta = with lib; {
+    description = "Matchbox-keyboard is an on screen 'virtual' or 'software' keyboard";
+    homepage = "https://github.com/mwilliams03/matchbox-keyboard";
+    license = licenses.lgpl2;
+    maintainers = with maintainers; [ camelpunch ];
+    platforms = platforms.linux;
+  };
+}
