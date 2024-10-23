From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gtk4: compute DPI properly when Xft options are not used
Date: Wed, 23 Oct 2024 18:03:32 +0000
Message-ID: <350750.patch.8a690c8d42d9@nixpkgs.nixlore.dev>
In-Reply-To: <350750@nixpkgs.nixlore.dev>
References: <350750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350750/commits/8a690c8d42d9c79513a170e8470cf6fbac554733
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

port of 88105ee01863d3905ee926975b4ad92bdb961bcf to gtk4
---
 pkgs/development/libraries/gtk/4.x.nix           |  4 ++++
 ...t-setting-fallback-compute-DPI-properly.patch | 16 ++++++++++++++++
 2 files changed, 20 insertions(+)
 create mode 100644 pkgs/development/libraries/gtk/patches/4.0-Xft-setting-fallback-compute-DPI-properly.patch

diff --git a/pkgs/development/libraries/gtk/4.x.nix b/pkgs/development/libraries/gtk/4.x.nix
index 0de95e8ef8f9..d72da1277327 100644
--- a/pkgs/development/libraries/gtk/4.x.nix
+++ b/pkgs/development/libraries/gtk/4.x.nix
@@ -84,6 +84,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-LsU+B9GMnwA7OeSmqDgFTZJZ4Ei2xMBdgMDQWqch2UQ=";
   };
 
+  patches = [
+    ./patches/4.0-Xft-setting-fallback-compute-DPI-properly.patch
+  ];
+
   depsBuildBuild = [
     pkg-config
   ];
diff --git a/pkgs/development/libraries/gtk/patches/4.0-Xft-setting-fallback-compute-DPI-properly.patch b/pkgs/development/libraries/gtk/patches/4.0-Xft-setting-fallback-compute-DPI-properly.patch
new file mode 100644
index 000000000000..1c335ff3bd61
--- /dev/null
+++ b/pkgs/development/libraries/gtk/patches/4.0-Xft-setting-fallback-compute-DPI-properly.patch
@@ -0,0 +1,16 @@
+--- a/gdk/x11/gdkxftdefaults.c
++++ b/gdk/x11/gdkxftdefaults.c
+@@ -185,8 +185,11 @@ init_xft_settings (GdkX11Screen *x11_screen)
+   if (!get_integer_default (x11_screen, "rgba", &x11_screen->xft_rgba))
+     x11_screen->xft_rgba = FC_RGBA_UNKNOWN;
+ 
+-  if (!get_double_default (x11_screen, "dpi", &dpi_double))
+-    dpi_double = 96.0;
++  if (!get_double_default (x11_screen, "dpi", &dpi_double)) {
++    Display *xdisplay = GDK_SCREEN_XDISPLAY (x11_screen);
++    dpi_double = (DisplayHeight(xdisplay, x11_screen->screen_num)*25.4)/
++                   DisplayHeightMM(xdisplay, x11_screen->screen_num);
++  }
+ 
+   x11_screen->xft_dpi = (int)(0.5 + PANGO_SCALE * dpi_double);
+ }
