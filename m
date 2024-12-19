From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 092/100] glib: move to by-name
Date: Thu, 19 Dec 2024 12:48:03 +0000
Message-ID: <366521.patch.34f5f7e1ba7b@nixpkgs.nixlore.dev>
In-Reply-To: <366521@nixpkgs.nixlore.dev>
References: <366521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366521/commits/34f5f7e1ba7b1591ada85bc61aec28f7aa06442a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/glib/darwin-compilation.patch |  24 +
 .../gl/glib/elementary-terminal-support.patch |  12 +
 pkgs/by-name/gl/glib/gdb_script.patch         |  23 +
 pkgs/by-name/gl/glib/glib-appinfo-watch.patch |  90 ++++
 .../gl/glib/gobject_init_on_demand.patch      |  87 ++++
 pkgs/by-name/gl/glib/package.nix              | 419 ++++++++++++++++++
 .../gl/glib/quark_init_on_demand.patch        |  33 ++
 .../gl/glib/schema-override-variable.patch    |  14 +
 pkgs/by-name/gl/glib/setup-hook.sh            |  34 ++
 pkgs/by-name/gl/glib/split-dev-programs.patch | 214 +++++++++
 .../libraries/glib/darwin-compilation.patch   |  24 -
 pkgs/development/libraries/glib/default.nix   | 419 ------------------
 .../glib/elementary-terminal-support.patch    |  12 -
 .../libraries/glib/gdb_script.patch           |  23 -
 .../libraries/glib/glib-appinfo-watch.patch   |  90 ----
 .../glib/gobject_init_on_demand.patch         |  87 ----
 .../libraries/glib/quark_init_on_demand.patch |  33 --
 .../glib/schema-override-variable.patch       |  14 -
 pkgs/development/libraries/glib/setup-hook.sh |  34 --
 .../libraries/glib/split-dev-programs.patch   | 214 ---------
 pkgs/top-level/all-packages.nix               |   2 +-
 21 files changed, 951 insertions(+), 951 deletions(-)
 create mode 100644 pkgs/by-name/gl/glib/darwin-compilation.patch
 create mode 100644 pkgs/by-name/gl/glib/elementary-terminal-support.patch
 create mode 100644 pkgs/by-name/gl/glib/gdb_script.patch
 create mode 100644 pkgs/by-name/gl/glib/glib-appinfo-watch.patch
 create mode 100644 pkgs/by-name/gl/glib/gobject_init_on_demand.patch
 create mode 100644 pkgs/by-name/gl/glib/package.nix
 create mode 100644 pkgs/by-name/gl/glib/quark_init_on_demand.patch
 create mode 100644 pkgs/by-name/gl/glib/schema-override-variable.patch
 create mode 100644 pkgs/by-name/gl/glib/setup-hook.sh
 create mode 100644 pkgs/by-name/gl/glib/split-dev-programs.patch
 delete mode 100644 pkgs/development/libraries/glib/darwin-compilation.patch
 delete mode 100644 pkgs/development/libraries/glib/default.nix
 delete mode 100644 pkgs/development/libraries/glib/elementary-terminal-support.patch
 delete mode 100644 pkgs/development/libraries/glib/gdb_script.patch
 delete mode 100644 pkgs/development/libraries/glib/glib-appinfo-watch.patch
 delete mode 100644 pkgs/development/libraries/glib/gobject_init_on_demand.patch
 delete mode 100644 pkgs/development/libraries/glib/quark_init_on_demand.patch
 delete mode 100644 pkgs/development/libraries/glib/schema-override-variable.patch
 delete mode 100644 pkgs/development/libraries/glib/setup-hook.sh
 delete mode 100644 pkgs/development/libraries/glib/split-dev-programs.patch

diff --git a/pkgs/by-name/gl/glib/darwin-compilation.patch b/pkgs/by-name/gl/glib/darwin-compilation.patch
new file mode 100644
index 000000000000..f215eef798af
--- /dev/null
+++ b/pkgs/by-name/gl/glib/darwin-compilation.patch
@@ -0,0 +1,24 @@
+Fix compilation on Mac OS X with gcc 4.8.
+
+diff -ru glib-2.40.0-orig/gio/gdummyfile.c glib-2.40.0/gio/gdummyfile.c
+--- glib-2.40.0-orig/gio/gdummyfile.c   2014-02-03 18:40:41.000000000 +0100
++++ glib-2.40.0/gio/gdummyfile.c        2014-07-15 10:58:31.000000000 +0200
+@@ -454,7 +454,8 @@
+   result = g_malloc (escaped_string_end - escaped_string + 1);
+        
+   out = result;
+-  for (in = escaped_string; in < escaped_string_end; in++) 
++  in = escaped_string;
++  for (; in < escaped_string_end; in++) 
+     {
+       character = *in;
+       if (*in == '%') 
+@@ -551,6 +552,7 @@
+   
+   decoded->scheme = g_malloc (p - uri);
+   out = decoded->scheme;
+-  for (in = uri; in < p - 1; in++)
++  in = uri;
++  for (; in < p - 1; in++)
+     *out++ = g_ascii_tolower (*in);
+   *out = 0;
diff --git a/pkgs/by-name/gl/glib/elementary-terminal-support.patch b/pkgs/by-name/gl/glib/elementary-terminal-support.patch
new file mode 100644
index 000000000000..5178f9d016ca
--- /dev/null
+++ b/pkgs/by-name/gl/glib/elementary-terminal-support.patch
@@ -0,0 +1,12 @@
+diff --git a/gio/gdesktopappinfo.c b/gio/gdesktopappinfo.c
+index 87db7a97a..bf01fb6b6 100644
+--- a/gio/gdesktopappinfo.c
++++ b/gio/gdesktopappinfo.c
+@@ -2697,6 +2697,7 @@ prepend_terminal_to_vector (int          *argc,
+     { "gnome-terminal", "--" },
+     { "mate-terminal", "-x" },
+     { "xfce4-terminal", "-x" },
++    { "io.elementary.terminal", "-x" },
+     { "tilix", "-e" },
+     { "konsole", "-e" },
+     { "nxterm", "-e" },
diff --git a/pkgs/by-name/gl/glib/gdb_script.patch b/pkgs/by-name/gl/glib/gdb_script.patch
new file mode 100644
index 000000000000..c1e5d22e085b
--- /dev/null
+++ b/pkgs/by-name/gl/glib/gdb_script.patch
@@ -0,0 +1,23 @@
+diff --git a/glib/meson.build b/glib/meson.build
+index b2dd569e1..b013991a1 100644
+--- a/glib/meson.build
++++ b/glib/meson.build
+@@ -541,7 +540,7 @@ configure_file(
+   input: 'libglib-gdb.py.in',
+   output: 'libglib-2.0.so.@0@-gdb.py'.format(library_version),
+   configuration: gdb_conf,
+-  install_dir: gdb_install_dir,
++  install_dir: glib_libdir,
+   install_tag: 'devel',
+   install: gdb_install,
+ )
+diff --git a/gobject/meson.build b/gobject/meson.build
+@@ -185,7 +184,7 @@ configure_file(
+   input: 'libgobject-gdb.py.in',
+   output: 'libgobject-2.0.so.@0@-gdb.py'.format(library_version),
+   configuration: gdb_conf,
+-  install_dir: gdb_install_dir,
++  install_dir: glib_libdir,
+   install_tag: 'devel',
+   install: gdb_install,
+ )
diff --git a/pkgs/by-name/gl/glib/glib-appinfo-watch.patch b/pkgs/by-name/gl/glib/glib-appinfo-watch.patch
new file mode 100644
index 000000000000..43641301d3ef
--- /dev/null
+++ b/pkgs/by-name/gl/glib/glib-appinfo-watch.patch
@@ -0,0 +1,90 @@
+diff --git a/gio/gdesktopappinfo.c b/gio/gdesktopappinfo.c
+index 87db7a97a..2e1689ed7 100644
+--- a/gio/gdesktopappinfo.c
++++ b/gio/gdesktopappinfo.c
+@@ -147,6 +147,7 @@ typedef struct
+   gchar                      *alternatively_watching;
+   gboolean                    is_config;
+   gboolean                    is_setup;
++  gchar                      *nix_profile_watch_dir;
+   GFileMonitor               *monitor;
+   GHashTable                 *app_names;
+   GHashTable                 *mime_tweaks;
+@@ -179,6 +180,7 @@ desktop_file_dir_unref (DesktopFileDir *dir)
+     {
+       desktop_file_dir_reset (dir);
+       g_free (dir->path);
++      g_free (dir->nix_profile_watch_dir);
+       g_free (dir);
+     }
+ }
+@@ -203,6 +205,14 @@ desktop_file_dir_get_alternative_dir (DesktopFileDir *dir)
+ {
+   gchar *parent;
+ 
++  /* If DIR is a profile, watch the specified directory--e.g.,
++   * /nix/var/nix/profiles/per-user/$USER/ for the user profile.  Do not watch
++   * ~/.nix-profile or /run/current-system/sw because GFileMonitor does
++   * not pass IN_DONT_FOLLOW and thus cannot notice any change.
++   * /etc/profiles/per-user is monitored directly for the same reason. */
++  if (dir->nix_profile_watch_dir != NULL)
++    return g_strdup (dir->nix_profile_watch_dir);
++
+   /* If the directory itself exists then we need no alternative. */
+   if (g_access (dir->path, R_OK | X_OK) == 0)
+     return NULL;
+@@ -248,11 +258,11 @@ desktop_file_dir_changed (GFileMonitor      *monitor,
+    *
+    * If this is a notification for a parent directory (because the
+    * desktop directory didn't exist) then we shouldn't fire the signal
+-   * unless something actually changed.
++   * unless something actually changed or it's part of a Nix profile.
+    */
+   g_mutex_lock (&desktop_file_dir_lock);
+ 
+-  if (dir->alternatively_watching)
++  if (dir->alternatively_watching && dir->nix_profile_watch_dir == NULL)
+     {
+       gchar *alternative_dir;
+ 
+@@ -1650,6 +1660,40 @@ desktop_file_dirs_lock (void)
+       for (i = 0; dirs[i]; i++)
+         g_ptr_array_add (desktop_file_dirs, desktop_file_dir_new (dirs[i]));
+ 
++      {
++        /* Monitor the system and user profile under /nix/var/nix/profiles and
++         * treat modifications to them as if they were modifications to their
++         * /share sub-directory.  */
++        const gchar *user;
++        DesktopFileDir *system_profile_dir, *user_profile_dir, *user_env_dir;
++
++        system_profile_dir =
++          desktop_file_dir_new ("/nix/var/nix/profiles/system/sw/share");
++        system_profile_dir->nix_profile_watch_dir = g_strdup ("/nix/var/nix/profiles");
++        g_ptr_array_add (desktop_file_dirs, desktop_file_dir_ref (system_profile_dir));
++
++        user = g_get_user_name ();
++        if (user != NULL)
++          {
++            gchar *profile_dir, *user_data_dir, *env_dir, *env_data_dir;
++
++            profile_dir = g_build_filename ("/nix/var/nix/profiles/per-user", user, NULL);
++            user_data_dir = g_build_filename (profile_dir, "profile", "share", NULL);
++            user_profile_dir = desktop_file_dir_new (user_data_dir);
++            user_profile_dir->nix_profile_watch_dir = profile_dir;
++
++            env_dir = g_build_filename ("/etc/profiles/per-user", NULL);
++            env_data_dir = g_build_filename (env_dir, user, "share", NULL);
++            user_env_dir = desktop_file_dir_new (env_data_dir);
++            user_env_dir->nix_profile_watch_dir = env_dir;
++
++            g_ptr_array_add (desktop_file_dirs, desktop_file_dir_ref (user_profile_dir));
++            g_ptr_array_add (desktop_file_dirs, desktop_file_dir_ref (user_env_dir));
++            g_free (user_data_dir);
++            g_free (env_data_dir);
++          }
++      }
++
+       /* The list of directories will never change after this, unless
+        * g_get_user_config_dir() changes due to %G_TEST_OPTION_ISOLATE_DIRS. */
+       desktop_file_dirs_config_dir = user_config_dir;
diff --git a/pkgs/by-name/gl/glib/gobject_init_on_demand.patch b/pkgs/by-name/gl/glib/gobject_init_on_demand.patch
new file mode 100644
index 000000000000..d72d0b61dca2
--- /dev/null
+++ b/pkgs/by-name/gl/glib/gobject_init_on_demand.patch
@@ -0,0 +1,87 @@
+--- glib-source/gobject/gtype.c	2016-08-17 17:20:47.000000000 +0200
++++ glib-source/gobject/gtype.c	2016-09-01 21:56:31.777406646 +0200
+@@ -209,6 +209,9 @@
+ static gboolean				type_node_is_a_L		(TypeNode		*node,
+ 									 TypeNode		*iface_node);
+ 
++#if !defined(__GLIBC__)
++static void gobject_init (void);
++#endif
+ 
+ /* --- enumeration --- */
+ 
+@@ -2631,7 +2634,10 @@
+ 			     GTypeFlags			 flags)
+ {
+   TypeNode *node;
+-  
++ 
++#if !defined(__GLIBC__)
++  gobject_init();
++#endif 
+   g_assert_type_system_initialized ();
+   g_return_val_if_fail (type_id > 0, 0);
+   g_return_val_if_fail (type_name != NULL, 0);
+@@ -2749,6 +2755,9 @@
+   TypeNode *pnode, *node;
+   GType type = 0;
+   
++#if !defined(__GLIBC__)
++  gobject_init();
++#endif 
+   g_assert_type_system_initialized ();
+   g_return_val_if_fail (parent_type > 0, 0);
+   g_return_val_if_fail (type_name != NULL, 0);
+@@ -2804,6 +2813,9 @@
+   TypeNode *pnode, *node;
+   GType type;
+   
++#if !defined(__GLIBC__)
++  gobject_init();
++#endif 
+   g_assert_type_system_initialized ();
+   g_return_val_if_fail (parent_type > 0, 0);
+   g_return_val_if_fail (type_name != NULL, 0);
+@@ -3319,6 +3331,9 @@
+ {
+   TypeNode *node;
+   
++#if !defined(__GLIBC__)
++  gobject_init();
++#endif 
+   g_assert_type_system_initialized ();
+   
+   node = lookup_type_node_I (type);
+@@ -4343,6 +4358,9 @@
+ void
+ g_type_init_with_debug_flags (GTypeDebugFlags debug_flags)
+ {
++#if !defined(__GLIBC__)
++  gobject_init();
++#endif 
+   g_assert_type_system_initialized ();
+ 
+   if (debug_flags)
+@@ -4361,6 +4379,9 @@
+ void
+ g_type_init (void)
+ {
++#if !defined(__GLIBC__)
++  gobject_init();
++#endif 
+   g_assert_type_system_initialized ();
+ }
+ 
+@@ -4372,6 +4393,12 @@
+   TypeNode *node;
+   GType type;
+ 
++#if !defined(__GLIBC__)
++  static int gobject_initialized = 0;
++  if (gobject_initialized)
++    return;
++  gobject_initialized = 1;
++#endif
+   /* Ensure GLib is initialized first, see
+    * https://bugzilla.gnome.org/show_bug.cgi?id=756139
+    */
diff --git a/pkgs/by-name/gl/glib/package.nix b/pkgs/by-name/gl/glib/package.nix
new file mode 100644
index 000000000000..53cb4efe2f13
--- /dev/null
+++ b/pkgs/by-name/gl/glib/package.nix
@@ -0,0 +1,419 @@
+{
+  config,
+  lib,
+  stdenv,
+  fetchurl,
+  gettext,
+  meson,
+  ninja,
+  pkg-config,
+  perl,
+  python3,
+  python3Packages,
+  libiconv,
+  zlib,
+  libffi,
+  pcre2,
+  elfutils,
+  gnome,
+  libselinux,
+  bash,
+  gnum4,
+  libxslt,
+  docutils,
+  gi-docgen,
+  # use util-linuxMinimal to avoid circular dependency (util-linux, systemd, glib)
+  util-linuxMinimal ? null,
+  buildPackages,
+
+  # this is just for tests (not in the closure of any regular package)
+  dbus,
+  tzdata,
+  desktop-file-utils,
+  shared-mime-info,
+  darwin,
+  makeHardcodeGsettingsPatch,
+  testers,
+  gobject-introspection,
+  libsystemtap,
+  libsysprof-capture,
+  mesonEmulatorHook,
+  withIntrospection ?
+    stdenv.hostPlatform.emulatorAvailable buildPackages
+    && lib.meta.availableOn stdenv.hostPlatform gobject-introspection
+    && stdenv.hostPlatform.isLittleEndian == stdenv.buildPlatform.isLittleEndian,
+}:
+
+assert stdenv.hostPlatform.isLinux -> util-linuxMinimal != null;
+
+let
+  gobject-introspection' = buildPackages.gobject-introspection.override {
+    propagateFullGlib = false;
+    # Avoid introducing cairo, which enables gobjectSupport by default.
+    x11Support = false;
+  };
+
+  librarySuffix =
+    if (stdenv.hostPlatform.extensions.library == ".so") then
+      "2.0.so.0"
+    else if (stdenv.hostPlatform.extensions.library == ".dylib") then
+      "2.0.0.dylib"
+    else if (stdenv.hostPlatform.extensions.library == ".a") then
+      "2.0.a"
+    else if (stdenv.hostPlatform.extensions.library == ".dll") then
+      "2.0-0.dll"
+    else
+      "2.0-0.lib";
+
+  systemtap' = buildPackages.linuxPackages.systemtap.override { withStap = false; };
+
+  withDtrace =
+    lib.meta.availableOn stdenv.buildPlatform systemtap'
+    &&
+      # dtrace support requires sys/sdt.h header
+      lib.meta.availableOn stdenv.hostPlatform libsystemtap;
+in
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "glib";
+  version = "2.82.1";
+
+  outputs = [
+    "bin"
+    "out"
+    "dev"
+    "devdoc"
+  ];
+
+  setupHook = ./setup-hook.sh;
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/glib/${lib.versions.majorMinor finalAttrs.version}/glib-${finalAttrs.version}.tar.xz";
+    hash = "sha256-R4Y0RAv1LuTsRCjVWHhzmMC+awQ8UhvrMIM0s9tEiaY=";
+  };
+
+  patches =
+    lib.optionals stdenv.hostPlatform.isDarwin [
+      ./darwin-compilation.patch
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isMusl [
+      ./quark_init_on_demand.patch
+      ./gobject_init_on_demand.patch
+    ]
+    ++ [
+      # This patch lets GLib's GDesktopAppInfo API watch and notice changes
+      # to the Nix user and system profiles.  That way, the list of available
+      # applications shown by the desktop environment is immediately updated
+      # when the user installs or removes any
+      # (see <https://issues.guix.gnu.org/35594>).
+
+      # It does so by monitoring /nix/var/nix/profiles (for changes to the system
+      # profile) and /nix/var/nix/profiles/per-user/USER (for changes to the user
+      # profile) as well as /etc/profiles/per-user (for chanes to the user
+      # environment profile) and crawling their share/applications sub-directory when
+      # changes happen.
+      ./glib-appinfo-watch.patch
+
+      ./schema-override-variable.patch
+
+      # Add support for Pantheon’s terminal emulator.
+      ./elementary-terminal-support.patch
+
+      # GLib contains many binaries used for different purposes;
+      # we will install them to different outputs:
+      # 1. Tools for desktop environment and introspection ($bin)
+      #    * gapplication (non-darwin)
+      #    * gdbus
+      #    * gi-compile-repository
+      #    * gi-decompile-typelib
+      #    * gi-inspect-typelib
+      #    * gio
+      #    * gio-launch-desktop (symlink to $out)
+      #    * gsettings
+      # 2. Development/build tools ($dev)
+      #    * gdbus-codegen
+      #    * gio-querymodules
+      #    * glib-compile-resources
+      #    * glib-compile-schemas
+      #    * glib-genmarshal
+      #    * glib-gettextize
+      #    * glib-mkenums
+      #    * gobject-query
+      #    * gresource
+      #    * gtester
+      #    * gtester-report
+      # 3. Tools for desktop environment that cannot go to $bin due to $out depending on them ($out)
+      #    * gio-launch-desktop
+      ./split-dev-programs.patch
+
+      # Tell Meson to install gdb scripts next to the lib
+      # GDB only looks there and in ${gdb}/share/gdb/auto-load,
+      # and by default meson installs in to $out/share/gdb/auto-load
+      # which does not help
+      ./gdb_script.patch
+    ];
+
+  strictDeps = true;
+
+  buildInputs =
+    [
+      finalAttrs.setupHook
+    ]
+    ++ lib.optionals (!stdenv.hostPlatform.isFreeBSD) [
+      libsysprof-capture
+    ]
+    ++ [
+      pcre2
+    ]
+    ++ lib.optionals (!stdenv.hostPlatform.isWindows) [
+      bash
+      gnum4 # install glib-gettextize and m4 macros for other apps to use
+    ]
+    ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform elfutils) [
+      elfutils
+    ]
+    ++ lib.optionals withDtrace [
+      libsystemtap
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      libselinux
+      util-linuxMinimal # for libmount
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin (
+      with darwin.apple_sdk.frameworks;
+      [
+        AppKit
+        Carbon
+        Cocoa
+        CoreFoundation
+        CoreServices
+        Foundation
+      ]
+    );
+
+  depsBuildBuild = [
+    pkg-config # required to find native gi-docgen
+  ];
+
+  nativeBuildInputs =
+    [
+      docutils # for rst2man, rst2html5
+      meson
+      ninja
+      pkg-config
+      perl
+      python3
+      python3Packages.packaging # mostly used to make meson happy
+      python3Packages.wrapPython # for patchPythonScript
+      gettext
+      libxslt
+    ]
+    ++ lib.optionals withIntrospection [
+      gi-docgen
+      gobject-introspection'
+    ]
+    ++ lib.optionals (withIntrospection && !stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
+      mesonEmulatorHook
+    ]
+    ++ lib.optionals withDtrace [
+      systemtap' # for dtrace
+    ];
+
+  propagatedBuildInputs = [
+    zlib
+    libffi
+    gettext
+    libiconv
+  ];
+
+  nativeCheckInputs = [
+    tzdata
+    desktop-file-utils
+    shared-mime-info
+  ];
+
+  mesonFlags =
+    [
+      "-Dglib_debug=disabled" # https://gitlab.gnome.org/GNOME/glib/-/issues/3421#note_2206315
+      "-Ddocumentation=true" # gvariant specification can be built without gi-docgen
+      (lib.mesonEnable "dtrace" withDtrace)
+      (lib.mesonEnable "systemtap" withDtrace) # requires dtrace option to be enabled
+      "-Dnls=enabled"
+      "-Ddevbindir=${placeholder "dev"}/bin"
+      (lib.mesonEnable "introspection" withIntrospection)
+      # FIXME: Fails when linking target glib/tests/libconstructor-helper.so
+      # relocation R_X86_64_32 against hidden symbol `__TMC_END__' can not be used when making a shared object
+      "-Dtests=${lib.boolToString (!stdenv.hostPlatform.isStatic)}"
+    ]
+    ++ lib.optionals (!lib.meta.availableOn stdenv.hostPlatform elfutils) [
+      "-Dlibelf=disabled"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isFreeBSD [
+      "-Db_lundef=false"
+      "-Dxattr=false"
+      "-Dsysprof=disabled" # sysprof-capture does not build on FreeBSD
+    ];
+
+  env = {
+    NIX_CFLAGS_COMPILE = toString [
+      "-Wno-error=nonnull"
+      # Default for release buildtype but passed manually because
+      # we're using plain
+      "-DG_DISABLE_CAST_CHECKS"
+    ];
+  };
+
+  postPatch =
+    ''
+      patchShebangs glib/gen-unicode-tables.pl
+      patchShebangs glib/tests/gen-casefold-txt.py
+      patchShebangs glib/tests/gen-casemap-txt.py
+      patchShebangs tools/gen-visibility-macros.py
+      patchShebangs tests
+
+      # Needs machine-id, comment the test
+      sed -e '/\/gdbus\/codegen-peer-to-peer/ s/^\/*/\/\//' -i gio/tests/gdbus-peer.c
+      sed -e '/g_test_add_func/ s/^\/*/\/\//' -i gio/tests/gdbus-address-get-session.c
+      # All gschemas fail to pass the test, upstream bug?
+      sed -e '/g_test_add_data_func/ s/^\/*/\/\//' -i gio/tests/gschema-compile.c
+      # Cannot reproduce the failing test_associations on hydra
+      sed -e '/\/appinfo\/associations/d' -i gio/tests/appinfo.c
+      # Needed because of libtool wrappers
+      sed -e '/g_subprocess_launcher_set_environ (launcher, envp);/a g_subprocess_launcher_setenv (launcher, "PATH", g_getenv("PATH"), TRUE);' -i gio/tests/gsubprocess.c
+    ''
+    + lib.optionalString stdenv.hostPlatform.isWindows ''
+      substituteInPlace gio/win32/meson.build \
+        --replace "libintl, " ""
+    '';
+
+  postConfigure = ''
+    patchShebangs gio/gdbus-2.0/codegen/gdbus-codegen gobject/glib-{genmarshal,mkenums}
+  '';
+
+  DETERMINISTIC_BUILD = 1;
+
+  postInstall = ''
+    moveToOutput "share/glib-2.0" "$dev"
+    moveToOutput "share/glib-2.0/gdb" "$out"
+    substituteInPlace "$dev/bin/gdbus-codegen" --replace "$out" "$dev"
+    sed -i "$dev/bin/glib-gettextize" -e "s|^gettext_dir=.*|gettext_dir=$dev/share/glib-2.0/gettext|"
+
+    # This file is *included* in gtk3 and would introduce runtime reference via __FILE__.
+    sed '1i#line 1 "glib-${finalAttrs.version}/include/glib-2.0/gobject/gobjectnotifyqueue.c"' \
+      -i "$dev"/include/glib-2.0/gobject/gobjectnotifyqueue.c
+    for i in $bin/bin/*; do
+      moveToOutput "share/bash-completion/completions/''${i##*/}" "$bin"
+    done
+    for i in $dev/bin/*; do
+      moveToOutput "share/bash-completion/completions/''${i##*/}" "$dev"
+    done
+  '';
+
+  preFixup = lib.optionalString (!stdenv.hostPlatform.isStatic) ''
+    buildPythonPath ${python3Packages.packaging}
+    patchPythonScript "$dev/share/glib-2.0/codegen/utils.py"
+  '';
+
+  # Move man pages to the same output as their binaries (needs to be
+  # done after preFixupHooks which moves man pages too - in
+  # _multioutDocs)
+  postFixup = ''
+    for i in $dev/bin/*; do
+      moveToOutput "share/man/man1/''${i##*/}.1.*" "$dev"
+    done
+
+    # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
+    moveToOutput "share/doc" "$devdoc"
+  '';
+
+  # Conditional necessary to break infinite recursion with passthru.tests
+  preCheck = lib.optionalString finalAttrs.finalPackage.doCheck or config.doCheckByDefault or false ''
+    export LD_LIBRARY_PATH="$NIX_BUILD_TOP/glib-${finalAttrs.version}/glib/.libs''${LD_LIBRARY_PATH:+:}$LD_LIBRARY_PATH"
+    export TZDIR="${tzdata}/share/zoneinfo"
+    export XDG_CACHE_HOME="$TMP"
+    export XDG_RUNTIME_HOME="$TMP"
+    export HOME="$TMP"
+    export XDG_DATA_DIRS="${desktop-file-utils}/share:${shared-mime-info}/share"
+    export G_TEST_DBUS_DAEMON="${dbus}/bin/dbus-daemon"
+
+    # pkg_config_tests expects a PKG_CONFIG_PATH that points to meson-private, wrapped pkg-config
+    # tries to be clever and picks up the wrong glib at the end.
+    export PATH="${buildPackages.pkg-config-unwrapped}/bin:$PATH:$(pwd)/gobject"
+    echo "PATH=$PATH"
+
+    # Our gobject-introspection patches make the shared library paths absolute
+    # in the GIR files. When running tests, the library is not yet installed,
+    # though, so we need to replace the absolute path with a local one during build.
+    # We are using a symlink that we will delete before installation.
+    mkdir -p $out/lib
+    ln -s $PWD/gobject/libgobject-${librarySuffix} $out/lib/libgobject-${librarySuffix}
+    ln -s $PWD/gio/libgio-${librarySuffix} $out/lib/libgio-${librarySuffix}
+    ln -s $PWD/glib/libglib-${librarySuffix} $out/lib/libglib-${librarySuffix}
+  '';
+
+  postCheck = ''
+    rm $out/lib/libgobject-${librarySuffix}
+    rm $out/lib/libgio-${librarySuffix}
+    rm $out/lib/libglib-${librarySuffix}
+  '';
+
+  separateDebugInfo = stdenv.hostPlatform.isLinux;
+
+  passthru = rec {
+    gioModuleDir = "lib/gio/modules";
+
+    makeSchemaDataDirPath = dir: name: "${dir}/share/gsettings-schemas/${name}";
+    makeSchemaPath = dir: name: "${makeSchemaDataDirPath dir name}/glib-2.0/schemas";
+    getSchemaPath = pkg: makeSchemaPath pkg pkg.name;
+    getSchemaDataDirPath = pkg: makeSchemaDataDirPath pkg pkg.name;
+
+    tests = {
+      withChecks = finalAttrs.finalPackage.overrideAttrs (_: {
+        doCheck = true;
+      });
+      pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+    };
+
+    updateScript = gnome.updateScript {
+      packageName = "glib";
+      versionPolicy = "odd-unstable";
+    };
+
+    mkHardcodeGsettingsPatch =
+      {
+        src,
+        glib-schema-to-var,
+      }:
+      builtins.trace
+        "glib.mkHardcodeGsettingsPatch is deprecated, please use makeHardcodeGsettingsPatch instead"
+        (makeHardcodeGsettingsPatch {
+          inherit src;
+          schemaIdToVariableMapping = glib-schema-to-var;
+        });
+  };
+
+  meta = with lib; {
+    description = "C library of programming buildings blocks";
+    homepage = "https://gitlab.gnome.org/GNOME/glib";
+    license = licenses.lgpl21Plus;
+    maintainers =
+      teams.gnome.members
+      ++ (with maintainers; [
+        lovek323
+        raskin
+      ]);
+    pkgConfigModules = [
+      "gio-2.0"
+      "gobject-2.0"
+      "gthread-2.0"
+    ];
+    platforms = platforms.unix ++ platforms.windows;
+
+    longDescription = ''
+      GLib provides the core application building blocks for libraries
+      and applications written in C.  It provides the core object
+      system used in GNOME, the main loop implementation, and a large
+      set of utility functions for strings and common data structures.
+    '';
+  };
+})
diff --git a/pkgs/by-name/gl/glib/quark_init_on_demand.patch b/pkgs/by-name/gl/glib/quark_init_on_demand.patch
new file mode 100644
index 000000000000..168086484314
--- /dev/null
+++ b/pkgs/by-name/gl/glib/quark_init_on_demand.patch
@@ -0,0 +1,33 @@
+--- glib-source/glib/gquark.c	2016-08-17 17:20:47.000000000 +0200
++++ glib-source/glib/gquark.c	2016-08-30 07:49:13.298234757 +0200
+@@ -57,6 +57,9 @@
+ void
+ g_quark_init (void)
+ {
++  if (quark_ht)
++    return;
++
+   g_assert (quark_seq_id == 0);
+   quark_ht = g_hash_table_new (g_str_hash, g_str_equal);
+   quarks = g_new (gchar*, QUARK_BLOCK_SIZE);
+@@ -138,9 +141,12 @@
+     return 0;
+ 
+   G_LOCK (quark_global);
++#if !defined(__GLIBC__)
++  g_quark_init ();
++#endif
+   quark = GPOINTER_TO_UINT (g_hash_table_lookup (quark_ht, string));
+   G_UNLOCK (quark_global);
+
+   return quark;
+ }
+ 
+@@ -280,6 +286,7 @@
+   GQuark quark;
+   gchar **quarks_new;
+ 
++  g_quark_init ();
+   if (quark_seq_id % QUARK_BLOCK_SIZE == 0)
+     {
+       quarks_new = g_new (gchar*, quark_seq_id + QUARK_BLOCK_SIZE);
diff --git a/pkgs/by-name/gl/glib/schema-override-variable.patch b/pkgs/by-name/gl/glib/schema-override-variable.patch
new file mode 100644
index 000000000000..84d3e93730a5
--- /dev/null
+++ b/pkgs/by-name/gl/glib/schema-override-variable.patch
@@ -0,0 +1,14 @@
+diff --git a/gio/gsettingsschema.c b/gio/gsettingsschema.c
+index b1918657d..504ff97c4 100644
+--- a/gio/gsettingsschema.c
++++ b/gio/gsettingsschema.c
+@@ -356,6 +356,9 @@ initialise_schema_sources (void)
+ 
+       try_prepend_data_dir (g_get_user_data_dir ());
+ 
++      if (!is_setuid && (path = g_getenv ("NIX_GSETTINGS_OVERRIDES_DIR")) != NULL)
++        try_prepend_dir (path);
++
+       /* Disallow loading extra schemas if running as setuid, as that could
+        * allow reading privileged files. */
+       if (!is_setuid && (path = g_getenv ("GSETTINGS_SCHEMA_DIR")) != NULL)
diff --git a/pkgs/by-name/gl/glib/setup-hook.sh b/pkgs/by-name/gl/glib/setup-hook.sh
new file mode 100644
index 000000000000..9eabf8a679a9
--- /dev/null
+++ b/pkgs/by-name/gl/glib/setup-hook.sh
@@ -0,0 +1,34 @@
+make_glib_find_gsettings_schemas() {
+    # For packages that need gschemas of other packages (e.g. empathy)
+    for maybe_dir in "$1"/share/gsettings-schemas/*; do
+        if [[ -d "$maybe_dir/glib-2.0/schemas" ]]; then
+            addToSearchPath GSETTINGS_SCHEMAS_PATH "$maybe_dir"
+        fi
+    done
+}
+addEnvHooks "$targetOffset" make_glib_find_gsettings_schemas
+
+# Install gschemas, if any, in a package-specific directory
+glibPreInstallPhase() {
+  makeFlagsArray+=("gsettingsschemadir=${!outputLib}/share/gsettings-schemas/$name/glib-2.0/schemas/")
+}
+appendToVar preInstallPhases glibPreInstallPhase
+
+glibPreFixupPhase() {
+    # Move gschemas in case the install flag didn't help
+    if [ -d "$prefix/share/glib-2.0/schemas" ]; then
+        mkdir -p "${!outputLib}/share/gsettings-schemas/$name/glib-2.0"
+        mv "$prefix/share/glib-2.0/schemas" "${!outputLib}/share/gsettings-schemas/$name/glib-2.0/"
+    fi
+
+    addToSearchPath GSETTINGS_SCHEMAS_PATH "${!outputLib}/share/gsettings-schemas/$name"
+}
+
+# gappsWrapperArgsHook expects GSETTINGS_SCHEMAS_PATH variable to be set by this.
+# Until we have dependency mechanism in generic builder, we need to use this ugly hack.
+if [[ " ${preFixupPhases:-} " =~ " gappsWrapperArgsHook " ]]; then
+    preFixupPhases+=" "
+    preFixupPhases="${preFixupPhases/ gappsWrapperArgsHook / glibPreFixupPhase gappsWrapperArgsHook }"
+else
+    preFixupPhases+=" glibPreFixupPhase"
+fi
diff --git a/pkgs/by-name/gl/glib/split-dev-programs.patch b/pkgs/by-name/gl/glib/split-dev-programs.patch
new file mode 100644
index 000000000000..078fc6a7f342
--- /dev/null
+++ b/pkgs/by-name/gl/glib/split-dev-programs.patch
@@ -0,0 +1,214 @@
+diff --git a/gio/gdbus-2.0/codegen/meson.build b/gio/gdbus-2.0/codegen/meson.build
+index 6d19cd4ba..0205e5074 100644
+--- a/gio/gdbus-2.0/codegen/meson.build
++++ b/gio/gdbus-2.0/codegen/meson.build
+@@ -20,7 +20,7 @@ gdbus_codegen_conf.set('DATADIR', glib_datadir)
+ # Install gdbus-codegen executable
+ gdbus_codegen = configure_file(input : 'gdbus-codegen.in',
+   output : 'gdbus-codegen',
+-  install_dir : get_option('bindir'),
++  install_dir : get_option('devbindir'),
+   install_tag : 'bin-devel',
+   configuration : gdbus_codegen_conf
+ )
+diff --git a/gio/meson.build b/gio/meson.build
+index 59c2b0fc0..87cbb8229 100644
+--- a/gio/meson.build
++++ b/gio/meson.build
+@@ -885,14 +885,15 @@ pkg.generate(libgio,
+   variables : [
+     'schemasdir=' + '${datadir}' / schemas_subdir,
+     'dtdsdir=' + '${datadir}' / dtds_subdir,
++    'devbindir=' + get_option('devbindir'),
+     'giomoduledir=' + pkgconfig_giomodulesdir,
+     'gio=' + '${bindir}' / 'gio',
+-    'gio_querymodules=' + pkgconfig_multiarch_bindir / 'gio-querymodules',
+-    'glib_compile_schemas=' + pkgconfig_multiarch_bindir / 'glib-compile-schemas',
+-    'glib_compile_resources=' + '${bindir}' / 'glib-compile-resources',
++    'gio_querymodules=' + '${devbindir}' / 'gio-querymodules',
++    'glib_compile_schemas=' + '${devbindir}' / 'glib-compile-schemas',
++    'glib_compile_resources=' + '${devbindir}' / 'glib-compile-resources',
+     'gdbus=' + '${bindir}' /'gdbus',
+-    'gdbus_codegen=' + '${bindir}' / 'gdbus-codegen',
+-    'gresource=' + '${bindir}' / 'gresource',
++    'gdbus_codegen=' + '${devbindir}' / 'gdbus-codegen',
++    'gresource=' + '${devbindir}' / 'gresource',
+     'gsettings=' + '${bindir}' / 'gsettings',
+   ],
+   version : glib_version,
+@@ -995,6 +996,7 @@ gio_tool = executable('gio', gio_tool_sources,
+ 
+ executable('gresource', 'gresource-tool.c',
+   install : true,
++  install_dir : get_option('devbindir'),
+   install_tag : 'bin',
+   # intl.lib is not compatible with SAFESEH
+   link_args : noseh_link_args,
+@@ -1002,7 +1004,7 @@ executable('gresource', 'gresource-tool.c',
+ 
+ gio_querymodules = executable('gio-querymodules', 'gio-querymodules.c', 'giomodule-priv.c',
+   install : true,
+-  install_dir : multiarch_bindir,
++  install_dir : get_option('devbindir'),
+   install_tag : 'bin',
+   c_args : gio_c_args,
+   # intl.lib is not compatible with SAFESEH
+@@ -1012,7 +1014,7 @@ gio_querymodules = executable('gio-querymodules', 'gio-querymodules.c', 'giomodu
+ glib_compile_schemas = executable('glib-compile-schemas',
+   ['glib-compile-schemas.c'],
+   install : true,
+-  install_dir : multiarch_bindir,
++  install_dir : get_option('devbindir'),
+   install_tag : 'bin',
+   # intl.lib is not compatible with SAFESEH
+   link_args : noseh_link_args,
+@@ -1021,6 +1023,7 @@ glib_compile_schemas = executable('glib-compile-schemas',
+ glib_compile_resources = executable('glib-compile-resources',
+   [gconstructor_as_data_h, 'glib-compile-resources.c'],
+   install : true,
++  install_dir : get_option('devbindir'),
+   install_tag : 'bin-devel',
+   c_args : gio_c_args,
+   # intl.lib is not compatible with SAFESEH
+diff --git a/gio/tests/meson.build b/gio/tests/meson.build
+index 232ecca5e..e292927ac 100644
+--- a/gio/tests/meson.build
++++ b/gio/tests/meson.build
+@@ -1182,16 +1182,18 @@ if have_bash and have_pkg_config
+ 
+   gio_binaries = [
+     'gio',
+-    'glib-compile-resources',
+     'gdbus',
+-    'gdbus-codegen',
+-    'gresource',
+     'gsettings',
+   ]
+-  gio_multiarch_binaries = [
++  gio_dev_binaries = [
++    'glib-compile-resources',
++    'gdbus-codegen',
++    'gresource',
+     'gio-querymodules',
+     'glib-compile-schemas',
+   ]
++  gio_multiarch_binaries = [
++  ]
+ 
+   foreach binary: gio_binaries
+     pkg_config_tests += [
+@@ -1200,6 +1202,13 @@ if have_bash and have_pkg_config
+         prefix / get_option('bindir') / binary)
+     ]
+   endforeach
++  foreach binary: gio_dev_binaries
++    pkg_config_tests += [
++      'test "$(pkg-config --variable=@0@ gio-2.0)" = "@1@"'.format(
++        binary.underscorify(),
++        prefix / get_option('devbindir') / binary)
++    ]
++  endforeach
+ 
+   foreach binary: gio_multiarch_binaries
+     pkg_config_tests += [
+diff --git a/glib/meson.build b/glib/meson.build
+index d2efebadc..eb9fa5b2f 100644
+--- a/glib/meson.build
++++ b/glib/meson.build
+@@ -447,9 +447,10 @@ pkg.generate(libglib,
+   subdirs : ['glib-2.0'],
+   extra_cflags : ['-I${libdir}/glib-2.0/include'] + win32_cflags,
+   variables : [
+-    'glib_genmarshal=' + '${bindir}' / 'glib-genmarshal',
+-    'gobject_query=' + '${bindir}' / 'gobject-query',
+-    'glib_mkenums=' + '${bindir}' / 'glib-mkenums',
++    'devbindir=' + get_option('devbindir'),
++    'glib_genmarshal=' + '${devbindir}' / 'glib-genmarshal',
++    'gobject_query=' + '${devbindir}' / 'gobject-query',
++    'glib_mkenums=' + '${devbindir}' / 'glib-mkenums',
+     'glib_valgrind_suppressions=' + '${datadir}' /
+       valgrind_suppression_file_install_subdir /
+       fs.name(valgrind_suppression_file),
+@@ -490,6 +491,7 @@ if host_system == 'windows'
+ else
+   gtester = executable('gtester', 'gtester.c',
+     install : true,
++    install_dir : get_option('devbindir'),
+     install_tag : 'bin-devel',
+     c_args : ['-UG_DISABLE_ASSERT'],
+     include_directories : configinc,
+@@ -505,7 +507,7 @@ report_conf.set('PYTHON', python_name)
+ configure_file(
+   input: 'gtester-report.in',
+   output: 'gtester-report',
+-  install_dir: get_option('bindir'),
++  install_dir: get_option('devbindir'),
+   install_tag : 'bin-devel',
+   configuration: report_conf,
+   install_mode: 'rwxr-xr-x'
+diff --git a/glib/tests/meson.build b/glib/tests/meson.build
+index f6efc593a..5522dcb96 100644
+--- a/glib/tests/meson.build
++++ b/glib/tests/meson.build
+@@ -568,9 +568,9 @@ if have_bash and have_pkg_config
+         'test "$(pkg-config --variable=datadir glib-2.0)" = "@0@"'.format(
+           prefix / get_option('datadir')),
+         'test "$(pkg-config --variable=gobject_query glib-2.0)" = "@0@"'.format(
+-          prefix / get_option('bindir') / 'gobject-query'),
++          prefix / get_option('devbindir') / 'gobject-query'),
+         'test "$(pkg-config --variable=glib_mkenums glib-2.0)" = "@0@"'.format(
+-          prefix / get_option('bindir') / 'glib-mkenums'),
++          prefix / get_option('devbindir') / 'glib-mkenums'),
+         'test "$(pkg-config --variable=glib_valgrind_suppressions glib-2.0)" = "@0@"'.format(
+           prefix / get_option('datadir') /
+           valgrind_suppression_file_install_subdir / fs.name(valgrind_suppression_file)),
+diff --git a/gobject/meson.build b/gobject/meson.build
+index 2129aaf8a..da8462428 100644
+--- a/gobject/meson.build
++++ b/gobject/meson.build
+@@ -94,7 +94,7 @@ foreach tool: python_tools
+     input : tool + '.in',
+     output : tool,
+     configuration : python_tools_conf,
+-    install_dir : glib_bindir,
++    install_dir : get_option('devbindir'),
+     install_tag : 'bin-devel',
+   )
+ 
+@@ -172,6 +172,7 @@ meson.override_dependency('gobject-2.0', libgobject_dep)
+ 
+ gobject_query = executable('gobject-query', 'gobject-query.c',
+   install : true,
++  install_dir : get_option('devbindir'),
+   install_tag : 'bin-devel',
+   dependencies : [libglib_dep, libgobject_dep])
+ 
+diff --git a/meson.options b/meson.options
+index 69a2135bc..cfe14bb09 100644
+--- a/meson.options
++++ b/meson.options
+@@ -4,6 +4,11 @@ option('runtime_libdir',
+        description : 'install runtime libraries relative to libdir',
+        deprecated: true)
+ 
++option('devbindir',
++       type : 'string',
++       value : '',
++       description : 'bindir for development tools')
++
+ option('charsetalias_dir',
+        type : 'string',
+        value : '',
+diff --git a/tools/meson.build b/tools/meson.build
+index 257312ebf..f8315392b 100644
+--- a/tools/meson.build
++++ b/tools/meson.build
+@@ -8,7 +8,7 @@ if have_sh
+   gettextize_conf.set('datarootdir', glib_datadir)
+   gettextize_conf.set('datadir', glib_datadir)
+   configure_file(input : 'glib-gettextize.in',
+-    install_dir : glib_bindir,
++    install_dir : get_option('devbindir'),
+     install_tag : 'bin-devel',
+     output : 'glib-gettextize',
+     configuration : gettextize_conf)
diff --git a/pkgs/development/libraries/glib/darwin-compilation.patch b/pkgs/development/libraries/glib/darwin-compilation.patch
deleted file mode 100644
index f215eef798af..000000000000
--- a/pkgs/development/libraries/glib/darwin-compilation.patch
+++ /dev/null
@@ -1,24 +0,0 @@
-Fix compilation on Mac OS X with gcc 4.8.
-
-diff -ru glib-2.40.0-orig/gio/gdummyfile.c glib-2.40.0/gio/gdummyfile.c
---- glib-2.40.0-orig/gio/gdummyfile.c   2014-02-03 18:40:41.000000000 +0100
-+++ glib-2.40.0/gio/gdummyfile.c        2014-07-15 10:58:31.000000000 +0200
-@@ -454,7 +454,8 @@
-   result = g_malloc (escaped_string_end - escaped_string + 1);
-        
-   out = result;
--  for (in = escaped_string; in < escaped_string_end; in++) 
-+  in = escaped_string;
-+  for (; in < escaped_string_end; in++) 
-     {
-       character = *in;
-       if (*in == '%') 
-@@ -551,6 +552,7 @@
-   
-   decoded->scheme = g_malloc (p - uri);
-   out = decoded->scheme;
--  for (in = uri; in < p - 1; in++)
-+  in = uri;
-+  for (; in < p - 1; in++)
-     *out++ = g_ascii_tolower (*in);
-   *out = 0;
diff --git a/pkgs/development/libraries/glib/default.nix b/pkgs/development/libraries/glib/default.nix
deleted file mode 100644
index 53cb4efe2f13..000000000000
--- a/pkgs/development/libraries/glib/default.nix
+++ /dev/null
@@ -1,419 +0,0 @@
-{
-  config,
-  lib,
-  stdenv,
-  fetchurl,
-  gettext,
-  meson,
-  ninja,
-  pkg-config,
-  perl,
-  python3,
-  python3Packages,
-  libiconv,
-  zlib,
-  libffi,
-  pcre2,
-  elfutils,
-  gnome,
-  libselinux,
-  bash,
-  gnum4,
-  libxslt,
-  docutils,
-  gi-docgen,
-  # use util-linuxMinimal to avoid circular dependency (util-linux, systemd, glib)
-  util-linuxMinimal ? null,
-  buildPackages,
-
-  # this is just for tests (not in the closure of any regular package)
-  dbus,
-  tzdata,
-  desktop-file-utils,
-  shared-mime-info,
-  darwin,
-  makeHardcodeGsettingsPatch,
-  testers,
-  gobject-introspection,
-  libsystemtap,
-  libsysprof-capture,
-  mesonEmulatorHook,
-  withIntrospection ?
-    stdenv.hostPlatform.emulatorAvailable buildPackages
-    && lib.meta.availableOn stdenv.hostPlatform gobject-introspection
-    && stdenv.hostPlatform.isLittleEndian == stdenv.buildPlatform.isLittleEndian,
-}:
-
-assert stdenv.hostPlatform.isLinux -> util-linuxMinimal != null;
-
-let
-  gobject-introspection' = buildPackages.gobject-introspection.override {
-    propagateFullGlib = false;
-    # Avoid introducing cairo, which enables gobjectSupport by default.
-    x11Support = false;
-  };
-
-  librarySuffix =
-    if (stdenv.hostPlatform.extensions.library == ".so") then
-      "2.0.so.0"
-    else if (stdenv.hostPlatform.extensions.library == ".dylib") then
-      "2.0.0.dylib"
-    else if (stdenv.hostPlatform.extensions.library == ".a") then
-      "2.0.a"
-    else if (stdenv.hostPlatform.extensions.library == ".dll") then
-      "2.0-0.dll"
-    else
-      "2.0-0.lib";
-
-  systemtap' = buildPackages.linuxPackages.systemtap.override { withStap = false; };
-
-  withDtrace =
-    lib.meta.availableOn stdenv.buildPlatform systemtap'
-    &&
-      # dtrace support requires sys/sdt.h header
-      lib.meta.availableOn stdenv.hostPlatform libsystemtap;
-in
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "glib";
-  version = "2.82.1";
-
-  outputs = [
-    "bin"
-    "out"
-    "dev"
-    "devdoc"
-  ];
-
-  setupHook = ./setup-hook.sh;
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/glib/${lib.versions.majorMinor finalAttrs.version}/glib-${finalAttrs.version}.tar.xz";
-    hash = "sha256-R4Y0RAv1LuTsRCjVWHhzmMC+awQ8UhvrMIM0s9tEiaY=";
-  };
-
-  patches =
-    lib.optionals stdenv.hostPlatform.isDarwin [
-      ./darwin-compilation.patch
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isMusl [
-      ./quark_init_on_demand.patch
-      ./gobject_init_on_demand.patch
-    ]
-    ++ [
-      # This patch lets GLib's GDesktopAppInfo API watch and notice changes
-      # to the Nix user and system profiles.  That way, the list of available
-      # applications shown by the desktop environment is immediately updated
-      # when the user installs or removes any
-      # (see <https://issues.guix.gnu.org/35594>).
-
-      # It does so by monitoring /nix/var/nix/profiles (for changes to the system
-      # profile) and /nix/var/nix/profiles/per-user/USER (for changes to the user
-      # profile) as well as /etc/profiles/per-user (for chanes to the user
-      # environment profile) and crawling their share/applications sub-directory when
-      # changes happen.
-      ./glib-appinfo-watch.patch
-
-      ./schema-override-variable.patch
-
-      # Add support for Pantheon’s terminal emulator.
-      ./elementary-terminal-support.patch
-
-      # GLib contains many binaries used for different purposes;
-      # we will install them to different outputs:
-      # 1. Tools for desktop environment and introspection ($bin)
-      #    * gapplication (non-darwin)
-      #    * gdbus
-      #    * gi-compile-repository
-      #    * gi-decompile-typelib
-      #    * gi-inspect-typelib
-      #    * gio
-      #    * gio-launch-desktop (symlink to $out)
-      #    * gsettings
-      # 2. Development/build tools ($dev)
-      #    * gdbus-codegen
-      #    * gio-querymodules
-      #    * glib-compile-resources
-      #    * glib-compile-schemas
-      #    * glib-genmarshal
-      #    * glib-gettextize
-      #    * glib-mkenums
-      #    * gobject-query
-      #    * gresource
-      #    * gtester
-      #    * gtester-report
-      # 3. Tools for desktop environment that cannot go to $bin due to $out depending on them ($out)
-      #    * gio-launch-desktop
-      ./split-dev-programs.patch
-
-      # Tell Meson to install gdb scripts next to the lib
-      # GDB only looks there and in ${gdb}/share/gdb/auto-load,
-      # and by default meson installs in to $out/share/gdb/auto-load
-      # which does not help
-      ./gdb_script.patch
-    ];
-
-  strictDeps = true;
-
-  buildInputs =
-    [
-      finalAttrs.setupHook
-    ]
-    ++ lib.optionals (!stdenv.hostPlatform.isFreeBSD) [
-      libsysprof-capture
-    ]
-    ++ [
-      pcre2
-    ]
-    ++ lib.optionals (!stdenv.hostPlatform.isWindows) [
-      bash
-      gnum4 # install glib-gettextize and m4 macros for other apps to use
-    ]
-    ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform elfutils) [
-      elfutils
-    ]
-    ++ lib.optionals withDtrace [
-      libsystemtap
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [
-      libselinux
-      util-linuxMinimal # for libmount
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin (
-      with darwin.apple_sdk.frameworks;
-      [
-        AppKit
-        Carbon
-        Cocoa
-        CoreFoundation
-        CoreServices
-        Foundation
-      ]
-    );
-
-  depsBuildBuild = [
-    pkg-config # required to find native gi-docgen
-  ];
-
-  nativeBuildInputs =
-    [
-      docutils # for rst2man, rst2html5
-      meson
-      ninja
-      pkg-config
-      perl
-      python3
-      python3Packages.packaging # mostly used to make meson happy
-      python3Packages.wrapPython # for patchPythonScript
-      gettext
-      libxslt
-    ]
-    ++ lib.optionals withIntrospection [
-      gi-docgen
-      gobject-introspection'
-    ]
-    ++ lib.optionals (withIntrospection && !stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
-      mesonEmulatorHook
-    ]
-    ++ lib.optionals withDtrace [
-      systemtap' # for dtrace
-    ];
-
-  propagatedBuildInputs = [
-    zlib
-    libffi
-    gettext
-    libiconv
-  ];
-
-  nativeCheckInputs = [
-    tzdata
-    desktop-file-utils
-    shared-mime-info
-  ];
-
-  mesonFlags =
-    [
-      "-Dglib_debug=disabled" # https://gitlab.gnome.org/GNOME/glib/-/issues/3421#note_2206315
-      "-Ddocumentation=true" # gvariant specification can be built without gi-docgen
-      (lib.mesonEnable "dtrace" withDtrace)
-      (lib.mesonEnable "systemtap" withDtrace) # requires dtrace option to be enabled
-      "-Dnls=enabled"
-      "-Ddevbindir=${placeholder "dev"}/bin"
-      (lib.mesonEnable "introspection" withIntrospection)
-      # FIXME: Fails when linking target glib/tests/libconstructor-helper.so
-      # relocation R_X86_64_32 against hidden symbol `__TMC_END__' can not be used when making a shared object
-      "-Dtests=${lib.boolToString (!stdenv.hostPlatform.isStatic)}"
-    ]
-    ++ lib.optionals (!lib.meta.availableOn stdenv.hostPlatform elfutils) [
-      "-Dlibelf=disabled"
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isFreeBSD [
-      "-Db_lundef=false"
-      "-Dxattr=false"
-      "-Dsysprof=disabled" # sysprof-capture does not build on FreeBSD
-    ];
-
-  env = {
-    NIX_CFLAGS_COMPILE = toString [
-      "-Wno-error=nonnull"
-      # Default for release buildtype but passed manually because
-      # we're using plain
-      "-DG_DISABLE_CAST_CHECKS"
-    ];
-  };
-
-  postPatch =
-    ''
-      patchShebangs glib/gen-unicode-tables.pl
-      patchShebangs glib/tests/gen-casefold-txt.py
-      patchShebangs glib/tests/gen-casemap-txt.py
-      patchShebangs tools/gen-visibility-macros.py
-      patchShebangs tests
-
-      # Needs machine-id, comment the test
-      sed -e '/\/gdbus\/codegen-peer-to-peer/ s/^\/*/\/\//' -i gio/tests/gdbus-peer.c
-      sed -e '/g_test_add_func/ s/^\/*/\/\//' -i gio/tests/gdbus-address-get-session.c
-      # All gschemas fail to pass the test, upstream bug?
-      sed -e '/g_test_add_data_func/ s/^\/*/\/\//' -i gio/tests/gschema-compile.c
-      # Cannot reproduce the failing test_associations on hydra
-      sed -e '/\/appinfo\/associations/d' -i gio/tests/appinfo.c
-      # Needed because of libtool wrappers
-      sed -e '/g_subprocess_launcher_set_environ (launcher, envp);/a g_subprocess_launcher_setenv (launcher, "PATH", g_getenv("PATH"), TRUE);' -i gio/tests/gsubprocess.c
-    ''
-    + lib.optionalString stdenv.hostPlatform.isWindows ''
-      substituteInPlace gio/win32/meson.build \
-        --replace "libintl, " ""
-    '';
-
-  postConfigure = ''
-    patchShebangs gio/gdbus-2.0/codegen/gdbus-codegen gobject/glib-{genmarshal,mkenums}
-  '';
-
-  DETERMINISTIC_BUILD = 1;
-
-  postInstall = ''
-    moveToOutput "share/glib-2.0" "$dev"
-    moveToOutput "share/glib-2.0/gdb" "$out"
-    substituteInPlace "$dev/bin/gdbus-codegen" --replace "$out" "$dev"
-    sed -i "$dev/bin/glib-gettextize" -e "s|^gettext_dir=.*|gettext_dir=$dev/share/glib-2.0/gettext|"
-
-    # This file is *included* in gtk3 and would introduce runtime reference via __FILE__.
-    sed '1i#line 1 "glib-${finalAttrs.version}/include/glib-2.0/gobject/gobjectnotifyqueue.c"' \
-      -i "$dev"/include/glib-2.0/gobject/gobjectnotifyqueue.c
-    for i in $bin/bin/*; do
-      moveToOutput "share/bash-completion/completions/''${i##*/}" "$bin"
-    done
-    for i in $dev/bin/*; do
-      moveToOutput "share/bash-completion/completions/''${i##*/}" "$dev"
-    done
-  '';
-
-  preFixup = lib.optionalString (!stdenv.hostPlatform.isStatic) ''
-    buildPythonPath ${python3Packages.packaging}
-    patchPythonScript "$dev/share/glib-2.0/codegen/utils.py"
-  '';
-
-  # Move man pages to the same output as their binaries (needs to be
-  # done after preFixupHooks which moves man pages too - in
-  # _multioutDocs)
-  postFixup = ''
-    for i in $dev/bin/*; do
-      moveToOutput "share/man/man1/''${i##*/}.1.*" "$dev"
-    done
-
-    # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
-    moveToOutput "share/doc" "$devdoc"
-  '';
-
-  # Conditional necessary to break infinite recursion with passthru.tests
-  preCheck = lib.optionalString finalAttrs.finalPackage.doCheck or config.doCheckByDefault or false ''
-    export LD_LIBRARY_PATH="$NIX_BUILD_TOP/glib-${finalAttrs.version}/glib/.libs''${LD_LIBRARY_PATH:+:}$LD_LIBRARY_PATH"
-    export TZDIR="${tzdata}/share/zoneinfo"
-    export XDG_CACHE_HOME="$TMP"
-    export XDG_RUNTIME_HOME="$TMP"
-    export HOME="$TMP"
-    export XDG_DATA_DIRS="${desktop-file-utils}/share:${shared-mime-info}/share"
-    export G_TEST_DBUS_DAEMON="${dbus}/bin/dbus-daemon"
-
-    # pkg_config_tests expects a PKG_CONFIG_PATH that points to meson-private, wrapped pkg-config
-    # tries to be clever and picks up the wrong glib at the end.
-    export PATH="${buildPackages.pkg-config-unwrapped}/bin:$PATH:$(pwd)/gobject"
-    echo "PATH=$PATH"
-
-    # Our gobject-introspection patches make the shared library paths absolute
-    # in the GIR files. When running tests, the library is not yet installed,
-    # though, so we need to replace the absolute path with a local one during build.
-    # We are using a symlink that we will delete before installation.
-    mkdir -p $out/lib
-    ln -s $PWD/gobject/libgobject-${librarySuffix} $out/lib/libgobject-${librarySuffix}
-    ln -s $PWD/gio/libgio-${librarySuffix} $out/lib/libgio-${librarySuffix}
-    ln -s $PWD/glib/libglib-${librarySuffix} $out/lib/libglib-${librarySuffix}
-  '';
-
-  postCheck = ''
-    rm $out/lib/libgobject-${librarySuffix}
-    rm $out/lib/libgio-${librarySuffix}
-    rm $out/lib/libglib-${librarySuffix}
-  '';
-
-  separateDebugInfo = stdenv.hostPlatform.isLinux;
-
-  passthru = rec {
-    gioModuleDir = "lib/gio/modules";
-
-    makeSchemaDataDirPath = dir: name: "${dir}/share/gsettings-schemas/${name}";
-    makeSchemaPath = dir: name: "${makeSchemaDataDirPath dir name}/glib-2.0/schemas";
-    getSchemaPath = pkg: makeSchemaPath pkg pkg.name;
-    getSchemaDataDirPath = pkg: makeSchemaDataDirPath pkg pkg.name;
-
-    tests = {
-      withChecks = finalAttrs.finalPackage.overrideAttrs (_: {
-        doCheck = true;
-      });
-      pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
-    };
-
-    updateScript = gnome.updateScript {
-      packageName = "glib";
-      versionPolicy = "odd-unstable";
-    };
-
-    mkHardcodeGsettingsPatch =
-      {
-        src,
-        glib-schema-to-var,
-      }:
-      builtins.trace
-        "glib.mkHardcodeGsettingsPatch is deprecated, please use makeHardcodeGsettingsPatch instead"
-        (makeHardcodeGsettingsPatch {
-          inherit src;
-          schemaIdToVariableMapping = glib-schema-to-var;
-        });
-  };
-
-  meta = with lib; {
-    description = "C library of programming buildings blocks";
-    homepage = "https://gitlab.gnome.org/GNOME/glib";
-    license = licenses.lgpl21Plus;
-    maintainers =
-      teams.gnome.members
-      ++ (with maintainers; [
-        lovek323
-        raskin
-      ]);
-    pkgConfigModules = [
-      "gio-2.0"
-      "gobject-2.0"
-      "gthread-2.0"
-    ];
-    platforms = platforms.unix ++ platforms.windows;
-
-    longDescription = ''
-      GLib provides the core application building blocks for libraries
-      and applications written in C.  It provides the core object
-      system used in GNOME, the main loop implementation, and a large
-      set of utility functions for strings and common data structures.
-    '';
-  };
-})
diff --git a/pkgs/development/libraries/glib/elementary-terminal-support.patch b/pkgs/development/libraries/glib/elementary-terminal-support.patch
deleted file mode 100644
index 5178f9d016ca..000000000000
--- a/pkgs/development/libraries/glib/elementary-terminal-support.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/gio/gdesktopappinfo.c b/gio/gdesktopappinfo.c
-index 87db7a97a..bf01fb6b6 100644
---- a/gio/gdesktopappinfo.c
-+++ b/gio/gdesktopappinfo.c
-@@ -2697,6 +2697,7 @@ prepend_terminal_to_vector (int          *argc,
-     { "gnome-terminal", "--" },
-     { "mate-terminal", "-x" },
-     { "xfce4-terminal", "-x" },
-+    { "io.elementary.terminal", "-x" },
-     { "tilix", "-e" },
-     { "konsole", "-e" },
-     { "nxterm", "-e" },
diff --git a/pkgs/development/libraries/glib/gdb_script.patch b/pkgs/development/libraries/glib/gdb_script.patch
deleted file mode 100644
index c1e5d22e085b..000000000000
--- a/pkgs/development/libraries/glib/gdb_script.patch
+++ /dev/null
@@ -1,23 +0,0 @@
-diff --git a/glib/meson.build b/glib/meson.build
-index b2dd569e1..b013991a1 100644
---- a/glib/meson.build
-+++ b/glib/meson.build
-@@ -541,7 +540,7 @@ configure_file(
-   input: 'libglib-gdb.py.in',
-   output: 'libglib-2.0.so.@0@-gdb.py'.format(library_version),
-   configuration: gdb_conf,
--  install_dir: gdb_install_dir,
-+  install_dir: glib_libdir,
-   install_tag: 'devel',
-   install: gdb_install,
- )
-diff --git a/gobject/meson.build b/gobject/meson.build
-@@ -185,7 +184,7 @@ configure_file(
-   input: 'libgobject-gdb.py.in',
-   output: 'libgobject-2.0.so.@0@-gdb.py'.format(library_version),
-   configuration: gdb_conf,
--  install_dir: gdb_install_dir,
-+  install_dir: glib_libdir,
-   install_tag: 'devel',
-   install: gdb_install,
- )
diff --git a/pkgs/development/libraries/glib/glib-appinfo-watch.patch b/pkgs/development/libraries/glib/glib-appinfo-watch.patch
deleted file mode 100644
index 43641301d3ef..000000000000
--- a/pkgs/development/libraries/glib/glib-appinfo-watch.patch
+++ /dev/null
@@ -1,90 +0,0 @@
-diff --git a/gio/gdesktopappinfo.c b/gio/gdesktopappinfo.c
-index 87db7a97a..2e1689ed7 100644
---- a/gio/gdesktopappinfo.c
-+++ b/gio/gdesktopappinfo.c
-@@ -147,6 +147,7 @@ typedef struct
-   gchar                      *alternatively_watching;
-   gboolean                    is_config;
-   gboolean                    is_setup;
-+  gchar                      *nix_profile_watch_dir;
-   GFileMonitor               *monitor;
-   GHashTable                 *app_names;
-   GHashTable                 *mime_tweaks;
-@@ -179,6 +180,7 @@ desktop_file_dir_unref (DesktopFileDir *dir)
-     {
-       desktop_file_dir_reset (dir);
-       g_free (dir->path);
-+      g_free (dir->nix_profile_watch_dir);
-       g_free (dir);
-     }
- }
-@@ -203,6 +205,14 @@ desktop_file_dir_get_alternative_dir (DesktopFileDir *dir)
- {
-   gchar *parent;
- 
-+  /* If DIR is a profile, watch the specified directory--e.g.,
-+   * /nix/var/nix/profiles/per-user/$USER/ for the user profile.  Do not watch
-+   * ~/.nix-profile or /run/current-system/sw because GFileMonitor does
-+   * not pass IN_DONT_FOLLOW and thus cannot notice any change.
-+   * /etc/profiles/per-user is monitored directly for the same reason. */
-+  if (dir->nix_profile_watch_dir != NULL)
-+    return g_strdup (dir->nix_profile_watch_dir);
-+
-   /* If the directory itself exists then we need no alternative. */
-   if (g_access (dir->path, R_OK | X_OK) == 0)
-     return NULL;
-@@ -248,11 +258,11 @@ desktop_file_dir_changed (GFileMonitor      *monitor,
-    *
-    * If this is a notification for a parent directory (because the
-    * desktop directory didn't exist) then we shouldn't fire the signal
--   * unless something actually changed.
-+   * unless something actually changed or it's part of a Nix profile.
-    */
-   g_mutex_lock (&desktop_file_dir_lock);
- 
--  if (dir->alternatively_watching)
-+  if (dir->alternatively_watching && dir->nix_profile_watch_dir == NULL)
-     {
-       gchar *alternative_dir;
- 
-@@ -1650,6 +1660,40 @@ desktop_file_dirs_lock (void)
-       for (i = 0; dirs[i]; i++)
-         g_ptr_array_add (desktop_file_dirs, desktop_file_dir_new (dirs[i]));
- 
-+      {
-+        /* Monitor the system and user profile under /nix/var/nix/profiles and
-+         * treat modifications to them as if they were modifications to their
-+         * /share sub-directory.  */
-+        const gchar *user;
-+        DesktopFileDir *system_profile_dir, *user_profile_dir, *user_env_dir;
-+
-+        system_profile_dir =
-+          desktop_file_dir_new ("/nix/var/nix/profiles/system/sw/share");
-+        system_profile_dir->nix_profile_watch_dir = g_strdup ("/nix/var/nix/profiles");
-+        g_ptr_array_add (desktop_file_dirs, desktop_file_dir_ref (system_profile_dir));
-+
-+        user = g_get_user_name ();
-+        if (user != NULL)
-+          {
-+            gchar *profile_dir, *user_data_dir, *env_dir, *env_data_dir;
-+
-+            profile_dir = g_build_filename ("/nix/var/nix/profiles/per-user", user, NULL);
-+            user_data_dir = g_build_filename (profile_dir, "profile", "share", NULL);
-+            user_profile_dir = desktop_file_dir_new (user_data_dir);
-+            user_profile_dir->nix_profile_watch_dir = profile_dir;
-+
-+            env_dir = g_build_filename ("/etc/profiles/per-user", NULL);
-+            env_data_dir = g_build_filename (env_dir, user, "share", NULL);
-+            user_env_dir = desktop_file_dir_new (env_data_dir);
-+            user_env_dir->nix_profile_watch_dir = env_dir;
-+
-+            g_ptr_array_add (desktop_file_dirs, desktop_file_dir_ref (user_profile_dir));
-+            g_ptr_array_add (desktop_file_dirs, desktop_file_dir_ref (user_env_dir));
-+            g_free (user_data_dir);
-+            g_free (env_data_dir);
-+          }
-+      }
-+
-       /* The list of directories will never change after this, unless
-        * g_get_user_config_dir() changes due to %G_TEST_OPTION_ISOLATE_DIRS. */
-       desktop_file_dirs_config_dir = user_config_dir;
diff --git a/pkgs/development/libraries/glib/gobject_init_on_demand.patch b/pkgs/development/libraries/glib/gobject_init_on_demand.patch
deleted file mode 100644
index d72d0b61dca2..000000000000
--- a/pkgs/development/libraries/glib/gobject_init_on_demand.patch
+++ /dev/null
@@ -1,87 +0,0 @@
---- glib-source/gobject/gtype.c	2016-08-17 17:20:47.000000000 +0200
-+++ glib-source/gobject/gtype.c	2016-09-01 21:56:31.777406646 +0200
-@@ -209,6 +209,9 @@
- static gboolean				type_node_is_a_L		(TypeNode		*node,
- 									 TypeNode		*iface_node);
- 
-+#if !defined(__GLIBC__)
-+static void gobject_init (void);
-+#endif
- 
- /* --- enumeration --- */
- 
-@@ -2631,7 +2634,10 @@
- 			     GTypeFlags			 flags)
- {
-   TypeNode *node;
--  
-+ 
-+#if !defined(__GLIBC__)
-+  gobject_init();
-+#endif 
-   g_assert_type_system_initialized ();
-   g_return_val_if_fail (type_id > 0, 0);
-   g_return_val_if_fail (type_name != NULL, 0);
-@@ -2749,6 +2755,9 @@
-   TypeNode *pnode, *node;
-   GType type = 0;
-   
-+#if !defined(__GLIBC__)
-+  gobject_init();
-+#endif 
-   g_assert_type_system_initialized ();
-   g_return_val_if_fail (parent_type > 0, 0);
-   g_return_val_if_fail (type_name != NULL, 0);
-@@ -2804,6 +2813,9 @@
-   TypeNode *pnode, *node;
-   GType type;
-   
-+#if !defined(__GLIBC__)
-+  gobject_init();
-+#endif 
-   g_assert_type_system_initialized ();
-   g_return_val_if_fail (parent_type > 0, 0);
-   g_return_val_if_fail (type_name != NULL, 0);
-@@ -3319,6 +3331,9 @@
- {
-   TypeNode *node;
-   
-+#if !defined(__GLIBC__)
-+  gobject_init();
-+#endif 
-   g_assert_type_system_initialized ();
-   
-   node = lookup_type_node_I (type);
-@@ -4343,6 +4358,9 @@
- void
- g_type_init_with_debug_flags (GTypeDebugFlags debug_flags)
- {
-+#if !defined(__GLIBC__)
-+  gobject_init();
-+#endif 
-   g_assert_type_system_initialized ();
- 
-   if (debug_flags)
-@@ -4361,6 +4379,9 @@
- void
- g_type_init (void)
- {
-+#if !defined(__GLIBC__)
-+  gobject_init();
-+#endif 
-   g_assert_type_system_initialized ();
- }
- 
-@@ -4372,6 +4393,12 @@
-   TypeNode *node;
-   GType type;
- 
-+#if !defined(__GLIBC__)
-+  static int gobject_initialized = 0;
-+  if (gobject_initialized)
-+    return;
-+  gobject_initialized = 1;
-+#endif
-   /* Ensure GLib is initialized first, see
-    * https://bugzilla.gnome.org/show_bug.cgi?id=756139
-    */
diff --git a/pkgs/development/libraries/glib/quark_init_on_demand.patch b/pkgs/development/libraries/glib/quark_init_on_demand.patch
deleted file mode 100644
index 168086484314..000000000000
--- a/pkgs/development/libraries/glib/quark_init_on_demand.patch
+++ /dev/null
@@ -1,33 +0,0 @@
---- glib-source/glib/gquark.c	2016-08-17 17:20:47.000000000 +0200
-+++ glib-source/glib/gquark.c	2016-08-30 07:49:13.298234757 +0200
-@@ -57,6 +57,9 @@
- void
- g_quark_init (void)
- {
-+  if (quark_ht)
-+    return;
-+
-   g_assert (quark_seq_id == 0);
-   quark_ht = g_hash_table_new (g_str_hash, g_str_equal);
-   quarks = g_new (gchar*, QUARK_BLOCK_SIZE);
-@@ -138,9 +141,12 @@
-     return 0;
- 
-   G_LOCK (quark_global);
-+#if !defined(__GLIBC__)
-+  g_quark_init ();
-+#endif
-   quark = GPOINTER_TO_UINT (g_hash_table_lookup (quark_ht, string));
-   G_UNLOCK (quark_global);
-
-   return quark;
- }
- 
-@@ -280,6 +286,7 @@
-   GQuark quark;
-   gchar **quarks_new;
- 
-+  g_quark_init ();
-   if (quark_seq_id % QUARK_BLOCK_SIZE == 0)
-     {
-       quarks_new = g_new (gchar*, quark_seq_id + QUARK_BLOCK_SIZE);
diff --git a/pkgs/development/libraries/glib/schema-override-variable.patch b/pkgs/development/libraries/glib/schema-override-variable.patch
deleted file mode 100644
index 84d3e93730a5..000000000000
--- a/pkgs/development/libraries/glib/schema-override-variable.patch
+++ /dev/null
@@ -1,14 +0,0 @@
-diff --git a/gio/gsettingsschema.c b/gio/gsettingsschema.c
-index b1918657d..504ff97c4 100644
---- a/gio/gsettingsschema.c
-+++ b/gio/gsettingsschema.c
-@@ -356,6 +356,9 @@ initialise_schema_sources (void)
- 
-       try_prepend_data_dir (g_get_user_data_dir ());
- 
-+      if (!is_setuid && (path = g_getenv ("NIX_GSETTINGS_OVERRIDES_DIR")) != NULL)
-+        try_prepend_dir (path);
-+
-       /* Disallow loading extra schemas if running as setuid, as that could
-        * allow reading privileged files. */
-       if (!is_setuid && (path = g_getenv ("GSETTINGS_SCHEMA_DIR")) != NULL)
diff --git a/pkgs/development/libraries/glib/setup-hook.sh b/pkgs/development/libraries/glib/setup-hook.sh
deleted file mode 100644
index 9eabf8a679a9..000000000000
--- a/pkgs/development/libraries/glib/setup-hook.sh
+++ /dev/null
@@ -1,34 +0,0 @@
-make_glib_find_gsettings_schemas() {
-    # For packages that need gschemas of other packages (e.g. empathy)
-    for maybe_dir in "$1"/share/gsettings-schemas/*; do
-        if [[ -d "$maybe_dir/glib-2.0/schemas" ]]; then
-            addToSearchPath GSETTINGS_SCHEMAS_PATH "$maybe_dir"
-        fi
-    done
-}
-addEnvHooks "$targetOffset" make_glib_find_gsettings_schemas
-
-# Install gschemas, if any, in a package-specific directory
-glibPreInstallPhase() {
-  makeFlagsArray+=("gsettingsschemadir=${!outputLib}/share/gsettings-schemas/$name/glib-2.0/schemas/")
-}
-appendToVar preInstallPhases glibPreInstallPhase
-
-glibPreFixupPhase() {
-    # Move gschemas in case the install flag didn't help
-    if [ -d "$prefix/share/glib-2.0/schemas" ]; then
-        mkdir -p "${!outputLib}/share/gsettings-schemas/$name/glib-2.0"
-        mv "$prefix/share/glib-2.0/schemas" "${!outputLib}/share/gsettings-schemas/$name/glib-2.0/"
-    fi
-
-    addToSearchPath GSETTINGS_SCHEMAS_PATH "${!outputLib}/share/gsettings-schemas/$name"
-}
-
-# gappsWrapperArgsHook expects GSETTINGS_SCHEMAS_PATH variable to be set by this.
-# Until we have dependency mechanism in generic builder, we need to use this ugly hack.
-if [[ " ${preFixupPhases:-} " =~ " gappsWrapperArgsHook " ]]; then
-    preFixupPhases+=" "
-    preFixupPhases="${preFixupPhases/ gappsWrapperArgsHook / glibPreFixupPhase gappsWrapperArgsHook }"
-else
-    preFixupPhases+=" glibPreFixupPhase"
-fi
diff --git a/pkgs/development/libraries/glib/split-dev-programs.patch b/pkgs/development/libraries/glib/split-dev-programs.patch
deleted file mode 100644
index 078fc6a7f342..000000000000
--- a/pkgs/development/libraries/glib/split-dev-programs.patch
+++ /dev/null
@@ -1,214 +0,0 @@
-diff --git a/gio/gdbus-2.0/codegen/meson.build b/gio/gdbus-2.0/codegen/meson.build
-index 6d19cd4ba..0205e5074 100644
---- a/gio/gdbus-2.0/codegen/meson.build
-+++ b/gio/gdbus-2.0/codegen/meson.build
-@@ -20,7 +20,7 @@ gdbus_codegen_conf.set('DATADIR', glib_datadir)
- # Install gdbus-codegen executable
- gdbus_codegen = configure_file(input : 'gdbus-codegen.in',
-   output : 'gdbus-codegen',
--  install_dir : get_option('bindir'),
-+  install_dir : get_option('devbindir'),
-   install_tag : 'bin-devel',
-   configuration : gdbus_codegen_conf
- )
-diff --git a/gio/meson.build b/gio/meson.build
-index 59c2b0fc0..87cbb8229 100644
---- a/gio/meson.build
-+++ b/gio/meson.build
-@@ -885,14 +885,15 @@ pkg.generate(libgio,
-   variables : [
-     'schemasdir=' + '${datadir}' / schemas_subdir,
-     'dtdsdir=' + '${datadir}' / dtds_subdir,
-+    'devbindir=' + get_option('devbindir'),
-     'giomoduledir=' + pkgconfig_giomodulesdir,
-     'gio=' + '${bindir}' / 'gio',
--    'gio_querymodules=' + pkgconfig_multiarch_bindir / 'gio-querymodules',
--    'glib_compile_schemas=' + pkgconfig_multiarch_bindir / 'glib-compile-schemas',
--    'glib_compile_resources=' + '${bindir}' / 'glib-compile-resources',
-+    'gio_querymodules=' + '${devbindir}' / 'gio-querymodules',
-+    'glib_compile_schemas=' + '${devbindir}' / 'glib-compile-schemas',
-+    'glib_compile_resources=' + '${devbindir}' / 'glib-compile-resources',
-     'gdbus=' + '${bindir}' /'gdbus',
--    'gdbus_codegen=' + '${bindir}' / 'gdbus-codegen',
--    'gresource=' + '${bindir}' / 'gresource',
-+    'gdbus_codegen=' + '${devbindir}' / 'gdbus-codegen',
-+    'gresource=' + '${devbindir}' / 'gresource',
-     'gsettings=' + '${bindir}' / 'gsettings',
-   ],
-   version : glib_version,
-@@ -995,6 +996,7 @@ gio_tool = executable('gio', gio_tool_sources,
- 
- executable('gresource', 'gresource-tool.c',
-   install : true,
-+  install_dir : get_option('devbindir'),
-   install_tag : 'bin',
-   # intl.lib is not compatible with SAFESEH
-   link_args : noseh_link_args,
-@@ -1002,7 +1004,7 @@ executable('gresource', 'gresource-tool.c',
- 
- gio_querymodules = executable('gio-querymodules', 'gio-querymodules.c', 'giomodule-priv.c',
-   install : true,
--  install_dir : multiarch_bindir,
-+  install_dir : get_option('devbindir'),
-   install_tag : 'bin',
-   c_args : gio_c_args,
-   # intl.lib is not compatible with SAFESEH
-@@ -1012,7 +1014,7 @@ gio_querymodules = executable('gio-querymodules', 'gio-querymodules.c', 'giomodu
- glib_compile_schemas = executable('glib-compile-schemas',
-   ['glib-compile-schemas.c'],
-   install : true,
--  install_dir : multiarch_bindir,
-+  install_dir : get_option('devbindir'),
-   install_tag : 'bin',
-   # intl.lib is not compatible with SAFESEH
-   link_args : noseh_link_args,
-@@ -1021,6 +1023,7 @@ glib_compile_schemas = executable('glib-compile-schemas',
- glib_compile_resources = executable('glib-compile-resources',
-   [gconstructor_as_data_h, 'glib-compile-resources.c'],
-   install : true,
-+  install_dir : get_option('devbindir'),
-   install_tag : 'bin-devel',
-   c_args : gio_c_args,
-   # intl.lib is not compatible with SAFESEH
-diff --git a/gio/tests/meson.build b/gio/tests/meson.build
-index 232ecca5e..e292927ac 100644
---- a/gio/tests/meson.build
-+++ b/gio/tests/meson.build
-@@ -1182,16 +1182,18 @@ if have_bash and have_pkg_config
- 
-   gio_binaries = [
-     'gio',
--    'glib-compile-resources',
-     'gdbus',
--    'gdbus-codegen',
--    'gresource',
-     'gsettings',
-   ]
--  gio_multiarch_binaries = [
-+  gio_dev_binaries = [
-+    'glib-compile-resources',
-+    'gdbus-codegen',
-+    'gresource',
-     'gio-querymodules',
-     'glib-compile-schemas',
-   ]
-+  gio_multiarch_binaries = [
-+  ]
- 
-   foreach binary: gio_binaries
-     pkg_config_tests += [
-@@ -1200,6 +1202,13 @@ if have_bash and have_pkg_config
-         prefix / get_option('bindir') / binary)
-     ]
-   endforeach
-+  foreach binary: gio_dev_binaries
-+    pkg_config_tests += [
-+      'test "$(pkg-config --variable=@0@ gio-2.0)" = "@1@"'.format(
-+        binary.underscorify(),
-+        prefix / get_option('devbindir') / binary)
-+    ]
-+  endforeach
- 
-   foreach binary: gio_multiarch_binaries
-     pkg_config_tests += [
-diff --git a/glib/meson.build b/glib/meson.build
-index d2efebadc..eb9fa5b2f 100644
---- a/glib/meson.build
-+++ b/glib/meson.build
-@@ -447,9 +447,10 @@ pkg.generate(libglib,
-   subdirs : ['glib-2.0'],
-   extra_cflags : ['-I${libdir}/glib-2.0/include'] + win32_cflags,
-   variables : [
--    'glib_genmarshal=' + '${bindir}' / 'glib-genmarshal',
--    'gobject_query=' + '${bindir}' / 'gobject-query',
--    'glib_mkenums=' + '${bindir}' / 'glib-mkenums',
-+    'devbindir=' + get_option('devbindir'),
-+    'glib_genmarshal=' + '${devbindir}' / 'glib-genmarshal',
-+    'gobject_query=' + '${devbindir}' / 'gobject-query',
-+    'glib_mkenums=' + '${devbindir}' / 'glib-mkenums',
-     'glib_valgrind_suppressions=' + '${datadir}' /
-       valgrind_suppression_file_install_subdir /
-       fs.name(valgrind_suppression_file),
-@@ -490,6 +491,7 @@ if host_system == 'windows'
- else
-   gtester = executable('gtester', 'gtester.c',
-     install : true,
-+    install_dir : get_option('devbindir'),
-     install_tag : 'bin-devel',
-     c_args : ['-UG_DISABLE_ASSERT'],
-     include_directories : configinc,
-@@ -505,7 +507,7 @@ report_conf.set('PYTHON', python_name)
- configure_file(
-   input: 'gtester-report.in',
-   output: 'gtester-report',
--  install_dir: get_option('bindir'),
-+  install_dir: get_option('devbindir'),
-   install_tag : 'bin-devel',
-   configuration: report_conf,
-   install_mode: 'rwxr-xr-x'
-diff --git a/glib/tests/meson.build b/glib/tests/meson.build
-index f6efc593a..5522dcb96 100644
---- a/glib/tests/meson.build
-+++ b/glib/tests/meson.build
-@@ -568,9 +568,9 @@ if have_bash and have_pkg_config
-         'test "$(pkg-config --variable=datadir glib-2.0)" = "@0@"'.format(
-           prefix / get_option('datadir')),
-         'test "$(pkg-config --variable=gobject_query glib-2.0)" = "@0@"'.format(
--          prefix / get_option('bindir') / 'gobject-query'),
-+          prefix / get_option('devbindir') / 'gobject-query'),
-         'test "$(pkg-config --variable=glib_mkenums glib-2.0)" = "@0@"'.format(
--          prefix / get_option('bindir') / 'glib-mkenums'),
-+          prefix / get_option('devbindir') / 'glib-mkenums'),
-         'test "$(pkg-config --variable=glib_valgrind_suppressions glib-2.0)" = "@0@"'.format(
-           prefix / get_option('datadir') /
-           valgrind_suppression_file_install_subdir / fs.name(valgrind_suppression_file)),
-diff --git a/gobject/meson.build b/gobject/meson.build
-index 2129aaf8a..da8462428 100644
---- a/gobject/meson.build
-+++ b/gobject/meson.build
-@@ -94,7 +94,7 @@ foreach tool: python_tools
-     input : tool + '.in',
-     output : tool,
-     configuration : python_tools_conf,
--    install_dir : glib_bindir,
-+    install_dir : get_option('devbindir'),
-     install_tag : 'bin-devel',
-   )
- 
-@@ -172,6 +172,7 @@ meson.override_dependency('gobject-2.0', libgobject_dep)
- 
- gobject_query = executable('gobject-query', 'gobject-query.c',
-   install : true,
-+  install_dir : get_option('devbindir'),
-   install_tag : 'bin-devel',
-   dependencies : [libglib_dep, libgobject_dep])
- 
-diff --git a/meson.options b/meson.options
-index 69a2135bc..cfe14bb09 100644
---- a/meson.options
-+++ b/meson.options
-@@ -4,6 +4,11 @@ option('runtime_libdir',
-        description : 'install runtime libraries relative to libdir',
-        deprecated: true)
- 
-+option('devbindir',
-+       type : 'string',
-+       value : '',
-+       description : 'bindir for development tools')
-+
- option('charsetalias_dir',
-        type : 'string',
-        value : '',
-diff --git a/tools/meson.build b/tools/meson.build
-index 257312ebf..f8315392b 100644
---- a/tools/meson.build
-+++ b/tools/meson.build
-@@ -8,7 +8,7 @@ if have_sh
-   gettextize_conf.set('datarootdir', glib_datadir)
-   gettextize_conf.set('datadir', glib_datadir)
-   configure_file(input : 'glib-gettextize.in',
--    install_dir : glib_bindir,
-+    install_dir : get_option('devbindir'),
-     install_tag : 'bin-devel',
-     output : 'glib-gettextize',
-     configuration : gettextize_conf)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 679e0a50c3a8..c69e89c67938 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9252,7 +9252,7 @@ with pkgs;
 
   grantlee = libsForQt5.callPackage ../development/libraries/grantlee { };
 
-  glib = callPackage ../development/libraries/glib (let
+  glib = callPackage ../by-name/gl/glib/package.nix (let
     glib-untested = glib.overrideAttrs { doCheck = false; };
   in {
     # break dependency cycles
