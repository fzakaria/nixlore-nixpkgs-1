From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 82/93] gdm: Move from gnome scope to top-level
Date: Sun, 11 Aug 2024 14:14:52 +0000
Message-ID: <333917.patch.a0d15e0d04e8@nixpkgs.nixlore.dev>
In-Reply-To: <333917@nixpkgs.nixlore.dev>
References: <333917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333917/commits/a0d15e0d04e8e8d3ac5a5ce21d19ba5e4ff15c7c
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/x11/display-managers/gdm.nix     |   6 +-
 pkgs/by-name/gd/gdm/fix-paths.patch           |  93 ++++++++
 .../gdm/gdm-session-worker_forward-vars.patch |  31 +++
 .../gd/gdm/gdm-x-session_extra_args.patch     |  38 ++++
 .../gdm/gdm-x-session_session-wrapper.patch   |  40 ++++
 .../org.gnome.login-screen.gschema.override   |   2 +
 pkgs/by-name/gd/gdm/package.nix               | 204 +++++++++++++++++
 pkgs/by-name/gd/gdm/reset-environment.patch   |  20 ++
 pkgs/desktops/gnome/core/gdm/default.nix      | 207 ------------------
 pkgs/desktops/gnome/core/gdm/fix-paths.patch  |  93 --------
 .../gdm/gdm-session-worker_forward-vars.patch |  31 ---
 .../core/gdm/gdm-x-session_extra_args.patch   |  38 ----
 .../gdm/gdm-x-session_session-wrapper.patch   |  40 ----
 .../org.gnome.login-screen.gschema.override   |   2 -
 .../gnome/core/gdm/reset-environment.patch    |  20 --
 pkgs/desktops/gnome/default.nix               |   3 +-
 16 files changed, 432 insertions(+), 436 deletions(-)
 create mode 100644 pkgs/by-name/gd/gdm/fix-paths.patch
 create mode 100644 pkgs/by-name/gd/gdm/gdm-session-worker_forward-vars.patch
 create mode 100644 pkgs/by-name/gd/gdm/gdm-x-session_extra_args.patch
 create mode 100644 pkgs/by-name/gd/gdm/gdm-x-session_session-wrapper.patch
 create mode 100644 pkgs/by-name/gd/gdm/org.gnome.login-screen.gschema.override
 create mode 100644 pkgs/by-name/gd/gdm/package.nix
 create mode 100644 pkgs/by-name/gd/gdm/reset-environment.patch
 delete mode 100644 pkgs/desktops/gnome/core/gdm/default.nix
 delete mode 100644 pkgs/desktops/gnome/core/gdm/fix-paths.patch
 delete mode 100644 pkgs/desktops/gnome/core/gdm/gdm-session-worker_forward-vars.patch
 delete mode 100644 pkgs/desktops/gnome/core/gdm/gdm-x-session_extra_args.patch
 delete mode 100644 pkgs/desktops/gnome/core/gdm/gdm-x-session_session-wrapper.patch
 delete mode 100644 pkgs/desktops/gnome/core/gdm/org.gnome.login-screen.gschema.override
 delete mode 100644 pkgs/desktops/gnome/core/gdm/reset-environment.patch

diff --git a/nixos/modules/services/x11/display-managers/gdm.nix b/nixos/modules/services/x11/display-managers/gdm.nix
index fde97c92d61a..c4987f1b6322 100644
--- a/nixos/modules/services/x11/display-managers/gdm.nix
+++ b/nixos/modules/services/x11/display-managers/gdm.nix
@@ -3,7 +3,7 @@
 let
 
   cfg = config.services.xserver.displayManager;
-  gdm = pkgs.gnome.gdm;
+  gdm = pkgs.gdm;
   pamCfg = config.security.pam.services;
   settingsFormat = pkgs.formats.ini { };
   configFile = settingsFormat.generate "custom.conf" cfg.gdm.settings;
@@ -310,7 +310,7 @@ in
         auth      requisite     pam_nologin.so
         auth      required      pam_succeed_if.so uid >= 1000 quiet
         ${lib.optionalString pamCfg.login.enableGnomeKeyring ''
-          auth       [success=ok default=1]      ${pkgs.gnome.gdm}/lib/security/pam_gdm.so
+          auth       [success=ok default=1]      ${gdm}/lib/security/pam_gdm.so
           auth       optional                    ${pkgs.gnome-keyring}/lib/security/pam_gnome_keyring.so
         ''}
         auth      required      pam_permit.so
@@ -334,7 +334,7 @@ in
         auth       required                    ${pkgs.fprintd}/lib/security/pam_fprintd.so
         auth       required                    pam_env.so
         ${lib.optionalString pamCfg.login.enableGnomeKeyring ''
-          auth       [success=ok default=1]      ${pkgs.gnome.gdm}/lib/security/pam_gdm.so
+          auth       [success=ok default=1]      ${gdm}/lib/security/pam_gdm.so
           auth       optional                    ${pkgs.gnome-keyring}/lib/security/pam_gnome_keyring.so
         ''}
 
diff --git a/pkgs/by-name/gd/gdm/fix-paths.patch b/pkgs/by-name/gd/gdm/fix-paths.patch
new file mode 100644
index 000000000000..4ad417285f27
--- /dev/null
+++ b/pkgs/by-name/gd/gdm/fix-paths.patch
@@ -0,0 +1,93 @@
+diff --git a/daemon/gdm-local-display-factory.c b/daemon/gdm-local-display-factory.c
+index f2d8e155b..54b998826 100644
+--- a/daemon/gdm-local-display-factory.c
++++ b/daemon/gdm-local-display-factory.c
+@@ -245,9 +245,9 @@ struct GdmDisplayServerConfiguration {
+         const char *session_type;
+ } display_server_configuration[] = {
+ #ifdef ENABLE_WAYLAND_SUPPORT
+-        { "wayland", GDM_KEY_WAYLAND_ENABLE, "/usr/bin/Xwayland", "wayland" },
++        { "wayland", GDM_KEY_WAYLAND_ENABLE, "@xwayland@/bin/Xwayland", "wayland" },
+ #endif
+-        { "xorg", GDM_KEY_XORG_ENABLE, "/usr/bin/Xorg", "x11" },
++        { "xorg", GDM_KEY_XORG_ENABLE, "@xorgserver@/bin/Xorg", "x11" },
+         { NULL, NULL, NULL },
+ };
+ 
+diff --git a/daemon/gdm-manager.c b/daemon/gdm-manager.c
+index fc5aef6ac..c61e0046b 100644
+--- a/daemon/gdm-manager.c
++++ b/daemon/gdm-manager.c
+@@ -151,7 +151,7 @@ plymouth_is_running (void)
+         GError  *error;
+ 
+         error = NULL;
+-        res = g_spawn_command_line_sync ("plymouth --ping",
++        res = g_spawn_command_line_sync ("@plymouth@/bin/plymouth --ping",
+                                          NULL, NULL, &status, &error);
+         if (! res) {
+                 g_debug ("Could not ping plymouth: %s", error->message);
+@@ -169,7 +169,7 @@ plymouth_prepare_for_transition (void)
+         GError  *error;
+ 
+         error = NULL;
+-        res = g_spawn_command_line_sync ("plymouth deactivate",
++        res = g_spawn_command_line_sync ("@plymouth@/bin/plymouth deactivate",
+                                          NULL, NULL, NULL, &error);
+         if (! res) {
+                 g_warning ("Could not deactivate plymouth: %s", error->message);
+@@ -184,7 +184,7 @@ plymouth_quit_with_transition (void)
+         GError  *error;
+ 
+         error = NULL;
+-        res = g_spawn_command_line_async ("plymouth quit --retain-splash", &error);
++        res = g_spawn_command_line_async ("@plymouth@/bin/plymouth quit --retain-splash", &error);
+         if (! res) {
+                 g_warning ("Could not quit plymouth: %s", error->message);
+                 g_error_free (error);
+@@ -200,7 +200,7 @@ plymouth_quit_without_transition (void)
+         GError  *error;
+ 
+         error = NULL;
+-        res = g_spawn_command_line_async ("plymouth quit", &error);
++        res = g_spawn_command_line_async ("@plymouth@/bin/plymouth quit", &error);
+         if (! res) {
+                 g_warning ("Could not quit plymouth: %s", error->message);
+                 g_error_free (error);
+diff --git a/daemon/gdm-session.c b/daemon/gdm-session.c
+index a4c4b2dcf..67416b204 100644
+--- a/daemon/gdm-session.c
++++ b/daemon/gdm-session.c
+@@ -3193,16 +3193,16 @@ gdm_session_start_session (GdmSession *self,
+                  */
+                 if (run_launcher) {
+                         if (is_x11) {
+-                                program = g_strdup_printf (LIBEXECDIR "/gdm-x-session %s\"dbus-run-session -- %s\"",
++                                program = g_strdup_printf (LIBEXECDIR "/gdm-x-session %s\"@dbus@/bin/dbus-run-session --dbus-daemon=@dbus@/bin/dbus-daemon -- %s\"",
+                                                            register_session ? "--register-session " : "",
+                                                            self->selected_program);
+                         } else {
+-                                program = g_strdup_printf (LIBEXECDIR "/gdm-wayland-session %s\"dbus-run-session -- %s\"",
++                                program = g_strdup_printf (LIBEXECDIR "/gdm-wayland-session %s\"@dbus@/bin/dbus-run-session --dbus-daemon=@dbus@/bin/dbus-daemon -- %s\"",
+                                                            register_session ? "--register-session " : "",
+                                                            self->selected_program);
+                         }
+                 } else {
+-                        program = g_strdup_printf ("dbus-run-session -- %s",
++                        program = g_strdup_printf ("@dbus@/bin/dbus-run-session --dbus-daemon=@dbus@/bin/dbus-daemon -- %s",
+                                                    self->selected_program);
+                 }
+         }
+diff --git a/data/gdm.service.in b/data/gdm.service.in
+index 17e8a8de8..afc709778 100644
+--- a/data/gdm.service.in
++++ b/data/gdm.service.in
+@@ -26,7 +26,7 @@ Restart=always
+ IgnoreSIGPIPE=no
+ BusName=org.gnome.DisplayManager
+ EnvironmentFile=-${LANG_CONFIG_FILE}
+-ExecReload=/bin/kill -SIGHUP $MAINPID
++ExecReload=@coreutils@/bin/kill -SIGHUP $MAINPID
+ KeyringMode=shared
+ 
+ [Install]
diff --git a/pkgs/by-name/gd/gdm/gdm-session-worker_forward-vars.patch b/pkgs/by-name/gd/gdm/gdm-session-worker_forward-vars.patch
new file mode 100644
index 000000000000..401b6aea0c28
--- /dev/null
+++ b/pkgs/by-name/gd/gdm/gdm-session-worker_forward-vars.patch
@@ -0,0 +1,31 @@
+diff --git a/daemon/gdm-session-worker.c b/daemon/gdm-session-worker.c
+index 9ef4c5b..94da834 100644
+--- a/daemon/gdm-session-worker.c
++++ b/daemon/gdm-session-worker.c
+@@ -1515,6 +1515,16 @@ gdm_session_worker_load_env_d (GdmSessionWorker *worker)
+         g_object_unref (dir);
+ }
+ 
++static void
++gdm_session_worker_forward_var (GdmSessionWorker *worker, char const *var)
++{
++        char const *value = g_getenv(var);
++        if (value != NULL) {
++                g_debug ("forwarding %s= %s", var, value);
++                gdm_session_worker_set_environment_variable(worker, var, value);
++        }
++}
++
+ static gboolean
+ gdm_session_worker_accredit_user (GdmSessionWorker  *worker,
+                                   GError           **error)
+@@ -1559,6 +1569,9 @@ gdm_session_worker_accredit_user (GdmSessionWorker  *worker,
+                 goto out;
+         }
+ 
++        gdm_session_worker_forward_var(worker, "GDM_X_SERVER_EXTRA_ARGS");
++        gdm_session_worker_forward_var(worker, "GDM_X_SESSION_WRAPPER");
++
+         gdm_session_worker_update_environment_from_passwd_info (worker,
+                                                                 uid,
+                                                                 gid,
diff --git a/pkgs/by-name/gd/gdm/gdm-x-session_extra_args.patch b/pkgs/by-name/gd/gdm/gdm-x-session_extra_args.patch
new file mode 100644
index 000000000000..66071aa4af80
--- /dev/null
+++ b/pkgs/by-name/gd/gdm/gdm-x-session_extra_args.patch
@@ -0,0 +1,38 @@
+diff --git a/daemon/gdm-x-session.c.orig b/daemon/gdm-x-session.c
+index d835b34..1f4b7f1 100644
+--- a/daemon/gdm-x-session.c.orig
++++ b/daemon/gdm-x-session.c
+@@ -211,6 +211,7 @@ spawn_x_server (State        *state,
+         char     *vt_string = NULL;
+         char     *display_number;
+         gsize     display_number_size;
++        gchar   **xserver_extra_args = NULL;
+ 
+         auth_file = prepare_auth_file ();
+ 
+@@ -285,6 +286,17 @@ spawn_x_server (State        *state,
+         if (state->debug_enabled) {
+                 g_ptr_array_add (arguments, "-core");
+         }
++
++        if (g_getenv ("GDM_X_SERVER_EXTRA_ARGS") != NULL) {
++                g_debug ("using GDM_X_SERVER_EXTRA_ARGS: %s", g_getenv("GDM_X_SERVER_EXTRA_ARGS"));
++                xserver_extra_args = g_strsplit(g_getenv("GDM_X_SERVER_EXTRA_ARGS"), " ", -1);
++                for (gchar **extra_arg = xserver_extra_args; *extra_arg; extra_arg++) {
++                        if (strlen(*extra_arg) < 1) continue;
++			g_debug ("adding: %s", *extra_arg);
++                        g_ptr_array_add (arguments, *extra_arg);
++                }
++        }
++
+         g_ptr_array_add (arguments, NULL);
+ 
+         subprocess = g_subprocess_launcher_spawnv (launcher,
+@@ -332,6 +344,7 @@ spawn_x_server (State        *state,
+ 
+         is_running = TRUE;
+ out:
++	g_strfreev(xserver_extra_args);
+         g_clear_pointer (&auth_file, g_free);
+         g_clear_object (&data_stream);
+         g_clear_object (&subprocess);
diff --git a/pkgs/by-name/gd/gdm/gdm-x-session_session-wrapper.patch b/pkgs/by-name/gd/gdm/gdm-x-session_session-wrapper.patch
new file mode 100644
index 000000000000..58481f0730fa
--- /dev/null
+++ b/pkgs/by-name/gd/gdm/gdm-x-session_session-wrapper.patch
@@ -0,0 +1,40 @@
+diff --git a/daemon/gdm-x-session.c b/daemon/gdm-x-session.c
+index 88fe96f..b1b140a 100644
+--- a/daemon/gdm-x-session.c
++++ b/daemon/gdm-x-session.c
+@@ -664,18 +664,34 @@ spawn_session (State        *state,
+                                                           state->session_command,
+                                                           NULL);
+         } else {
++                char const *session_wrapper;
++                char *eff_session_command;
+                 int ret;
+                 char **argv;
+ 
+-                ret = g_shell_parse_argv (state->session_command,
++                session_wrapper = g_getenv("GDM_X_SESSION_WRAPPER");
++                if (session_wrapper != NULL) {
++                        char *quoted_wrapper = g_shell_quote(session_wrapper);
++                        eff_session_command = g_strjoin(" ", quoted_wrapper, state->session_command, NULL);
++                        g_free(quoted_wrapper);
++                } else {
++                        eff_session_command = state->session_command;
++                }
++
++                ret = g_shell_parse_argv (eff_session_command,
+                                           NULL,
+                                           &argv,
+                                           &error);
+ 
++                if (session_wrapper != NULL) {
++                        g_free(eff_session_command);
++                }
++
+                 if (!ret) {
+                         g_debug ("could not parse session arguments: %s", error->message);
+                         goto out;
+                 }
++
+                 subprocess = g_subprocess_launcher_spawnv (launcher,
+                                                            (const char * const *) argv,
+                                                            &error);
diff --git a/pkgs/by-name/gd/gdm/org.gnome.login-screen.gschema.override b/pkgs/by-name/gd/gdm/org.gnome.login-screen.gschema.override
new file mode 100644
index 000000000000..8c17f494b0f2
--- /dev/null
+++ b/pkgs/by-name/gd/gdm/org.gnome.login-screen.gschema.override
@@ -0,0 +1,2 @@
+[org.gnome.login-screen]
+logo='@icon@'
diff --git a/pkgs/by-name/gd/gdm/package.nix b/pkgs/by-name/gd/gdm/package.nix
new file mode 100644
index 000000000000..0055b0cd378b
--- /dev/null
+++ b/pkgs/by-name/gd/gdm/package.nix
@@ -0,0 +1,204 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  fetchpatch,
+  substituteAll,
+  meson,
+  ninja,
+  pkg-config,
+  glib,
+  json-glib,
+  itstool,
+  xorg,
+  accountsservice,
+  libX11,
+  gnome,
+  systemd,
+  dconf,
+  gtk3,
+  libcanberra-gtk3,
+  pam,
+  libgudev,
+  libselinux,
+  keyutils,
+  audit,
+  gobject-introspection,
+  plymouth,
+  coreutils,
+  xorgserver,
+  xwayland,
+  dbus,
+  nixos-icons,
+  runCommand,
+}:
+
+let
+
+  override = substituteAll {
+    src = ./org.gnome.login-screen.gschema.override;
+    icon = "${nixos-icons}/share/icons/hicolor/scalable/apps/nix-snowflake-white.svg";
+  };
+
+in
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gdm";
+  version = "46.2";
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/gdm/${lib.versions.major finalAttrs.version}/gdm-${finalAttrs.version}.tar.xz";
+    hash = "sha256-TuNFQioWU3FQzYQkUM2lKyyoaYS8Ue4gzcAl3PS9Jos=";
+  };
+
+  mesonFlags = [
+    "-Dgdm-xsession=true"
+    # TODO: Setup a default-path? https://gitlab.gnome.org/GNOME/gdm/-/blob/6fc40ac6aa37c8ad87c32f0b1a5d813d34bf7770/meson_options.txt#L6
+    "-Dinitial-vt=${finalAttrs.passthru.initialVT}"
+    "-Dudev-dir=${placeholder "out"}/lib/udev/rules.d"
+    "-Dsystemdsystemunitdir=${placeholder "out"}/lib/systemd/system"
+    "-Dsystemduserunitdir=${placeholder "out"}/lib/systemd/user"
+    "--sysconfdir=/etc"
+    "--localstatedir=/var"
+  ];
+
+  nativeBuildInputs = [
+    dconf
+    glib # for glib-compile-schemas
+    itstool
+    meson
+    ninja
+    pkg-config
+    gobject-introspection
+  ];
+
+  buildInputs = [
+    accountsservice
+    audit
+    glib
+    json-glib
+    gtk3
+    keyutils
+    libX11
+    libcanberra-gtk3
+    libgudev
+    libselinux
+    pam
+    plymouth
+    systemd
+    xorg.libXdmcp
+  ];
+
+  patches = [
+    # GDM fails to find g-s with the following error in the journal.
+    # gdm-x-session[976]: dbus-run-session: failed to exec 'gnome-session': No such file or directory
+    # https://gitlab.gnome.org/GNOME/gdm/-/merge_requests/92
+    (fetchpatch {
+      url = "https://gitlab.gnome.org/GNOME/gdm/-/commit/ccecd9c975d04da80db4cd547b67a1a94fa83292.patch";
+      hash = "sha256-5hKS9wjjhuSAYwXct5vS0dPbmPRIINJoLC0Zm1naz6Q=";
+      revert = true;
+    })
+
+    # Change hardcoded paths to nix store paths.
+    (substituteAll {
+      src = ./fix-paths.patch;
+      inherit
+        coreutils
+        plymouth
+        xorgserver
+        xwayland
+        dbus
+        ;
+    })
+
+    # The following patches implement certain environment variables in GDM which are set by
+    # the gdm configuration module (nixos/modules/services/x11/display-managers/gdm.nix).
+
+    ./gdm-x-session_extra_args.patch
+
+    # Allow specifying a wrapper for running the session command.
+    ./gdm-x-session_session-wrapper.patch
+
+    # Forwards certain environment variables to the gdm-x-session child process
+    # to ensure that the above two patches actually work.
+    ./gdm-session-worker_forward-vars.patch
+
+    # Set up the environment properly when launching sessions
+    # https://github.com/NixOS/nixpkgs/issues/48255
+    ./reset-environment.patch
+  ];
+
+  postPatch = ''
+    # Upstream checks some common paths to find an `X` binary. We already know it.
+    echo #!/bin/sh > build-aux/find-x-server.sh
+    echo "echo ${lib.getBin xorg.xorgserver}/bin/X" >> build-aux/find-x-server.sh
+    patchShebangs build-aux/find-x-server.sh
+  '';
+
+  preInstall = ''
+    install -D ${override} "$DESTDIR/$out/share/glib-2.0/schemas/org.gnome.login-screen.gschema.override"
+  '';
+
+  postInstall = ''
+    # Move stuff from DESTDIR to proper location.
+    for o in $(getAllOutputNames); do
+        # debug is created later by _separateDebugInfo hook.
+        if [[ "$o" = "debug" ]]; then continue; fi
+        mv "$DESTDIR''${!o}" "$(dirname "''${!o}")"
+    done
+
+    mv "$DESTDIR/etc" "$out"
+
+    # Ensure we did not forget to install anything.
+    rmdir --parents --ignore-fail-on-non-empty "$DESTDIR${builtins.storeDir}"
+    ! test -e "$DESTDIR"
+
+    # We are setting DESTDIR so the post-install script does not compile the schemas.
+    glib-compile-schemas "$out/share/glib-2.0/schemas"
+  '';
+
+  env = {
+    # HACK: We want to install configuration files to $out/etc
+    # but GDM should read them from /etc on a NixOS system.
+    # With autotools, it was possible to override Make variables
+    # at install time but Meson does not support this
+    # so we need to convince it to install all files to a temporary
+    # location using DESTDIR and then move it to proper one in postInstall.
+    DESTDIR = "dest";
+  };
+
+  separateDebugInfo = true;
+
+  passthru = {
+    updateScript = gnome.updateScript { packageName = "gdm"; };
+
+    # Used in GDM NixOS module
+    # Don't remove.
+    initialVT = "7";
+    dconfDb = "${finalAttrs.finalPackage}/share/gdm/greeter-dconf-defaults";
+    dconfProfile = "user-db:user\nfile-db:${finalAttrs.passthru.dconfDb}";
+
+    tests = {
+      profile = runCommand "gdm-profile-test" { } ''
+        if test "${finalAttrs.passthru.dconfProfile}" != "$(cat ${finalAttrs.finalPackage}/share/dconf/profile/gdm)"; then
+          echo "GDM dconf profile changed, please update gdm.nix"
+          exit 1
+        fi
+        touch $out
+      '';
+    };
+  };
+
+  meta = with lib; {
+    description = "Program that manages graphical display servers and handles graphical user logins";
+    homepage = "https://gitlab.gnome.org/GNOME/gdm";
+    license = licenses.gpl2Plus;
+    maintainers = teams.gnome.members;
+    platforms = platforms.linux;
+  };
+})
diff --git a/pkgs/by-name/gd/gdm/reset-environment.patch b/pkgs/by-name/gd/gdm/reset-environment.patch
new file mode 100644
index 000000000000..61defd9c4bc2
--- /dev/null
+++ b/pkgs/by-name/gd/gdm/reset-environment.patch
@@ -0,0 +1,20 @@
+--- a/daemon/gdm-wayland-session.c
++++ b/daemon/gdm-wayland-session.c
+@@ -285,6 +285,7 @@ spawn_session (State        *state,
+                                                     "WAYLAND_DISPLAY",
+                                                     "WAYLAND_SOCKET",
+                                                     "GNOME_SHELL_SESSION_MODE",
++                                                    "__NIXOS_SET_ENVIRONMENT_DONE",
+                                                     NULL };
+ 
+         g_debug ("Running wayland session");
+--- a/daemon/gdm-x-session.c
++++ b/daemon/gdm-x-session.c
+@@ -610,6 +610,7 @@ spawn_session (State        *state,
+                                                      "WAYLAND_DISPLAY",
+                                                      "WAYLAND_SOCKET",
+                                                      "GNOME_SHELL_SESSION_MODE",
++                                                     "__NIXOS_SET_ENVIRONMENT_DONE",
+                                                      NULL };
+ 
+         g_debug ("Running X session");
diff --git a/pkgs/desktops/gnome/core/gdm/default.nix b/pkgs/desktops/gnome/core/gdm/default.nix
deleted file mode 100644
index 23d1a317167f..000000000000
--- a/pkgs/desktops/gnome/core/gdm/default.nix
+++ /dev/null
@@ -1,207 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  fetchpatch,
-  substituteAll,
-  meson,
-  ninja,
-  pkg-config,
-  glib,
-  json-glib,
-  itstool,
-  xorg,
-  accountsservice,
-  libX11,
-  gnome,
-  systemd,
-  dconf,
-  gtk3,
-  libcanberra-gtk3,
-  pam,
-  libgudev,
-  libselinux,
-  keyutils,
-  audit,
-  gobject-introspection,
-  plymouth,
-  coreutils,
-  xorgserver,
-  xwayland,
-  dbus,
-  nixos-icons,
-  runCommand,
-}:
-
-let
-
-  override = substituteAll {
-    src = ./org.gnome.login-screen.gschema.override;
-    icon = "${nixos-icons}/share/icons/hicolor/scalable/apps/nix-snowflake-white.svg";
-  };
-
-in
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "gdm";
-  version = "46.2";
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/gdm/${lib.versions.major finalAttrs.version}/gdm-${finalAttrs.version}.tar.xz";
-    hash = "sha256-TuNFQioWU3FQzYQkUM2lKyyoaYS8Ue4gzcAl3PS9Jos=";
-  };
-
-  mesonFlags = [
-    "-Dgdm-xsession=true"
-    # TODO: Setup a default-path? https://gitlab.gnome.org/GNOME/gdm/-/blob/6fc40ac6aa37c8ad87c32f0b1a5d813d34bf7770/meson_options.txt#L6
-    "-Dinitial-vt=${finalAttrs.passthru.initialVT}"
-    "-Dudev-dir=${placeholder "out"}/lib/udev/rules.d"
-    "-Dsystemdsystemunitdir=${placeholder "out"}/lib/systemd/system"
-    "-Dsystemduserunitdir=${placeholder "out"}/lib/systemd/user"
-    "--sysconfdir=/etc"
-    "--localstatedir=/var"
-  ];
-
-  nativeBuildInputs = [
-    dconf
-    glib # for glib-compile-schemas
-    itstool
-    meson
-    ninja
-    pkg-config
-    gobject-introspection
-  ];
-
-  buildInputs = [
-    accountsservice
-    audit
-    glib
-    json-glib
-    gtk3
-    keyutils
-    libX11
-    libcanberra-gtk3
-    libgudev
-    libselinux
-    pam
-    plymouth
-    systemd
-    xorg.libXdmcp
-  ];
-
-  patches = [
-    # GDM fails to find g-s with the following error in the journal.
-    # gdm-x-session[976]: dbus-run-session: failed to exec 'gnome-session': No such file or directory
-    # https://gitlab.gnome.org/GNOME/gdm/-/merge_requests/92
-    (fetchpatch {
-      url = "https://gitlab.gnome.org/GNOME/gdm/-/commit/ccecd9c975d04da80db4cd547b67a1a94fa83292.patch";
-      hash = "sha256-5hKS9wjjhuSAYwXct5vS0dPbmPRIINJoLC0Zm1naz6Q=";
-      revert = true;
-    })
-
-    # Change hardcoded paths to nix store paths.
-    (substituteAll {
-      src = ./fix-paths.patch;
-      inherit
-        coreutils
-        plymouth
-        xorgserver
-        xwayland
-        dbus
-        ;
-    })
-
-    # The following patches implement certain environment variables in GDM which are set by
-    # the gdm configuration module (nixos/modules/services/x11/display-managers/gdm.nix).
-
-    ./gdm-x-session_extra_args.patch
-
-    # Allow specifying a wrapper for running the session command.
-    ./gdm-x-session_session-wrapper.patch
-
-    # Forwards certain environment variables to the gdm-x-session child process
-    # to ensure that the above two patches actually work.
-    ./gdm-session-worker_forward-vars.patch
-
-    # Set up the environment properly when launching sessions
-    # https://github.com/NixOS/nixpkgs/issues/48255
-    ./reset-environment.patch
-  ];
-
-  postPatch = ''
-    # Upstream checks some common paths to find an `X` binary. We already know it.
-    echo #!/bin/sh > build-aux/find-x-server.sh
-    echo "echo ${lib.getBin xorg.xorgserver}/bin/X" >> build-aux/find-x-server.sh
-    patchShebangs build-aux/find-x-server.sh
-  '';
-
-  preInstall = ''
-    install -D ${override} "$DESTDIR/$out/share/glib-2.0/schemas/org.gnome.login-screen.gschema.override"
-  '';
-
-  postInstall = ''
-    # Move stuff from DESTDIR to proper location.
-    for o in $(getAllOutputNames); do
-        # debug is created later by _separateDebugInfo hook.
-        if [[ "$o" = "debug" ]]; then continue; fi
-        mv "$DESTDIR''${!o}" "$(dirname "''${!o}")"
-    done
-
-    mv "$DESTDIR/etc" "$out"
-
-    # Ensure we did not forget to install anything.
-    rmdir --parents --ignore-fail-on-non-empty "$DESTDIR${builtins.storeDir}"
-    ! test -e "$DESTDIR"
-
-    # We are setting DESTDIR so the post-install script does not compile the schemas.
-    glib-compile-schemas "$out/share/glib-2.0/schemas"
-  '';
-
-  env = {
-    # HACK: We want to install configuration files to $out/etc
-    # but GDM should read them from /etc on a NixOS system.
-    # With autotools, it was possible to override Make variables
-    # at install time but Meson does not support this
-    # so we need to convince it to install all files to a temporary
-    # location using DESTDIR and then move it to proper one in postInstall.
-    DESTDIR = "dest";
-  };
-
-  separateDebugInfo = true;
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      packageName = "gdm";
-      attrPath = "gnome.gdm";
-    };
-
-    # Used in GDM NixOS module
-    # Don't remove.
-    initialVT = "7";
-    dconfDb = "${finalAttrs.finalPackage}/share/gdm/greeter-dconf-defaults";
-    dconfProfile = "user-db:user\nfile-db:${finalAttrs.passthru.dconfDb}";
-
-    tests = {
-      profile = runCommand "gdm-profile-test" { } ''
-        if test "${finalAttrs.passthru.dconfProfile}" != "$(cat ${finalAttrs.finalPackage}/share/dconf/profile/gdm)"; then
-          echo "GDM dconf profile changed, please update gdm.nix"
-          exit 1
-        fi
-        touch $out
-      '';
-    };
-  };
-
-  meta = with lib; {
-    description = "Program that manages graphical display servers and handles graphical user logins";
-    homepage = "https://gitlab.gnome.org/GNOME/gdm";
-    license = licenses.gpl2Plus;
-    maintainers = teams.gnome.members;
-    platforms = platforms.linux;
-  };
-})
diff --git a/pkgs/desktops/gnome/core/gdm/fix-paths.patch b/pkgs/desktops/gnome/core/gdm/fix-paths.patch
deleted file mode 100644
index 4ad417285f27..000000000000
--- a/pkgs/desktops/gnome/core/gdm/fix-paths.patch
+++ /dev/null
@@ -1,93 +0,0 @@
-diff --git a/daemon/gdm-local-display-factory.c b/daemon/gdm-local-display-factory.c
-index f2d8e155b..54b998826 100644
---- a/daemon/gdm-local-display-factory.c
-+++ b/daemon/gdm-local-display-factory.c
-@@ -245,9 +245,9 @@ struct GdmDisplayServerConfiguration {
-         const char *session_type;
- } display_server_configuration[] = {
- #ifdef ENABLE_WAYLAND_SUPPORT
--        { "wayland", GDM_KEY_WAYLAND_ENABLE, "/usr/bin/Xwayland", "wayland" },
-+        { "wayland", GDM_KEY_WAYLAND_ENABLE, "@xwayland@/bin/Xwayland", "wayland" },
- #endif
--        { "xorg", GDM_KEY_XORG_ENABLE, "/usr/bin/Xorg", "x11" },
-+        { "xorg", GDM_KEY_XORG_ENABLE, "@xorgserver@/bin/Xorg", "x11" },
-         { NULL, NULL, NULL },
- };
- 
-diff --git a/daemon/gdm-manager.c b/daemon/gdm-manager.c
-index fc5aef6ac..c61e0046b 100644
---- a/daemon/gdm-manager.c
-+++ b/daemon/gdm-manager.c
-@@ -151,7 +151,7 @@ plymouth_is_running (void)
-         GError  *error;
- 
-         error = NULL;
--        res = g_spawn_command_line_sync ("plymouth --ping",
-+        res = g_spawn_command_line_sync ("@plymouth@/bin/plymouth --ping",
-                                          NULL, NULL, &status, &error);
-         if (! res) {
-                 g_debug ("Could not ping plymouth: %s", error->message);
-@@ -169,7 +169,7 @@ plymouth_prepare_for_transition (void)
-         GError  *error;
- 
-         error = NULL;
--        res = g_spawn_command_line_sync ("plymouth deactivate",
-+        res = g_spawn_command_line_sync ("@plymouth@/bin/plymouth deactivate",
-                                          NULL, NULL, NULL, &error);
-         if (! res) {
-                 g_warning ("Could not deactivate plymouth: %s", error->message);
-@@ -184,7 +184,7 @@ plymouth_quit_with_transition (void)
-         GError  *error;
- 
-         error = NULL;
--        res = g_spawn_command_line_async ("plymouth quit --retain-splash", &error);
-+        res = g_spawn_command_line_async ("@plymouth@/bin/plymouth quit --retain-splash", &error);
-         if (! res) {
-                 g_warning ("Could not quit plymouth: %s", error->message);
-                 g_error_free (error);
-@@ -200,7 +200,7 @@ plymouth_quit_without_transition (void)
-         GError  *error;
- 
-         error = NULL;
--        res = g_spawn_command_line_async ("plymouth quit", &error);
-+        res = g_spawn_command_line_async ("@plymouth@/bin/plymouth quit", &error);
-         if (! res) {
-                 g_warning ("Could not quit plymouth: %s", error->message);
-                 g_error_free (error);
-diff --git a/daemon/gdm-session.c b/daemon/gdm-session.c
-index a4c4b2dcf..67416b204 100644
---- a/daemon/gdm-session.c
-+++ b/daemon/gdm-session.c
-@@ -3193,16 +3193,16 @@ gdm_session_start_session (GdmSession *self,
-                  */
-                 if (run_launcher) {
-                         if (is_x11) {
--                                program = g_strdup_printf (LIBEXECDIR "/gdm-x-session %s\"dbus-run-session -- %s\"",
-+                                program = g_strdup_printf (LIBEXECDIR "/gdm-x-session %s\"@dbus@/bin/dbus-run-session --dbus-daemon=@dbus@/bin/dbus-daemon -- %s\"",
-                                                            register_session ? "--register-session " : "",
-                                                            self->selected_program);
-                         } else {
--                                program = g_strdup_printf (LIBEXECDIR "/gdm-wayland-session %s\"dbus-run-session -- %s\"",
-+                                program = g_strdup_printf (LIBEXECDIR "/gdm-wayland-session %s\"@dbus@/bin/dbus-run-session --dbus-daemon=@dbus@/bin/dbus-daemon -- %s\"",
-                                                            register_session ? "--register-session " : "",
-                                                            self->selected_program);
-                         }
-                 } else {
--                        program = g_strdup_printf ("dbus-run-session -- %s",
-+                        program = g_strdup_printf ("@dbus@/bin/dbus-run-session --dbus-daemon=@dbus@/bin/dbus-daemon -- %s",
-                                                    self->selected_program);
-                 }
-         }
-diff --git a/data/gdm.service.in b/data/gdm.service.in
-index 17e8a8de8..afc709778 100644
---- a/data/gdm.service.in
-+++ b/data/gdm.service.in
-@@ -26,7 +26,7 @@ Restart=always
- IgnoreSIGPIPE=no
- BusName=org.gnome.DisplayManager
- EnvironmentFile=-${LANG_CONFIG_FILE}
--ExecReload=/bin/kill -SIGHUP $MAINPID
-+ExecReload=@coreutils@/bin/kill -SIGHUP $MAINPID
- KeyringMode=shared
- 
- [Install]
diff --git a/pkgs/desktops/gnome/core/gdm/gdm-session-worker_forward-vars.patch b/pkgs/desktops/gnome/core/gdm/gdm-session-worker_forward-vars.patch
deleted file mode 100644
index 401b6aea0c28..000000000000
--- a/pkgs/desktops/gnome/core/gdm/gdm-session-worker_forward-vars.patch
+++ /dev/null
@@ -1,31 +0,0 @@
-diff --git a/daemon/gdm-session-worker.c b/daemon/gdm-session-worker.c
-index 9ef4c5b..94da834 100644
---- a/daemon/gdm-session-worker.c
-+++ b/daemon/gdm-session-worker.c
-@@ -1515,6 +1515,16 @@ gdm_session_worker_load_env_d (GdmSessionWorker *worker)
-         g_object_unref (dir);
- }
- 
-+static void
-+gdm_session_worker_forward_var (GdmSessionWorker *worker, char const *var)
-+{
-+        char const *value = g_getenv(var);
-+        if (value != NULL) {
-+                g_debug ("forwarding %s= %s", var, value);
-+                gdm_session_worker_set_environment_variable(worker, var, value);
-+        }
-+}
-+
- static gboolean
- gdm_session_worker_accredit_user (GdmSessionWorker  *worker,
-                                   GError           **error)
-@@ -1559,6 +1569,9 @@ gdm_session_worker_accredit_user (GdmSessionWorker  *worker,
-                 goto out;
-         }
- 
-+        gdm_session_worker_forward_var(worker, "GDM_X_SERVER_EXTRA_ARGS");
-+        gdm_session_worker_forward_var(worker, "GDM_X_SESSION_WRAPPER");
-+
-         gdm_session_worker_update_environment_from_passwd_info (worker,
-                                                                 uid,
-                                                                 gid,
diff --git a/pkgs/desktops/gnome/core/gdm/gdm-x-session_extra_args.patch b/pkgs/desktops/gnome/core/gdm/gdm-x-session_extra_args.patch
deleted file mode 100644
index 66071aa4af80..000000000000
--- a/pkgs/desktops/gnome/core/gdm/gdm-x-session_extra_args.patch
+++ /dev/null
@@ -1,38 +0,0 @@
-diff --git a/daemon/gdm-x-session.c.orig b/daemon/gdm-x-session.c
-index d835b34..1f4b7f1 100644
---- a/daemon/gdm-x-session.c.orig
-+++ b/daemon/gdm-x-session.c
-@@ -211,6 +211,7 @@ spawn_x_server (State        *state,
-         char     *vt_string = NULL;
-         char     *display_number;
-         gsize     display_number_size;
-+        gchar   **xserver_extra_args = NULL;
- 
-         auth_file = prepare_auth_file ();
- 
-@@ -285,6 +286,17 @@ spawn_x_server (State        *state,
-         if (state->debug_enabled) {
-                 g_ptr_array_add (arguments, "-core");
-         }
-+
-+        if (g_getenv ("GDM_X_SERVER_EXTRA_ARGS") != NULL) {
-+                g_debug ("using GDM_X_SERVER_EXTRA_ARGS: %s", g_getenv("GDM_X_SERVER_EXTRA_ARGS"));
-+                xserver_extra_args = g_strsplit(g_getenv("GDM_X_SERVER_EXTRA_ARGS"), " ", -1);
-+                for (gchar **extra_arg = xserver_extra_args; *extra_arg; extra_arg++) {
-+                        if (strlen(*extra_arg) < 1) continue;
-+			g_debug ("adding: %s", *extra_arg);
-+                        g_ptr_array_add (arguments, *extra_arg);
-+                }
-+        }
-+
-         g_ptr_array_add (arguments, NULL);
- 
-         subprocess = g_subprocess_launcher_spawnv (launcher,
-@@ -332,6 +344,7 @@ spawn_x_server (State        *state,
- 
-         is_running = TRUE;
- out:
-+	g_strfreev(xserver_extra_args);
-         g_clear_pointer (&auth_file, g_free);
-         g_clear_object (&data_stream);
-         g_clear_object (&subprocess);
diff --git a/pkgs/desktops/gnome/core/gdm/gdm-x-session_session-wrapper.patch b/pkgs/desktops/gnome/core/gdm/gdm-x-session_session-wrapper.patch
deleted file mode 100644
index 58481f0730fa..000000000000
--- a/pkgs/desktops/gnome/core/gdm/gdm-x-session_session-wrapper.patch
+++ /dev/null
@@ -1,40 +0,0 @@
-diff --git a/daemon/gdm-x-session.c b/daemon/gdm-x-session.c
-index 88fe96f..b1b140a 100644
---- a/daemon/gdm-x-session.c
-+++ b/daemon/gdm-x-session.c
-@@ -664,18 +664,34 @@ spawn_session (State        *state,
-                                                           state->session_command,
-                                                           NULL);
-         } else {
-+                char const *session_wrapper;
-+                char *eff_session_command;
-                 int ret;
-                 char **argv;
- 
--                ret = g_shell_parse_argv (state->session_command,
-+                session_wrapper = g_getenv("GDM_X_SESSION_WRAPPER");
-+                if (session_wrapper != NULL) {
-+                        char *quoted_wrapper = g_shell_quote(session_wrapper);
-+                        eff_session_command = g_strjoin(" ", quoted_wrapper, state->session_command, NULL);
-+                        g_free(quoted_wrapper);
-+                } else {
-+                        eff_session_command = state->session_command;
-+                }
-+
-+                ret = g_shell_parse_argv (eff_session_command,
-                                           NULL,
-                                           &argv,
-                                           &error);
- 
-+                if (session_wrapper != NULL) {
-+                        g_free(eff_session_command);
-+                }
-+
-                 if (!ret) {
-                         g_debug ("could not parse session arguments: %s", error->message);
-                         goto out;
-                 }
-+
-                 subprocess = g_subprocess_launcher_spawnv (launcher,
-                                                            (const char * const *) argv,
-                                                            &error);
diff --git a/pkgs/desktops/gnome/core/gdm/org.gnome.login-screen.gschema.override b/pkgs/desktops/gnome/core/gdm/org.gnome.login-screen.gschema.override
deleted file mode 100644
index 8c17f494b0f2..000000000000
--- a/pkgs/desktops/gnome/core/gdm/org.gnome.login-screen.gschema.override
+++ /dev/null
@@ -1,2 +0,0 @@
-[org.gnome.login-screen]
-logo='@icon@'
diff --git a/pkgs/desktops/gnome/core/gdm/reset-environment.patch b/pkgs/desktops/gnome/core/gdm/reset-environment.patch
deleted file mode 100644
index 61defd9c4bc2..000000000000
--- a/pkgs/desktops/gnome/core/gdm/reset-environment.patch
+++ /dev/null
@@ -1,20 +0,0 @@
---- a/daemon/gdm-wayland-session.c
-+++ b/daemon/gdm-wayland-session.c
-@@ -285,6 +285,7 @@ spawn_session (State        *state,
-                                                     "WAYLAND_DISPLAY",
-                                                     "WAYLAND_SOCKET",
-                                                     "GNOME_SHELL_SESSION_MODE",
-+                                                    "__NIXOS_SET_ENVIRONMENT_DONE",
-                                                     NULL };
- 
-         g_debug ("Running wayland session");
---- a/daemon/gdm-x-session.c
-+++ b/daemon/gdm-x-session.c
-@@ -610,6 +610,7 @@ spawn_session (State        *state,
-                                                      "WAYLAND_DISPLAY",
-                                                      "WAYLAND_SOCKET",
-                                                      "GNOME_SHELL_SESSION_MODE",
-+                                                     "__NIXOS_SET_ENVIRONMENT_DONE",
-                                                      NULL };
- 
-         g_debug ("Running X session");
diff --git a/pkgs/desktops/gnome/default.nix b/pkgs/desktops/gnome/default.nix
index 8714314df445..b0c36527ca80 100644
--- a/pkgs/desktops/gnome/default.nix
+++ b/pkgs/desktops/gnome/default.nix
@@ -22,8 +22,6 @@ in
 
   caribou = callPackage ./core/caribou { };
 
-  gdm = callPackage ./core/gdm { };
-
   gnome-bluetooth = callPackage ./core/gnome-bluetooth { };
 
   gnome-bluetooth_1_0 = callPackage ./core/gnome-bluetooth/1.0 { };
@@ -112,6 +110,7 @@ in
   file-roller = lib.warn "The ‘gnome.file-roller’ was moved to top-level. Please use ‘pkgs.file-roller’ directly." pkgs.file-roller; # Added on 2024-06-13.
   five-or-more = lib.warn "The ‘gnome.five-or-more’ was moved to top-level. Please use ‘pkgs.five-or-more’ directly." pkgs.five-or-more; # Added on 2024-08-11.
   four-in-a-row = lib.warn "The ‘gnome.four-in-a-row’ was moved to top-level. Please use ‘pkgs.four-in-a-row’ directly." pkgs.four-in-a-row; # Added on 2024-08-11.
+  gdm = lib.warn "The ‘gnome.gdm’ was moved to top-level. Please use ‘pkgs.gdm’ directly." pkgs.gdm; # Added on 2024-08-11.
   geary = lib.warn "The ‘gnome.geary’ was moved to top-level. Please use ‘pkgs.geary’ directly." pkgs.geary; # Added on 2024-06-22.
   ghex = lib.warn "The ‘gnome.ghex’ was moved to top-level. Please use ‘pkgs.ghex’ directly." pkgs.ghex; # Added on 2024-06-22.
   gitg = lib.warn "The ‘gnome.gitg’ was moved to top-level. Please use ‘pkgs.gitg’ directly." pkgs.gitg; # Added on 2024-06-22.
