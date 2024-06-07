From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gst_all_1.gst-plugins-good: restore support for dlopen libsoup on Darwin
Date: Fri, 07 Jun 2024 04:08:28 +0000
Message-ID: <317737.rc1630622412@nixpkgs.nixlore.dev>
In-Reply-To: <317737.rc1630569660@nixpkgs.nixlore.dev>
References: <317737@nixpkgs.nixlore.dev> <317737.rc1630569660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317737#discussion_r1630622412
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/good/souploader.diff b/pkgs/development/libraries/gstreamer/good/souploader.diff
> @@ -1,13 +1,164 @@
> [...]
> +      * If so use that. Otherwise we will try to load our own version to use preferring 3. */
> + 
> +-    if ((handle = dlopen (LIBSOUP_3_SONAME, RTLD_NOW | RTLD_NOLOAD))) {
> +-      libsoup_sonames[0] = LIBSOUP_3_SONAME;
> +-      GST_DEBUG ("LibSoup 3 found");
> +-    } else if ((handle = dlopen (LIBSOUP_2_SONAME, RTLD_NOW | RTLD_NOLOAD))) {
> +-      libsoup_sonames[0] = LIBSOUP_2_SONAME;
> ++    if ((handle = dlopen ("@nixLibSoup2Path@/" LIBSOUP_2_SONAME, RTLD_NOW | RTLD_NOLOAD))) {

switching the order of the search for loaded libsoup doesn't make a difference -- one libsoup is loaded or none are search order doesn't change that. when no libsoups are loaded, linux will load libsoup3 since the path for libsoup2 is empty. I'm not clear why darwin needs to load libsoup2 if no libsoups are loaded as it changes the default and diverges from linux behavior.

to fix the subtle linux issue could do something like (untested)
```diff
diff --git a/pkgs/development/libraries/gstreamer/good/souploader.diff b/pkgs/development/libraries/gstreamer/good/souploader.diff
index e8625191f900..7e953648d051 100644
--- a/pkgs/development/libraries/gstreamer/good/souploader.diff
+++ b/pkgs/development/libraries/gstreamer/good/souploader.diff
@@ -24,7 +24,7 @@ diff --git a/subprojects/gst-plugins-good/ext/soup/gstsouploader.c b/subprojects
 index 9192e4dac5..d91b466489 100644
 --- a/subprojects/gst-plugins-good/ext/soup/gstsouploader.c
 +++ b/subprojects/gst-plugins-good/ext/soup/gstsouploader.c
-@@ -34,12 +34,17 @@ GST_DEBUG_CATEGORY (gst_soup_debug);
+@@ -34,12 +34,21 @@ GST_DEBUG_CATEGORY (gst_soup_debug);
  
  #ifndef LINK_SOUP
  
@@ -35,16 +35,20 @@ index 9192e4dac5..d91b466489 100644
  #endif
  
 +#if defined(__APPLE__)
++#define MAKE_LIB_PATH(dirname, basename) (dirname basename)
 +#define LIBSOUP_3_SONAME "libsoup-3.0.0.dylib"
 +#define LIBSOUP_2_SONAME "libsoup-2.4.1.dylib"
 +#else
++#define MAKE_LIB_PATH(dirname, basename) (basename)
  #define LIBSOUP_3_SONAME "libsoup-3.0.so.0"
  #define LIBSOUP_2_SONAME "libsoup-2.4.so.1"
 +#endif
++#define LIBSOUP_2_SONAME_SEARCH MAKE_LIB_PATH("@nixLibSoup2Path@", LIBSOUP_2_SONAME)
++#define LIBSOUP_3_SONAME_SEARCH MAKE_LIB_PATH("@nixLibSoup3Path@", LIBSOUP_3_SONAME)
  
  #define LOAD_SYMBOL(name) G_STMT_START {                                \
      if (!g_module_symbol (module, G_STRINGIFY (name), (gpointer *) &G_PASTE (vtable->_, name))) { \
-@@ -163,16 +168,16 @@ gst_soup_load_library (void)
+@@ -163,16 +172,17 @@ gst_soup_load_library (void)
      /* In order to avoid causing conflicts we detect if libsoup 2 or 3 is loaded already.
       * If so use that. Otherwise we will try to load our own version to use preferring 3. */
  
@@ -53,16 +57,17 @@ index 9192e4dac5..d91b466489 100644
 -      GST_DEBUG ("LibSoup 3 found");
 -    } else if ((handle = dlopen (LIBSOUP_2_SONAME, RTLD_NOW | RTLD_NOLOAD))) {
 -      libsoup_sonames[0] = LIBSOUP_2_SONAME;
-+    if ((handle = dlopen ("@nixLibSoup2Path@" LIBSOUP_2_SONAME, RTLD_NOW | RTLD_NOLOAD))) {
-+      libsoup_sonames[0] = "@nixLibSoup2Path@" LIBSOUP_2_SONAME;
++    if ((handle = dlopen (LIBSOUP_2_SONAME_SEARCH, RTLD_NOW | RTLD_NOLOAD))) {
++      libsoup_sonames[0] = LIBSOUP_2_SONAME_SEARCH;
        GST_DEBUG ("LibSoup 2 found");
-+    } else if ((handle = dlopen ("@nixLibSoup3Path@" LIBSOUP_3_SONAME, RTLD_NOW | RTLD_NOLOAD))) {
-+      libsoup_sonames[0] = "@nixLibSoup3Path@" LIBSOUP_3_SONAME;
++    } else if ((handle = dlopen (LIBSOUP_3_SONAME_SEARCH, RTLD_NOW | RTLD_NOLOAD))) {
++      libsoup_sonames[0] = LIBSOUP_3_SONAME_SEARCH;
 +      GST_DEBUG ("LibSoup 3 found");
      } else {
        GST_DEBUG ("Trying all libsoups");
 -      libsoup_sonames[0] = LIBSOUP_3_SONAME;
 -      libsoup_sonames[1] = LIBSOUP_2_SONAME;
++      // full path required for all platforms
 +      libsoup_sonames[0] = "@nixLibSoup2Path@" LIBSOUP_2_SONAME;
 +      libsoup_sonames[1] = "@nixLibSoup3Path@" LIBSOUP_3_SONAME;
      }
```
should work so linux uses the basename and apple uses the full path.
