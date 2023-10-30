From: "Rob" <86313040+robert-manchester@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gst_all_1.gst-plugins-good: dlopen before calling g_module_open
Date: Mon, 30 Oct 2023 03:55:40 +0000
Message-ID: <264293.patch.9b91ee2606b1@nixpkgs.nixlore.dev>
In-Reply-To: <264293@nixpkgs.nixlore.dev>
References: <264293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264293/commits/9b91ee2606b1054ad81cb00ef6722c15597019ae
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/gstreamer/good/default.nix      | 15 +++++++++++--
 .../libraries/gstreamer/good/souploader.patch | 21 +++++++++++++++++++
 2 files changed, 34 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/libraries/gstreamer/good/souploader.patch

diff --git a/pkgs/development/libraries/gstreamer/good/default.nix b/pkgs/development/libraries/gstreamer/good/default.nix
index 9599da0fdf52..102f4cbe87f7 100644
--- a/pkgs/development/libraries/gstreamer/good/default.nix
+++ b/pkgs/development/libraries/gstreamer/good/default.nix
@@ -23,9 +23,10 @@
 , gdk-pixbuf
 , aalib
 , libcaca
-, libsoup
+, libsoup_3
 , libpulseaudio
 , libintl
+, libxml2
 , Cocoa
 , lame
 , mpg123
@@ -100,8 +101,9 @@ stdenv.mkDerivation rec {
     gdk-pixbuf
     aalib
     libcaca
-    libsoup
+    libsoup_3
     libshout
+    libxml2
     lame
     mpg123
     twolame
@@ -166,11 +168,20 @@ stdenv.mkDerivation rec {
     "-Drpicamsrc=disabled"
   ]);
 
+  # perform a dlopen on libsoup-xx.so before the call to g_module_open so that
+  # the rpath in libgstsoup.so is used as the search path
+  patches = [ ./souploader.patch ];
+
   postPatch = ''
     patchShebangs \
       scripts/extract-release-date-from-doap-file.py
   '';
 
+  postFixup = lib.optionalString stdenv.isLinux ''
+    patchelf --add-rpath ${lib.getLib libsoup_3}/lib $out/lib/gstreamer-1.0/libgstsoup.so
+    patchelf --add-rpath ${lib.getLib libsoup_3}/lib $out/lib/gstreamer-1.0/libgstadaptivedemux2.so
+  '';
+
   NIX_LDFLAGS = [
     # linking error on Darwin
     # https://github.com/NixOS/nixpkgs/pull/70690#issuecomment-553694896
diff --git a/pkgs/development/libraries/gstreamer/good/souploader.patch b/pkgs/development/libraries/gstreamer/good/souploader.patch
new file mode 100644
index 000000000000..1743d75d2cfd
--- /dev/null
+++ b/pkgs/development/libraries/gstreamer/good/souploader.patch
@@ -0,0 +1,21 @@
+diff --git a/ext/soup/gstsouploader.c b/ext/soup/gstsouploader.c
+index b65cfdab52..1173bf0a4c 100644
+--- a/ext/soup/gstsouploader.c
++++ b/ext/soup/gstsouploader.c
+@@ -235,9 +235,16 @@ gst_soup_load_library (void)
+   len = g_strv_length ((gchar **) libsoup_sonames);
+ 
+   for (guint i = 0; i < len; i++) {
++    /*
++     * calling dlopen will search the rpath of this module for libsoup and make
++     * it available when g_module_open looks for it. Otherwise, the rpath in
++     * libgmodule.so is used instead.
++     */
++    gpointer module_handle = dlopen (libsoup_sonames[i], RTLD_LAZY | RTLD_LOCAL);
+     module =
+         g_module_open (libsoup_sonames[i],
+         G_MODULE_BIND_LAZY | G_MODULE_BIND_LOCAL);
++    g_clear_pointer (&module_handle, dlclose);
+     if (module) {
+       GST_DEBUG ("Loaded %s", g_module_name (module));
+       if (g_strstr_len (libsoup_sonames[i], -1, "soup-2")) {
