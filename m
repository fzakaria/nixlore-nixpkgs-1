From: "Izorkin" <izorkin@elven.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dovecot: remove hard coding path to module dir
Date: Thu, 06 Mar 2025 16:48:40 +0000
Message-ID: <387642.patch.a6a9bb97250c@nixpkgs.nixlore.dev>
In-Reply-To: <387642@nixpkgs.nixlore.dev>
References: <387642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387642/commits/a6a9bb97250c3306ea97841590e35383f5237aa0
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2505.section.md   |   2 +
 nixos/modules/services/mail/dovecot.nix       |  16 +-
 .../do/dovecot-fts-flatcurve/package.nix      |   2 +-
 .../by-name/do/dovecot_fts_xapian/package.nix |   2 +-
 .../by-name/do/dovecot_pigeonhole/package.nix |   2 +-
 .../mail/dovecot/2.3.x-module_dir.patch       | 165 ------------------
 pkgs/servers/mail/dovecot/default.nix         |   7 +-
 .../mail/dovecot/load-extended-modules.patch  |  12 ++
 8 files changed, 23 insertions(+), 185 deletions(-)
 delete mode 100644 pkgs/servers/mail/dovecot/2.3.x-module_dir.patch
 create mode 100644 pkgs/servers/mail/dovecot/load-extended-modules.patch

diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
index a4eaebdcbba0..689c52c05c32 100644
--- a/nixos/doc/manual/release-notes/rl-2505.section.md
+++ b/nixos/doc/manual/release-notes/rl-2505.section.md
@@ -559,6 +559,8 @@
 
 - For matrix homeserver Synapse we are now following the upstream recommendation to enable jemalloc as the memory allocator by default.
 
+- In `dovecot` package removed hard coding path to module directory.
+
 - `services.kmonad` now creates a determinate symlink (in `/dev/input/by-id/`) to each of KMonad virtual devices.
 
 - `services.gitea` now supports CAPTCHA usage through the `services.gitea.captcha` variable.
diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
index c513ee9173df..54a0bdf9734f 100644
--- a/nixos/modules/services/mail/dovecot.nix
+++ b/nixos/modules/services/mail/dovecot.nix
@@ -111,6 +111,7 @@ let
       base_dir = ${baseDir}
       protocols = ${concatStringsSep " " cfg.protocols}
       sendmail_path = /run/wrappers/bin/sendmail
+      mail_plugin_dir = /run/current-system/sw/lib/dovecot/modules
       # defining mail_plugins must be done before the first protocol {} filter because of https://doc.dovecot.org/configuration_manual/config_file/config_file_syntax/#variable-expansion
       mail_plugins = $mail_plugins ${concatStringsSep " " cfg.mailPlugins.globally.enable}
     ''
@@ -207,13 +208,6 @@ let
     cfg.extraConfig
   ];
 
-  modulesDir = pkgs.symlinkJoin {
-    name = "dovecot-modules";
-    paths = map (pkg: "${pkg}/lib/dovecot") (
-      [ dovecotPkg ] ++ map (module: module.override { dovecot = dovecotPkg; }) cfg.modules
-    );
-  };
-
   mailboxConfig =
     mailbox:
     ''
@@ -414,9 +408,7 @@ in
       default = [ ];
       example = literalExpression "[ pkgs.dovecot_pigeonhole ]";
       description = ''
-        Symlinks the contents of lib/dovecot of every given package into
-        /etc/dovecot/modules. This will make the given modules available
-        if a dovecot package with the module_dir patch applied is being used.
+        Load extended modules.
       '';
     };
 
@@ -702,7 +694,6 @@ in
         ${cfg.mailGroup} = { };
       };
 
-    environment.etc."dovecot/modules".source = modulesDir;
     environment.etc."dovecot/dovecot.conf".source = cfg.configFile;
 
     systemd.services.dovecot2 = {
@@ -712,7 +703,6 @@ in
       wantedBy = [ "multi-user.target" ];
       restartTriggers = [
         cfg.configFile
-        modulesDir
       ];
 
       startLimitIntervalSec = 60; # 1 min
@@ -768,7 +758,7 @@ in
         '';
     };
 
-    environment.systemPackages = [ dovecotPkg ];
+    environment.systemPackages = [ dovecotPkg ] ++ cfg.modules;
 
     warnings = warnAboutExtraConfigCollisions;
 
diff --git a/pkgs/by-name/do/dovecot-fts-flatcurve/package.nix b/pkgs/by-name/do/dovecot-fts-flatcurve/package.nix
index 65dac4a74402..a142a6e73c8f 100644
--- a/pkgs/by-name/do/dovecot-fts-flatcurve/package.nix
+++ b/pkgs/by-name/do/dovecot-fts-flatcurve/package.nix
@@ -30,7 +30,7 @@ stdenv.mkDerivation rec {
 
   configureFlags = [
     "--with-dovecot=${dovecot}/lib/dovecot"
-    "--with-moduledir=$(out)/lib/dovecot"
+    "--with-moduledir=${placeholder "out"}/lib/dovecot/modules"
   ];
 
   meta = with lib; {
diff --git a/pkgs/by-name/do/dovecot_fts_xapian/package.nix b/pkgs/by-name/do/dovecot_fts_xapian/package.nix
index abc349f8209c..6b0f6e5afbd7 100644
--- a/pkgs/by-name/do/dovecot_fts_xapian/package.nix
+++ b/pkgs/by-name/do/dovecot_fts_xapian/package.nix
@@ -38,7 +38,7 @@ stdenv.mkDerivation rec {
 
   configureFlags = [
     "--with-dovecot=${dovecot}/lib/dovecot"
-    "--with-moduledir=$(out)/lib/dovecot"
+    "--with-moduledir=${placeholder "out"}/lib/dovecot/modules"
   ];
 
   meta = with lib; {
diff --git a/pkgs/by-name/do/dovecot_pigeonhole/package.nix b/pkgs/by-name/do/dovecot_pigeonhole/package.nix
index 9db66908806f..e45671491597 100644
--- a/pkgs/by-name/do/dovecot_pigeonhole/package.nix
+++ b/pkgs/by-name/do/dovecot_pigeonhole/package.nix
@@ -33,8 +33,8 @@ stdenv.mkDerivation rec {
 
   configureFlags = [
     "--with-dovecot=${dovecot}/lib/dovecot"
+    "--with-moduledir=${placeholder "out"}/lib/dovecot/modules"
     "--without-dovecot-install-dirs"
-    "--with-moduledir=$(out)/lib/dovecot"
   ];
 
   enableParallelBuilding = true;
diff --git a/pkgs/servers/mail/dovecot/2.3.x-module_dir.patch b/pkgs/servers/mail/dovecot/2.3.x-module_dir.patch
deleted file mode 100644
index 0f987b44d8a2..000000000000
--- a/pkgs/servers/mail/dovecot/2.3.x-module_dir.patch
+++ /dev/null
@@ -1,165 +0,0 @@
-diff -ru dovecot-2.3.9.2.orig/src/auth/main.c dovecot-2.3.9.2/src/auth/main.c
---- dovecot-2.3.9.2.orig/src/auth/main.c	2019-12-13 14:12:00.000000000 +0100
-+++ dovecot-2.3.9.2/src/auth/main.c	2019-12-15 19:46:52.101597499 +0100
-@@ -191,7 +191,7 @@
- 	mod_set.debug = global_auth_settings->debug;
- 	mod_set.filter_callback = auth_module_filter;
- 
--	modules = module_dir_load(AUTH_MODULE_DIR, NULL, &mod_set);
-+	modules = module_dir_load("/etc/dovecot/modules/auth", NULL, &mod_set);
- 	module_dir_init(modules);
- 
- 	if (!worker)
-@@ -222,7 +222,7 @@
- 	mod_set.debug = global_auth_settings->debug;
- 	mod_set.ignore_missing = TRUE;
- 
--	modules = module_dir_load_missing(modules, AUTH_MODULE_DIR, names,
-+	modules = module_dir_load_missing(modules, "/etc/dovecot/modules/auth", names,
- 					  &mod_set);
- 	module_dir_init(modules);
- }
-diff -ru dovecot-2.3.9.2.orig/src/config/all-settings.c dovecot-2.3.9.2/src/config/all-settings.c
---- dovecot-2.3.9.2.orig/src/config/all-settings.c	2019-12-13 14:12:32.000000000 +0100
-+++ dovecot-2.3.9.2/src/config/all-settings.c	2019-12-15 19:49:42.764650074 +0100
-@@ -1080,7 +1080,7 @@
- 	.last_valid_gid = 0,
- 
- 	.mail_plugins = "",
--	.mail_plugin_dir = MODULEDIR,
-+	.mail_plugin_dir = "/etc/dovecot/modules",
- 
- 	.mail_log_prefix = "%s(%u)<%{pid}><%{session}>: ",
- 
-@@ -3849,7 +3849,7 @@
- 	.login_log_format = "%$: %s",
- 	.login_access_sockets = "",
- 	.login_proxy_notify_path = "proxy-notify",
--	.login_plugin_dir = MODULEDIR"/login",
-+	.login_plugin_dir = "/etc/dovecot/modules""/login",
- 	.login_plugins = "",
- 	.login_proxy_max_disconnect_delay = 0,
- 	.director_username_hash = "%u",
-@@ -4058,7 +4058,7 @@
- 	.login_trusted_networks = "",
- 
- 	.mail_plugins = "",
--	.mail_plugin_dir = MODULEDIR,
-+	.mail_plugin_dir = "/etc/dovecot/modules",
- };
- static const struct setting_parser_info *lmtp_setting_dependencies[] = {
- 	&lda_setting_parser_info,
-@@ -4823,7 +4823,7 @@
- 	.base_dir = PKG_RUNDIR,
- 	.libexec_dir = PKG_LIBEXECDIR,
- 	.mail_plugins = "",
--	.mail_plugin_dir = MODULEDIR,
-+	.mail_plugin_dir = "/etc/dovecot/modules",
- 	.mail_temp_dir = "/tmp",
- 	.auth_debug = FALSE,
- 	.auth_socket_path = "auth-userdb",
-diff -ru dovecot-2.3.9.2.orig/src/config/config-parser.c dovecot-2.3.9.2/src/config/config-parser.c
---- dovecot-2.3.9.2.orig/src/config/config-parser.c	2019-12-13 14:12:00.000000000 +0100
-+++ dovecot-2.3.9.2/src/config/config-parser.c	2019-12-15 19:46:52.102597505 +0100
-@@ -1077,7 +1077,7 @@
- 
- 	i_zero(&mod_set);
- 	mod_set.abi_version = DOVECOT_ABI_VERSION;
--	modules = module_dir_load(CONFIG_MODULE_DIR, NULL, &mod_set);
-+	modules = module_dir_load("/etc/dovecot/modules/settings", NULL, &mod_set);
- 	module_dir_init(modules);
- 
- 	i_array_init(&new_roots, 64);
-diff -ru dovecot-2.3.9.2.orig/src/dict/main.c dovecot-2.3.9.2/src/dict/main.c
---- dovecot-2.3.9.2.orig/src/dict/main.c	2019-12-13 14:12:00.000000000 +0100
-+++ dovecot-2.3.9.2/src/dict/main.c	2019-12-15 19:46:52.102597505 +0100
-@@ -104,7 +104,7 @@
- 	mod_set.abi_version = DOVECOT_ABI_VERSION;
- 	mod_set.require_init_funcs = TRUE;
- 
--	modules = module_dir_load(DICT_MODULE_DIR, NULL, &mod_set);
-+	modules = module_dir_load("/etc/dovecot/modules/dict", NULL, &mod_set);
- 	module_dir_init(modules);
- 
- 	/* Register only after loading modules. They may contain SQL drivers,
-diff -ru dovecot-2.3.9.2.orig/src/doveadm/doveadm-settings.c dovecot-2.3.9.2/src/doveadm/doveadm-settings.c
---- dovecot-2.3.9.2.orig/src/doveadm/doveadm-settings.c	2019-12-13 14:12:00.000000000 +0100
-+++ dovecot-2.3.9.2/src/doveadm/doveadm-settings.c	2019-12-15 19:47:29.525812499 +0100
-@@ -89,7 +89,7 @@
- 	.base_dir = PKG_RUNDIR,
- 	.libexec_dir = PKG_LIBEXECDIR,
- 	.mail_plugins = "",
--	.mail_plugin_dir = MODULEDIR,
-+	.mail_plugin_dir = "/etc/dovecot/modules",
- 	.mail_temp_dir = "/tmp",
- 	.auth_debug = FALSE,
- 	.auth_socket_path = "auth-userdb",
-diff -ru dovecot-2.3.9.2.orig/src/doveadm/doveadm-util.c dovecot-2.3.9.2/src/doveadm/doveadm-util.c
---- dovecot-2.3.9.2.orig/src/doveadm/doveadm-util.c	2019-12-13 14:12:00.000000000 +0100
-+++ dovecot-2.3.9.2/src/doveadm/doveadm-util.c	2019-12-15 19:52:32.003844670 +0100
-@@ -33,7 +33,7 @@
- 	mod_set.debug = doveadm_debug;
- 	mod_set.ignore_dlopen_errors = TRUE;
- 
--	modules = module_dir_load_missing(modules, DOVEADM_MODULEDIR,
-+	modules = module_dir_load_missing(modules, "/etc/dovecot/modules/doveadm",
- 					  NULL, &mod_set);
- 	module_dir_init(modules);
- }
-@@ -58,7 +58,7 @@
- 			return FALSE;
- 	}
- 
--	dir = opendir(DOVEADM_MODULEDIR);
-+	dir = opendir("/etc/dovecot/modules/doveadm");
- 	if (dir == NULL)
- 		return FALSE;
- 
-diff -ru dovecot-2.3.9.2.orig/src/lib-fs/fs-api.c dovecot-2.3.9.2/src/lib-fs/fs-api.c
---- dovecot-2.3.9.2.orig/src/lib-fs/fs-api.c	2019-12-13 14:12:00.000000000 +0100
-+++ dovecot-2.3.9.2/src/lib-fs/fs-api.c	2019-12-15 19:46:52.102597505 +0100
-@@ -114,7 +114,7 @@
- 	mod_set.abi_version = DOVECOT_ABI_VERSION;
- 	mod_set.ignore_missing = TRUE;
- 
--	fs_modules = module_dir_load_missing(fs_modules, MODULE_DIR,
-+	fs_modules = module_dir_load_missing(fs_modules, "/etc/dovecot/modules",
- 					     module_name, &mod_set);
- 	module_dir_init(fs_modules);
- 
-diff -ru dovecot-2.3.9.2.orig/src/lib-ssl-iostream/iostream-ssl.c dovecot-2.3.9.2/src/lib-ssl-iostream/iostream-ssl.c
---- dovecot-2.3.9.2.orig/src/lib-ssl-iostream/iostream-ssl.c	2019-12-13 14:12:00.000000000 +0100
-+++ dovecot-2.3.9.2/src/lib-ssl-iostream/iostream-ssl.c	2019-12-15 19:46:52.102597505 +0100
-@@ -54,7 +54,7 @@
- 	mod_set.abi_version = DOVECOT_ABI_VERSION;
- 	mod_set.setting_name = "<built-in lib-ssl-iostream lookup>";
- 	mod_set.require_init_funcs = TRUE;
--	ssl_module = module_dir_load(MODULE_DIR, plugin_name, &mod_set);
-+	ssl_module = module_dir_load("/etc/dovecot/modules", plugin_name, &mod_set);
- 	if (module_dir_try_load_missing(&ssl_module, MODULE_DIR, plugin_name,
- 					&mod_set, error_r) < 0)
- 		return -1;
-diff -ru dovecot-2.3.9.2.orig/src/lib-storage/mail-storage-settings.c dovecot-2.3.9.2/src/lib-storage/mail-storage-settings.c
---- dovecot-2.3.9.2.orig/src/lib-storage/mail-storage-settings.c	2019-12-13 14:12:00.000000000 +0100
-+++ dovecot-2.3.9.2/src/lib-storage/mail-storage-settings.c	2019-12-15 19:46:52.102597505 +0100
-@@ -337,7 +337,7 @@
- 	.last_valid_gid = 0,
- 
- 	.mail_plugins = "",
--	.mail_plugin_dir = MODULEDIR,
-+	.mail_plugin_dir = "/etc/dovecot/modules",
- 
- 	.mail_log_prefix = "%s(%u)<%{pid}><%{session}>: ",
- 
-diff -ru dovecot-2.3.9.2.orig/src/lmtp/lmtp-settings.c dovecot-2.3.9.2/src/lmtp/lmtp-settings.c
---- dovecot-2.3.9.2.orig/src/lmtp/lmtp-settings.c	2019-12-13 14:12:00.000000000 +0100
-+++ dovecot-2.3.9.2/src/lmtp/lmtp-settings.c	2019-12-15 19:46:52.102597505 +0100
-@@ -95,7 +95,7 @@
- 	.login_trusted_networks = "",
- 
- 	.mail_plugins = "",
--	.mail_plugin_dir = MODULEDIR,
-+	.mail_plugin_dir = "/etc/dovecot/modules",
- };
- 
- static const struct setting_parser_info *lmtp_setting_dependencies[] = {
diff --git a/pkgs/servers/mail/dovecot/default.nix b/pkgs/servers/mail/dovecot/default.nix
index 7cc1226453b5..67ee45ecc020 100644
--- a/pkgs/servers/mail/dovecot/default.nix
+++ b/pkgs/servers/mail/dovecot/default.nix
@@ -103,10 +103,8 @@ stdenv.mkDerivation rec {
 
   patches =
     [
-      # Make dovecot look for plugins in /etc/dovecot/modules
-      # so we can symlink plugins from several packages there.
-      # The symlinking needs to be done in NixOS.
-      ./2.3.x-module_dir.patch
+      # Fix loading extended modules.
+      ./load-extended-modules.patch
       # fix openssl 3.0 compatibility
       (fetchpatch {
         url = "https://salsa.debian.org/debian/dovecot/-/raw/debian/1%252.3.19.1+dfsg1-2/debian/patches/Support-openssl-3.0.patch";
@@ -125,6 +123,7 @@ stdenv.mkDerivation rec {
       "--localstatedir=/var"
       # We need this so utilities default to reading /etc/dovecot/dovecot.conf file.
       "--sysconfdir=/etc"
+      "--with-moduledir=${placeholder "out"}/lib/dovecot/modules"
       "--with-ldap"
       "--with-ssl=openssl"
       "--with-zlib"
diff --git a/pkgs/servers/mail/dovecot/load-extended-modules.patch b/pkgs/servers/mail/dovecot/load-extended-modules.patch
new file mode 100644
index 000000000000..b568a2661e53
--- /dev/null
+++ b/pkgs/servers/mail/dovecot/load-extended-modules.patch
@@ -0,0 +1,12 @@
+diff --git a/src/config/config-parser.h b/src/config/config-parser.h
+index e0a0a5b..a7fd725 100644
+--- a/src/config/config-parser.h
++++ b/src/config/config-parser.h
+@@ -1,7 +1,7 @@
+ #ifndef CONFIG_PARSER_H
+ #define CONFIG_PARSER_H
+ 
+-#define CONFIG_MODULE_DIR MODULEDIR"/settings"
++#define CONFIG_MODULE_DIR "/run/current-system/sw/lib/dovecot/modules/settings"
+ 
+ #define IS_WHITE(c) ((c) == ' ' || (c) == '\t')
