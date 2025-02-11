From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] umu-launcher: set FHS profile, matching Steam's
Date: Tue, 11 Feb 2025 03:22:10 +0000
Message-ID: <381045.patch.004eaebb5480@nixpkgs.nixlore.dev>
In-Reply-To: <381045@nixpkgs.nixlore.dev>
References: <381045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381045/commits/004eaebb5480fa599a32ebdf8dfbe40a74ac8c7e
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some games require additional profile/environment, according to:
https://github.com/NixOS/nixpkgs/issues/297662#issuecomment-2647656699

Copy the relevant sections of `profile` from steam's FHS env.
---
 pkgs/by-name/um/umu-launcher/package.nix | 35 ++++++++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/pkgs/by-name/um/umu-launcher/package.nix b/pkgs/by-name/um/umu-launcher/package.nix
index aa9bf806b89d..0020dbba5736 100644
--- a/pkgs/by-name/um/umu-launcher/package.nix
+++ b/pkgs/by-name/um/umu-launcher/package.nix
@@ -4,6 +4,8 @@
   umu-launcher-unwrapped,
   extraPkgs ? pkgs: [ ],
   extraLibraries ? pkgs: [ ],
+  extraProfile ? "", # string to append to profile
+  extraEnv ? { }, # Environment variables to pass to Steam
   withMultiArch ? true, # Many Wine games need 32-bit libraries.
 }:
 buildFHSEnv {
@@ -27,4 +29,37 @@ buildFHSEnv {
     ln -s ${umu-launcher-unwrapped}/lib $out/lib
     ln -s ${umu-launcher-unwrapped}/share $out/share
   '';
+
+  # For umu & proton, we need roughly the same environment as steam.
+  # See https://github.com/NixOS/nixpkgs/issues/297662#issuecomment-2647656699
+  #
+  # TODO: if it was exposed as a drv attr, it might be nice to re-use steam's implementation.
+  profile = ''
+    # prevents log spam from SteamRT GTK trying to load host GIO modules
+    unset GIO_EXTRA_MODULES
+
+    # udev event notifications don't work reliably inside containers.
+    # SDL2 already tries to automatically detect flatpak and pressure-vessel
+    # and falls back to inotify-based discovery [1]. We make SDL2 do the
+    # same by telling it explicitly.
+    #
+    # [1] <https://github.com/libsdl-org/SDL/commit/8e2746cfb6e1f1a1da5088241a1440fd2535e321>
+    export SDL_JOYSTICK_DISABLE_UDEV=1
+
+    # This is needed for IME (e.g. iBus, fcitx5) to function correctly on non-CJK locales
+    # https://github.com/ValveSoftware/steam-for-linux/issues/781#issuecomment-2004757379
+    export GTK_IM_MODULE='xim'
+
+    # See https://gitlab.steamos.cloud/steamrt/steam-runtime-tools/-/blob/main/docs/distro-assumptions.md#graphics-driver
+    export LIBGL_DRIVERS_PATH=/run/opengl-driver/lib/dri:/run/opengl-driver-32/lib/dri
+    export __EGL_VENDOR_LIBRARY_DIRS=/run/opengl-driver/share/glvnd/egl_vendor.d:/run/opengl-driver-32/share/glvnd/egl_vendor.d
+    export LIBVA_DRIVERS_PATH=/run/opengl-driver/lib/dri:/run/opengl-driver-32/lib/dri
+    export VDPAU_DRIVER_PATH=/run/opengl-driver/lib/vdpau:/run/opengl-driver-32/lib/vdpau
+
+    set -a
+    ${lib.toShellVars extraEnv}
+    set +a
+
+    ${extraProfile}
+  '';
 }
