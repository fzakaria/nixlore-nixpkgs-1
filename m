From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_58/66]_gst=5Fall=5F1.gst-plugins-good:_1.24.10_=E2=86=92?= =?utf-8?q?_1.26.0?=
Date: Thu, 27 Mar 2025 16:32:12 +0000
Message-ID: <393771.patch.b9616bd53696@nixpkgs.nixlore.dev>
In-Reply-To: <393771@nixpkgs.nixlore.dev>
References: <393771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393771/commits/b9616bd53696ced69db73d9bc293cebbb43346df
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Update https://gstreamer.freedesktop.org/releases/1.26/
  - darwin dynamic loading fixed https://gitlab.freedesktop.org/gstreamer/gstreamer/-/merge_requests/7635
  - debug options renamed
- Format expression
- Use `finalAttrs` pattern
- Move environment variable to `env`
- Move `outputs` above `src` for consistency with other GStreamer packages
- Add `updateScript`

(cherry picked from commit 6218265e0bf6a68e3d62746b20a9be1ba6d37b2b)
---
 .../libraries/gstreamer/good/default.nix      |  35 +++--
 .../gstreamer/good/souploader-darwin.diff     | 128 ------------------
 .../libraries/gstreamer/good/souploader.diff  |  13 +-
 3 files changed, 23 insertions(+), 153 deletions(-)
 delete mode 100644 pkgs/development/libraries/gstreamer/good/souploader-darwin.diff

diff --git a/pkgs/development/libraries/gstreamer/good/default.nix b/pkgs/development/libraries/gstreamer/good/default.nix
index dd8abf8a8b99..ec64497c61b7 100644
--- a/pkgs/development/libraries/gstreamer/good/default.nix
+++ b/pkgs/development/libraries/gstreamer/good/default.nix
@@ -50,26 +50,28 @@
 , openssl
 # Checks meson.is_cross_build(), so even canExecute isn't enough.
 , enableDocumentation ? stdenv.hostPlatform == stdenv.buildPlatform, hotdoc
+, directoryListingUpdater
 }:
 
 # MMAL is not supported on aarch64, see:
 # https://github.com/raspberrypi/userland/issues/688
 assert raspiCameraSupport -> (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch32);
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "gst-plugins-good";
-  version = "1.24.10";
+  version = "1.26.0";
 
-  outputs = [ "out" "dev" ];
+  outputs = [
+    "out"
+    "dev"
+  ];
 
   src = fetchurl {
-    url = "https://gstreamer.freedesktop.org/src/${pname}/${pname}-${version}.tar.xz";
-    hash = "sha256-/OdI+mbXqO4fsmFInlnQHj+nh2I9bVw1BoQW/nzQrLM=";
+    url = "https://gstreamer.freedesktop.org/src/gst-plugins-good/gst-plugins-good-${finalAttrs.version}.tar.xz";
+    hash = "sha256-nhjxOe9prQhnwt+7j+HRc2123xGqyD9g6NOtseLq8Ds=";
   };
 
   patches = [
-    # Reenable dynamic loading of libsoup on Darwin and use a different approach to do it.
-    ./souploader-darwin.diff
     # dlopen libsoup_3 with an absolute path
     (replaceVars ./souploader.diff {
       nixLibSoup3Path = "${lib.getLib libsoup_3}/lib";
@@ -164,7 +166,7 @@ stdenv.mkDerivation rec {
 
   mesonFlags = [
     "-Dexamples=disabled" # requires many dependencies and probably not useful for our users
-    "-Dglib-asserts=disabled" # asserts should be disabled on stable releases
+    "-Dglib_assert=false" # asserts should be disabled on stable releases
     (lib.mesonEnable "doc" enableDocumentation)
   ] ++ lib.optionals (!qt5Support) [
     "-Dqt5=disabled"
@@ -194,11 +196,12 @@ stdenv.mkDerivation rec {
       scripts/extract-release-date-from-doap-file.py
   '';
 
-  NIX_LDFLAGS = [
-    # linking error on Darwin
-    # https://github.com/NixOS/nixpkgs/pull/70690#issuecomment-553694896
-    "-lncurses"
-  ];
+  env = {
+    NIX_LDFLAGS =
+      # linking error on Darwin
+      # https://github.com/NixOS/nixpkgs/pull/70690#issuecomment-553694896
+      "-lncurses";
+  };
 
   # fails 1 tests with "Unexpected critical/warning: g_object_set_is_valid_property: object class 'GstRtpStorage' has no property named ''"
   doCheck = false;
@@ -206,6 +209,10 @@ stdenv.mkDerivation rec {
   # must be explicitly set since 5590e365
   dontWrapQtApps = true;
 
+  passthru = {
+    updateScript = directoryListingUpdater { };
+  };
+
   meta = with lib; {
     description = "GStreamer Good Plugins";
     homepage = "https://gstreamer.freedesktop.org";
@@ -218,4 +225,4 @@ stdenv.mkDerivation rec {
     platforms = platforms.linux ++ platforms.darwin;
     maintainers = with maintainers; [ matthewbauer ];
   };
-}
+})
diff --git a/pkgs/development/libraries/gstreamer/good/souploader-darwin.diff b/pkgs/development/libraries/gstreamer/good/souploader-darwin.diff
deleted file mode 100644
index 40dea3a764ac..000000000000
--- a/pkgs/development/libraries/gstreamer/good/souploader-darwin.diff
+++ /dev/null
@@ -1,128 +0,0 @@
-diff --git a/ext/adaptivedemux2/meson.build b/ext/adaptivedemux2/meson.build
-index 711b38a2a9..67a789f664 100644
---- a/ext/adaptivedemux2/meson.build
-+++ b/ext/adaptivedemux2/meson.build
-@@ -82,7 +82,7 @@ soup_link_args = []
- soup_link_deps = []
- 
- default_library = get_option('default_library')
--if host_system != 'linux' or default_library in ['static', 'both']
-+if default_library in ['static', 'both']
-   if soup_ver_opt in ['auto', '3']
-     libsoup3_dep = dependency('libsoup-3.0', allow_fallback: true,
-                               required: soup_ver_opt == '3' and soup_opt.enabled())
-@@ -120,7 +120,7 @@ adaptive_deps = [gmodule_dep, gst_dep, gsttag_dep, gstnet_dep, gstbase_dep, gstp
- adaptive_args = [gst_plugins_good_args, soup_loader_args, hls_cargs,
-     '-DGST_ISOFF_API=G_GNUC_INTERNAL']
- 
--if host_system != 'linux'
-+if false
-     adaptivedemux2 = library('gstadaptivedemux2',
-       c_args: [adaptive_args, soup_link_args],
-       dependencies: [adaptive_deps, soup_link_deps],
-diff --git a/ext/soup/gstsouploader.c b/ext/soup/gstsouploader.c
-index 9192e4dac5..8082b2614d 100644
---- a/ext/soup/gstsouploader.c
-+++ b/ext/soup/gstsouploader.c
-@@ -34,12 +34,18 @@ GST_DEBUG_CATEGORY (gst_soup_debug);
- 
- #ifndef LINK_SOUP
- 
--#if defined(__APPLE__) || defined(G_OS_WIN32)
--#error "dlopen of libsoup is only supported on Linux"
-+#if defined(G_OS_WIN32)
-+#error "dlopen of libsoup is only supported on Darwin and Linux"
- #endif
- 
-+#if defined(__APPLE__)
-+#define LIBSOUP_3_SONAME "libsoup-3.0.0.dylib"
-+#define LIBSOUP_2_SONAME "libsoup-2.4.1.dylib"
-+#define LIBSOUP_COMMON_SYMBOL "soup_get_major_version"
-+#else
- #define LIBSOUP_3_SONAME "libsoup-3.0.so.0"
- #define LIBSOUP_2_SONAME "libsoup-2.4.so.1"
-+#endif
- 
- #define LOAD_SYMBOL(name) G_STMT_START {                                \
-     if (!g_module_symbol (module, G_STRINGIFY (name), (gpointer *) &G_PASTE (vtable->_, name))) { \
-@@ -156,7 +162,46 @@ gst_soup_load_library (void)
-   GST_DEBUG_CATEGORY_INIT (gst_soup_debug, "soup", 0, "soup");
- #endif
- 
--#ifdef HAVE_RTLD_NOLOAD
-+#if defined(__APPLE__)
-+  g_autofree gchar* libsoup_path = NULL;
-+  {
-+    /* In order to avoid causing conflicts we detect if libsoup 2 or 3 is loaded already.
-+     * Darwin has to probe by checking for symbols because `dlopen` called with a dylib
-+     * basename will try to locate it via the process’s rpath stack (and not find it). */
-+
-+    gpointer func = NULL;
-+    Dl_info info = { 0 };
-+
-+    GModule* module = g_module_open (NULL, 0);
-+    if (g_module_symbol (module, LIBSOUP_COMMON_SYMBOL, &func)
-+        && dladdr (func, &info) && info.dli_sname) {
-+      libsoup_path = g_strndup(info.dli_fname, PATH_MAX - 1);
-+      g_autofree gchar* image_name = g_path_get_basename (libsoup_path);
-+
-+      /* Make sure `libsoup_path` points to a dylib that actually exists and
-+       * contains the libsoup symbol that was queried. */
-+      gpointer handle = dlopen (libsoup_path, RTLD_NOW | RTLD_NOLOAD);
-+      gboolean has_symbol = dlsym (handle, LIBSOUP_COMMON_SYMBOL) != NULL;
-+      if (handle && has_symbol && g_str_equal (image_name, LIBSOUP_3_SONAME)) {
-+        libsoup_sonames[0] = libsoup_path;
-+        GST_DEBUG ("LibSoup 3 found");
-+      } else if (handle && has_symbol && g_str_equal (image_name, LIBSOUP_2_SONAME)) {
-+        libsoup_sonames[0] = libsoup_path;
-+        GST_DEBUG ("LibSoup 2 found");
-+      } else {
-+        g_clear_pointer (&libsoup_path, g_free);
-+      }
-+      g_clear_pointer (&handle, dlclose);
-+    }
-+    g_module_close (module);
-+
-+    if (!libsoup_sonames[0]) {
-+      GST_DEBUG ("Trying all libsoups");
-+      libsoup_sonames[0] = LIBSOUP_3_SONAME;
-+      libsoup_sonames[1] = LIBSOUP_2_SONAME;
-+    }
-+  }
-+#elif defined(HAVE_RTLD_NOLOAD)
-   {
-     gpointer handle = NULL;
- 
-diff --git a/ext/soup/meson.build b/ext/soup/meson.build
-index aaa01dbcf6..83b7cf3fbf 100644
---- a/ext/soup/meson.build
-+++ b/ext/soup/meson.build
-@@ -20,8 +20,8 @@ soup_link_deps = []
- libsoup2_dep = disabler()
- libsoup3_dep = disabler()
- default_library = get_option('default_library')
--soup_lookup_dep = get_option('soup-lookup-dep') and host_system == 'linux'
--if host_system != 'linux' or default_library in ['static', 'both'] or soup_lookup_dep
-+soup_lookup_dep = get_option('soup-lookup-dep')
-+if default_library in ['static', 'both'] or soup_lookup_dep
-   if soup_ver_opt in ['auto', '3']
-     libsoup3_dep = dependency('libsoup-3.0', allow_fallback: true,
-                               required: soup_ver_opt == '3' and soup_opt.enabled())
-@@ -33,7 +33,7 @@ if host_system != 'linux' or default_library in ['static', 'both'] or soup_looku
-   endif
- endif
- 
--if host_system != 'linux' or default_library in ['static', 'both']
-+if default_library in ['static', 'both']
-   if libsoup3_dep.found()
-     soup_link_deps += libsoup3_dep
-     soup_link_args += '-DLINK_SOUP=3'
-@@ -60,7 +60,7 @@ soup_library_kwargs = {
- soup_library_deps = [gst_dep, gstbase_dep, gsttag_dep, gmodule_dep, gio_dep, libdl_dep]
- soup_library_c_args = gst_plugins_good_args
- 
--if host_system != 'linux'
-+if false
-   gstsouphttpsrc = library('gstsoup',
-     c_args : soup_library_c_args + soup_link_args,
-     dependencies : soup_library_deps + soup_link_deps,
diff --git a/pkgs/development/libraries/gstreamer/good/souploader.diff b/pkgs/development/libraries/gstreamer/good/souploader.diff
index 49917cad91de..56736d12a9ab 100644
--- a/pkgs/development/libraries/gstreamer/good/souploader.diff
+++ b/pkgs/development/libraries/gstreamer/good/souploader.diff
@@ -1,17 +1,8 @@
 diff --git a/ext/soup/gstsouploader.c b/ext/soup/gstsouploader.c
-index 85a033668e..8082b2614d 100644
+index 41f3aa3783..451e15b40d 100644
 --- a/ext/soup/gstsouploader.c
 +++ b/ext/soup/gstsouploader.c
-@@ -197,7 +197,7 @@ gst_soup_load_library (void)
- 
-     if (!libsoup_sonames[0]) {
-       GST_DEBUG ("Trying all libsoups");
--      libsoup_sonames[0] = LIBSOUP_3_SONAME;
-+      libsoup_sonames[0] = "@nixLibSoup3Path@/" LIBSOUP_3_SONAME;
-       libsoup_sonames[1] = LIBSOUP_2_SONAME;
-     }
-   }
-@@ -216,7 +216,7 @@ gst_soup_load_library (void)
+@@ -178,7 +178,7 @@ gst_soup_load_library (void)
        GST_DEBUG ("LibSoup 2 found");
      } else {
        GST_DEBUG ("Trying all libsoups");
