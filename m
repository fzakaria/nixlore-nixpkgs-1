From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_polkit:_124_=E2=86=92_126?=
Date: Sun, 02 Mar 2025 00:15:56 +0000
Message-ID: <386260.patch.4be528dafcaf@nixpkgs.nixlore.dev>
In-Reply-To: <386260@nixpkgs.nixlore.dev>
References: <386260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386260/commits/4be528dafcaf799ddf0ec7af119155a439d78eec
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/polkit-org/polkit/compare/124...126

- Read actions also from /etc/, /run/ and /usr/local/share/ https://github.com/polkit-org/polkit/commit/9958c259f82b066f613d171d2934c1bd829e31a4
- Same for rules https://github.com/polkit-org/polkit/commit/6c5705e0d36a8b893cf2d0f888d88b0c7c19edc9 https://github.com/polkit-org/polkit/commit/9345fd50b34827ba226cc7ff042624a7ed3abb6f
- systemd-tmpfiles.d integration – unnecessary, we already have `/etc` managed by NixOS.
- Drop mocklibc.
- The new test wrapper no longer requires us to run dbus session ourselves.
---
 ...otdir-in-Meson-generated-pkg-config-.patch | 13 ++--
 pkgs/by-name/po/polkit/elogind.patch          | 66 ----------------
 pkgs/by-name/po/polkit/package.nix            | 77 +++++++------------
 pkgs/by-name/po/polkit/system_bus.conf        | 58 --------------
 4 files changed, 32 insertions(+), 182 deletions(-)
 delete mode 100644 pkgs/by-name/po/polkit/elogind.patch
 delete mode 100644 pkgs/by-name/po/polkit/system_bus.conf

diff --git a/pkgs/by-name/po/polkit/0001-build-Use-datarootdir-in-Meson-generated-pkg-config-.patch b/pkgs/by-name/po/polkit/0001-build-Use-datarootdir-in-Meson-generated-pkg-config-.patch
index 4e38660217fe..bef49a26ad44 100644
--- a/pkgs/by-name/po/polkit/0001-build-Use-datarootdir-in-Meson-generated-pkg-config-.patch
+++ b/pkgs/by-name/po/polkit/0001-build-Use-datarootdir-in-Meson-generated-pkg-config-.patch
@@ -1,4 +1,4 @@
-From 7ba07551dfcd4ef9a87b8f0d9eb8b91fabcb41b3 Mon Sep 17 00:00:00 2001
+From 5db2dee82bf652cca5fd782c19c8cc8e7ad5ed3e Mon Sep 17 00:00:00 2001
 From: Jan Tojnar <jtojnar@gmail.com>
 Date: Mon, 1 Nov 2021 14:17:17 +0100
 Subject: [PATCH] build: Use datarootdir in Meson-generated pkg-config files
@@ -29,18 +29,17 @@ in the generated pkg-config files, mirroring Autotools.
 2. https://www.gnu.org/prep/standards/html_node/Directory-Variables.html
 3. https://blogs.gnome.org/hughsie/2014/06/16/datarootdir-v-s-datadir/
 ---
- src/polkit/meson.build | 5 ++---
- 1 file changed, 2 insertions(+), 3 deletions(-)
+ src/polkit/meson.build | 4 ++--
+ 1 file changed, 2 insertions(+), 2 deletions(-)
 
 diff --git a/src/polkit/meson.build b/src/polkit/meson.build
-index 63dc1e85..c92cb70f 100644
+index a7ce02b..9192a36 100644
 --- a/src/polkit/meson.build
 +++ b/src/polkit/meson.build
-@@ -113,9 +113,8 @@ pkg.generate(
+@@ -114,8 +114,8 @@ pkg.generate(
    requires: common_deps,
    variables: [
      'exec_prefix=${prefix}',
--    'datadir=' + ('${prefix}' / pk_datadir),
 -    'policydir=' + ('${datadir}' / pk_actiondir),
 -    'actiondir=' + ('${datadir}' / pk_actiondir),
 +    'policydir=' + ('${prefix}' / 'share' / pk_actiondir),
@@ -49,5 +48,5 @@ index 63dc1e85..c92cb70f 100644
    ],
  )
 -- 
-GitLab
+2.48.1
 
diff --git a/pkgs/by-name/po/polkit/elogind.patch b/pkgs/by-name/po/polkit/elogind.patch
deleted file mode 100644
index e7d97a7b131c..000000000000
--- a/pkgs/by-name/po/polkit/elogind.patch
+++ /dev/null
@@ -1,66 +0,0 @@
-From 78e625dbafa8543b17ffaf9c42cf90c9cf9a612e Mon Sep 17 00:00:00 2001
-From: Alyssa Ross <hi@alyssa.is>
-Date: Wed, 8 May 2024 11:20:42 +0200
-Subject: [PATCH] Fix configuration with elogind
-
-Previously, it would try to get sysusers_dir from systemd even though
-systemd_dep was undefined.  Determining systemd_systemdsystemunitdir
-from systemd was already checking for systemd logind specifically, and
-systemd_sysusers_dir is only used in the systemd logind case, so move
-both of those into the systemd-logind-specific branch above.
-
-(cherry picked from commit b58b58af10c390ab9a11a4cfe6a4ff3d50cc0fa5)
----
- meson.build | 22 +++++++++++-----------
- 1 file changed, 11 insertions(+), 11 deletions(-)
-
-diff --git a/meson.build b/meson.build
-index 2f81c90..0888322 100644
---- a/meson.build
-+++ b/meson.build
-@@ -202,6 +202,16 @@ if enable_logind
-     if not logind_dep.found()
-       logind_dep = dependency('libsystemd-login', not_found_message: 'libsystemd support requested but libsystemd or libsystemd-login library not found')
-     endif
-+
-+    # systemd unit / service files
-+    systemd_systemdsystemunitdir = get_option('systemdsystemunitdir')
-+    if systemd_systemdsystemunitdir == '' and session_tracking == 'libsystemd-login'
-+      systemd_dep = dependency('systemd', not_found_message: 'systemd required but not found, please provide a valid systemd user unit dir or disable it')
-+      # FIXME: systemd.pc file does not use variables with relative paths, so `define_variable` cannot be used
-+      systemd_systemdsystemunitdir = systemd_dep.get_pkgconfig_variable('systemdsystemunitdir')
-+    endif
-+
-+    systemd_sysusers_dir = systemd_dep.get_pkgconfig_variable('sysusers_dir', default: '/usr/lib/sysusers.d')
-   else
-     logind_dep = dependency('libelogind', not_found_message: 'libelogind support requested but libelogind library not found')
-   endif
-@@ -210,16 +220,6 @@ if enable_logind
-   config_h.set10('HAVE_' + func.to_upper(), cc.has_function(func, dependencies: logind_dep))
-   func = 'sd_pidfd_get_session'
-   config_h.set10('HAVE_' + func.to_upper(), cc.has_function(func, dependencies: logind_dep))
--
--  # systemd unit / service files
--  systemd_systemdsystemunitdir = get_option('systemdsystemunitdir')
--  if systemd_systemdsystemunitdir == '' and session_tracking == 'libsystemd-login'
--    systemd_dep = dependency('systemd', not_found_message: 'systemd required but not found, please provide a valid systemd user unit dir or disable it')
--    # FIXME: systemd.pc file does not use variables with relative paths, so `define_variable` cannot be used
--    systemd_systemdsystemunitdir = systemd_dep.get_pkgconfig_variable('systemdsystemunitdir')
--  endif
--
--  systemd_sysusers_dir = systemd_dep.get_pkgconfig_variable('sysusers_dir', default: '/usr/lib/sysusers.d')
- endif
- config_h.set('HAVE_LIBSYSTEMD', enable_logind)
- 
-@@ -404,7 +404,7 @@ output += '        introspection:            ' + enable_introspection.to_string(
- output += '        Distribution/OS:          ' + os_type + '\n'
- output += '        Authentication framework: ' + auth_fw + '\n'
- output += '        Session tracking:         ' + session_tracking + '\n'
--if enable_logind
-+if session_tracking == 'logind'
-   output += '        systemdsystemunitdir:     ' + systemd_systemdsystemunitdir + '\n'
- endif
- output += '        polkitd user:             ' + polkitd_user + ' \n'
--- 
-2.44.0
-
diff --git a/pkgs/by-name/po/polkit/package.nix b/pkgs/by-name/po/polkit/package.nix
index a02a4dbbc1c1..1ecf173e5608 100644
--- a/pkgs/by-name/po/polkit/package.nix
+++ b/pkgs/by-name/po/polkit/package.nix
@@ -17,10 +17,10 @@
   libxslt,
   docbook-xsl-nons,
   dbus,
+  util-linux,
   docbook_xml_dtd_412,
   gtk-doc,
   coreutils,
-  fetchpatch,
   useSystemd ? lib.meta.availableOn stdenv.hostPlatform systemdMinimal,
   systemdMinimal,
   elogind,
@@ -41,7 +41,7 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "polkit";
-  version = "124";
+  version = "126";
 
   outputs = [
     "bin"
@@ -54,22 +54,13 @@ stdenv.mkDerivation rec {
     owner = "polkit-org";
     repo = "polkit";
     rev = version;
-    hash = "sha256-Vc9G2xK6U1cX+xW2BnKp3oS/ACbSXS/lztbFP5oJOlM=";
+    hash = "sha256-ZSqgW//q5DFIsmY17U93mJcK/CHSCHphKTHsTxp40q8=";
   };
 
   patches = [
     # Allow changing base for paths in pkg-config file as before.
     # https://gitlab.freedesktop.org/polkit/polkit/-/merge_requests/100
     ./0001-build-Use-datarootdir-in-Meson-generated-pkg-config-.patch
-
-    ./elogind.patch
-
-    # FIXME: remove in the next release
-    # https://github.com/NixOS/nixpkgs/issues/18012
-    (fetchpatch {
-      url = "https://github.com/polkit-org/polkit/commit/f93c7466039ea3403e0576928aeb620b806d0cce.patch";
-      sha256 = "sha256-cF0nNovYmyr+XixpBgQFF0A+oJeSPGZgTkgDQkQuof8=";
-    })
   ];
 
   depsBuildBuild = [
@@ -116,6 +107,7 @@ stdenv.mkDerivation rec {
 
   nativeCheckInputs = [
     dbus
+    util-linux # for mount
     (python3.pythonOnBuildForHost.withPackages (
       pp: with pp; [
         dbus-python
@@ -127,67 +119,50 @@ stdenv.mkDerivation rec {
     ))
   ];
 
-  env =
-    {
-      PKG_CONFIG_SYSTEMD_SYSTEMDSYSTEMUNITDIR = "${placeholder "out"}/lib/systemd/system";
-      PKG_CONFIG_SYSTEMD_SYSUSERS_DIR = "${placeholder "out"}/lib/sysusers.d";
-
-      # HACK: We want to install policy files files to $out/share but polkit
-      # should read them from /run/current-system/sw/share on a NixOS system.
-      # Similarly for config files in /etc.
-      # With autotools, it was possible to override Make variables
-      # at install time but Meson does not support this
-      # so we need to convince it to install all files to a temporary
-      # location using DESTDIR and then move it to proper one in postInstall.
-      DESTDIR = "dest";
-    }
-    // lib.optionalAttrs (stdenv.cc.isGNU || stdenv.cc.isClang) {
-      NIX_CFLAGS_COMPILE = "-Wno-error=implicit-function-declaration";
-    };
+  env = {
+    PKG_CONFIG_SYSTEMD_SYSTEMDSYSTEMUNITDIR = "${placeholder "out"}/lib/systemd/system";
+    PKG_CONFIG_SYSTEMD_SYSUSERS_DIR = "${placeholder "out"}/lib/sysusers.d";
+    PKG_CONFIG_SYSTEMD_TMPFILES_DIR = "${placeholder "out"}/lib/tmpfiles.d";
+
+    # HACK: We want to install policy files files to $out/share but polkit
+    # should read them from /run/current-system/sw/share on a NixOS system.
+    # Similarly for config files in /etc.
+    # With autotools, it was possible to override Make variables
+    # at install time but Meson does not support this
+    # so we need to convince it to install all files to a temporary
+    # location using DESTDIR and then move it to proper one in postInstall.
+    DESTDIR = "dest";
+  };
 
   mesonFlags =
     [
       "--datadir=${system}/share"
       "--sysconfdir=/etc"
       "-Dpolkitd_user=polkituser" # TODO? <nixos> config.ids.uids.polkituser
-      "-Dos_type=redhat" # only affects PAM includes
+      "-Dos_type=redhat" # affects PAM includes and privileged group name (wheel)
       "-Dintrospection=${lib.boolToString withIntrospection}"
       "-Dtests=${lib.boolToString doCheck}"
       "-Dgtk_doc=${lib.boolToString withIntrospection}"
       "-Dman=true"
     ]
     ++ lib.optionals stdenv.hostPlatform.isLinux [
-      "-Dsession_tracking=${if useSystemd then "libsystemd-login" else "libelogind"}"
+      "-Dsession_tracking=${if useSystemd then "logind" else "elogind"}"
     ];
 
   inherit doCheck;
 
   postPatch = ''
-    patchShebangs test/polkitbackend/polkitbackendjsauthoritytest-wrapper.py
+    patchShebangs \
+      test/wrapper.py
 
     # ‘libpolkit-agent-1.so’ should call the setuid wrapper on
     # NixOS.  Hard-coding the path is kinda ugly.  Maybe we can just
     # call through $PATH, but that might have security implications.
     substituteInPlace src/polkitagent/polkitagentsession.c \
-      --replace   'PACKAGE_PREFIX "/lib/polkit-1/'   '"${setuid}/'
+      --replace-fail 'PACKAGE_PREFIX "/lib/polkit-1/'   '"${setuid}/'
     substituteInPlace test/data/etc/polkit-1/rules.d/10-testing.rules \
-      --replace   /bin/true ${coreutils}/bin/true \
-      --replace   /bin/false ${coreutils}/bin/false
-  '';
-
-  postConfigure = lib.optionalString doCheck ''
-    # Unpacked by meson
-    chmod +x subprojects/mocklibc-1.0/bin/mocklibc
-    patchShebangs subprojects/mocklibc-1.0/bin/mocklibc
-  '';
-
-  checkPhase = ''
-    runHook preCheck
-
-    # tests need access to the system bus
-    dbus-run-session --config-file=${./system_bus.conf} -- sh -c 'DBUS_SYSTEM_BUS_ADDRESS=$DBUS_SESSION_BUS_ADDRESS meson test --print-errorlogs'
-
-    runHook postCheck
+      --replace-fail /bin/true ${coreutils}/bin/true \
+      --replace-fail /bin/false ${coreutils}/bin/false
   '';
 
   postInstall = ''
@@ -212,6 +187,6 @@ stdenv.mkDerivation rec {
       # mandatory libpolkit-gobject shared library
       lib.systems.inspect.platformPatterns.isStatic
     ];
-    maintainers = teams.freedesktop.members ++ (with maintainers; [ ]);
+    maintainers = teams.freedesktop.members;
   };
 }
diff --git a/pkgs/by-name/po/polkit/system_bus.conf b/pkgs/by-name/po/polkit/system_bus.conf
deleted file mode 100644
index 435b4740a2f7..000000000000
--- a/pkgs/by-name/po/polkit/system_bus.conf
+++ /dev/null
@@ -1,58 +0,0 @@
-<!DOCTYPE busconfig PUBLIC "-//freedesktop//DTD D-Bus Bus Configuration 1.0//EN"
- "http://www.freedesktop.org/standards/dbus/1.0/busconfig.dtd">
-<busconfig>
-  <!-- Our well-known bus type, do not change this -->
-  <type>system</type>
-
-  <!-- Fork into daemon mode -->
-  <fork/>
-
-  <!-- Enable logging to syslog -->
-  <syslog/>
-
-  <!-- Only allow socket-credentials-based authentication -->
-  <auth>EXTERNAL</auth>
-
-  <!-- Only listen on a local socket. (abstract=/path/to/socket 
-       means use abstract namespace, don't really create filesystem 
-       file; only Linux supports this. Use path=/whatever on other 
-       systems.) -->
-  <listen>unix:path=/tmp/system_bus_socket</listen>
-
-  <policy context="default">
-    <!-- All users can connect to system bus -->
-    <allow user="*"/>
-
-    <!-- Holes must be punched in service configuration files for
-         name ownership and sending method calls -->
-    <deny own="*"/>
-    <deny send_type="method_call"/>
-
-    <!-- Signals and reply messages (method returns, errors) are allowed
-         by default -->
-    <allow send_type="signal"/>
-    <allow send_requested_reply="true" send_type="method_return"/>
-    <allow send_requested_reply="true" send_type="error"/>
-
-    <!-- All messages may be received by default -->
-    <allow receive_type="method_call"/>
-    <allow receive_type="method_return"/>
-    <allow receive_type="error"/>
-    <allow receive_type="signal"/>
-
-    <!-- Allow anyone to talk to the message bus -->
-    <allow send_destination="org.freedesktop.DBus"
-           send_interface="org.freedesktop.DBus" />
-    <allow send_destination="org.freedesktop.DBus"
-           send_interface="org.freedesktop.DBus.Introspectable"/>
-    <!-- But disallow some specific bus services -->
-    <deny send_destination="org.freedesktop.DBus"
-          send_interface="org.freedesktop.DBus"
-          send_member="UpdateActivationEnvironment"/>
-    <deny send_destination="org.freedesktop.DBus"
-          send_interface="org.freedesktop.DBus.Debug.Stats"/>
-    <deny send_destination="org.freedesktop.DBus"
-          send_interface="org.freedesktop.systemd1.Activator"/>
-  </policy>
-
-</busconfig>
