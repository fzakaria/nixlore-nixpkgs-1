From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sway-unwrapped: backport libinput-1.27 support
Date: Sun, 24 Nov 2024 06:25:59 +0000
Message-ID: <358633.patch.1d5d531429ad@nixpkgs.nixlore.dev>
In-Reply-To: <358633@nixpkgs.nixlore.dev>
References: <358633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358633/commits/1d5d531429ad92fd6fa8ddf3a9354100cb9faeff
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change the build fails as:

    FAILED: sway/sway.p/ipc-json.c.o
    ...
    ../sway/ipc-json.c: In function 'describe_libinput_device':
    ../sway/ipc-json.c:927:17: error: enumeration value 'LIBINPUT_CONFIG_DRAG_LOCK_ENABLED_STICKY' not handled in switch [-Werror=switch]
      927 |                 switch (libinput_device_config_tap_get_drag_lock_enabled(device)) {
          |                 ^~~~~~
    cc1: all warnings being treated as errors

Co-authored-by: seth <getchoo@tuta.io>
---
 pkgs/by-name/sw/sway-unwrapped/package.nix | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sw/sway-unwrapped/package.nix b/pkgs/by-name/sw/sway-unwrapped/package.nix
index 05a182ac8063..5c92b8ac5848 100644
--- a/pkgs/by-name/sw/sway-unwrapped/package.nix
+++ b/pkgs/by-name/sw/sway-unwrapped/package.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, substituteAll, swaybg
+{ lib, stdenv, fetchFromGitHub, fetchpatch, substituteAll, swaybg
 , meson, ninja, pkg-config, wayland-scanner, scdoc
 , libGL, wayland, libxkbcommon, pcre2, json_c, libevdev
 , pango, cairo, libinput, gdk-pixbuf, librsvg
@@ -31,6 +31,18 @@ stdenv.mkDerivation (finalAttrs: {
       inherit swaybg;
     })
 
+    # libinput-1.27 support:
+    #   https://github.com/swaywm/sway/pull/8470
+    (fetchpatch {
+      name = "libinput-1.27-p1.patch";
+      url = "https://github.com/swaywm/sway/commit/bbadf9b8b10d171a6d5196da7716ea50ee7a6062.patch";
+      hash = "sha256-lA+oL1vqGQOm7K+AthzHYBzmOALrDgxzX/5Dx7naq84=";
+    })
+    (fetchpatch {
+      name = "libinput-1.27-p2.patch";
+      url = "https://github.com/swaywm/sway/commit/e2409aa49611bee1e1b99033461bfab0a7550c48.patch";
+      hash = "sha256-l598qfq+rpKy3/0arQruwd+BsELx85XDjwIDkb/o6og=";
+    })
   ] ++ lib.optionals (!finalAttrs.isNixOS) [
     # References to /nix/store/... will get GC'ed which causes problems when
     # copying the default configuration:
