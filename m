From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nagios: migrate to pkgs/by-name, reformat with nixfmt-rfc-style
Date: Tue, 17 Sep 2024 18:36:56 +0000
Message-ID: <342602.patch.fba99d54ca43@nixpkgs.nixlore.dev>
In-Reply-To: <342602@nixpkgs.nixlore.dev>
References: <342602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342602/commits/fba99d54ca43b0e7164d63788faa5a9df0b60503
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/nagios/nagios.patch         | 23 +++++
 pkgs/by-name/na/nagios/package.nix          | 94 +++++++++++++++++++++
 pkgs/servers/monitoring/nagios/default.nix  | 82 ------------------
 pkgs/servers/monitoring/nagios/nagios.patch | 23 -----
 pkgs/top-level/all-packages.nix             |  2 -
 5 files changed, 117 insertions(+), 107 deletions(-)
 create mode 100644 pkgs/by-name/na/nagios/nagios.patch
 create mode 100644 pkgs/by-name/na/nagios/package.nix
 delete mode 100644 pkgs/servers/monitoring/nagios/default.nix
 delete mode 100644 pkgs/servers/monitoring/nagios/nagios.patch

diff --git a/pkgs/by-name/na/nagios/nagios.patch b/pkgs/by-name/na/nagios/nagios.patch
new file mode 100644
index 000000000000..cec4c4942b53
--- /dev/null
+++ b/pkgs/by-name/na/nagios/nagios.patch
@@ -0,0 +1,23 @@
+diff -ruN nagios-4.0.7.orig/configure nagios-4.0.7/configure
+--- nagios-4.0.7.orig/configure	2014-06-03 10:41:42.000000000 -0400
++++ nagios-4.0.7/configure	2014-06-12 00:30:17.516468583 -0400
+@@ -6014,7 +6014,8 @@
+ #define DEFAULT_NAGIOS_GROUP "$nagios_grp"
+ _ACEOF
+ 
+-INSTALL_OPTS="-o $nagios_user -g $nagios_grp"
++#INSTALL_OPTS="-o $nagios_user -g $nagios_grp"
++INSTALL_OPTS=""
+ 
+ 
+ 
+@@ -6035,7 +6036,8 @@
+ 
+ 
+ 
+-COMMAND_OPTS="-o $command_user -g $command_grp"
++#COMMAND_OPTS="-o $command_user -g $command_grp"
++COMMAND_OPTS=""
+ 
+ 
+ MAIL_PROG=no
diff --git a/pkgs/by-name/na/nagios/package.nix b/pkgs/by-name/na/nagios/package.nix
new file mode 100644
index 000000000000..5be665a8e222
--- /dev/null
+++ b/pkgs/by-name/na/nagios/package.nix
@@ -0,0 +1,94 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  gd,
+  libpng,
+  nix-update-script,
+  nixosTests,
+  openssl,
+  perl,
+  php,
+  testers,
+  unzip,
+  zlib,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "nagios";
+  version = "4.5.4";
+
+  src = fetchFromGitHub {
+    owner = "NagiosEnterprises";
+    repo = "nagioscore";
+    rev = "refs/tags/nagios-${finalAttrs.version}";
+    hash = "sha256-QZKSVjaOUDmsQwOlJSTQgy8BuTZ5tcDaJB0a6KttrdU=";
+  };
+
+  patches = [ ./nagios.patch ];
+
+  nativeBuildInputs = [ unzip ];
+
+  buildInputs = [
+    gd
+    libpng
+    openssl
+    perl
+    php
+    zlib
+  ];
+
+  configureFlags = [
+    "--localstatedir=/var/lib/nagios"
+    "--with-ssl=${openssl.dev}"
+    "--with-ssl-inc=${openssl.dev}/include"
+    "--with-ssl-lib=${lib.getLib openssl}/lib"
+  ];
+
+  buildFlags = [ "all" ];
+
+  # Do not create /var directories
+  preInstall = ''
+    substituteInPlace Makefile --replace-fail '$(MAKE) install-basic' ""
+  '';
+
+  installTargets = [ "install install-config" ];
+
+  postInstall = ''
+    # don't make default files use hardcoded paths to commands
+    sed -i 's@command_line *[^ ]*/\([^/]*\) @command_line \1 @'  $out/etc/objects/commands.cfg
+    sed -i 's@/usr/bin/@@g' $out/etc/objects/commands.cfg
+    sed -i 's@/bin/@@g' $out/etc/objects/commands.cfg
+  '';
+
+  passthru = {
+    tests = {
+      inherit (nixosTests) nagios;
+      version = testers.testVersion {
+        package = finalAttrs.finalPackage;
+        command = "nagios --version";
+      };
+    };
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version-regex"
+        "nagios-(.*)"
+      ];
+    };
+  };
+
+  meta = {
+    description = "Host, service and network monitoring program";
+    homepage = "https://www.nagios.org/";
+    changelog = "https://github.com/NagiosEnterprises/nagioscore/blob/nagios-${finalAttrs.version}/Changelog";
+    license = lib.licenses.gpl2Only;
+    platforms = lib.platforms.unix;
+    mainProgram = "nagios";
+    maintainers = with lib.maintainers; [
+      immae
+      thoughtpolice
+      relrod
+      anthonyroussel
+    ];
+  };
+})
diff --git a/pkgs/servers/monitoring/nagios/default.nix b/pkgs/servers/monitoring/nagios/default.nix
deleted file mode 100644
index d10c614828c7..000000000000
--- a/pkgs/servers/monitoring/nagios/default.nix
+++ /dev/null
@@ -1,82 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, perl
-, php
-, gd
-, libpng
-, openssl
-, zlib
-, unzip
-, nixosTests
-, nix-update-script
-, testers
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "nagios";
-  version = "4.5.4";
-
-  src = fetchFromGitHub {
-    owner = "NagiosEnterprises";
-    repo = "nagioscore";
-    rev = "refs/tags/nagios-${finalAttrs.version}";
-    hash = "sha256-QZKSVjaOUDmsQwOlJSTQgy8BuTZ5tcDaJB0a6KttrdU=";
-  };
-
-  patches = [ ./nagios.patch ];
-  nativeBuildInputs = [ unzip ];
-
-  buildInputs = [
-    php
-    perl
-    gd
-    libpng
-    openssl
-    zlib
-  ];
-
-  configureFlags = [
-    "--localstatedir=/var/lib/nagios"
-    "--with-ssl=${openssl.dev}"
-    "--with-ssl-inc=${openssl.dev}/include"
-    "--with-ssl-lib=${lib.getLib openssl}/lib"
-  ];
-
-  buildFlags = [ "all" ];
-
-  # Do not create /var directories
-  preInstall = ''
-    substituteInPlace Makefile --replace-fail '$(MAKE) install-basic' ""
-  '';
-  installTargets = "install install-config";
-  postInstall = ''
-    # don't make default files use hardcoded paths to commands
-    sed -i 's@command_line *[^ ]*/\([^/]*\) @command_line \1 @'  $out/etc/objects/commands.cfg
-    sed -i 's@/usr/bin/@@g' $out/etc/objects/commands.cfg
-    sed -i 's@/bin/@@g' $out/etc/objects/commands.cfg
-  '';
-
-  passthru = {
-    tests = {
-      inherit (nixosTests) nagios;
-      version = testers.testVersion {
-        package = finalAttrs.finalPackage;
-        command = "nagios --version";
-      };
-    };
-    updateScript = nix-update-script {
-      extraArgs = [ "--version-regex" "nagios-(.*)" ];
-    };
-  };
-
-  meta = {
-    description = "Host, service and network monitoring program";
-    homepage = "https://www.nagios.org/";
-    changelog = "https://github.com/NagiosEnterprises/nagioscore/blob/nagios-${finalAttrs.version}/Changelog";
-    license = lib.licenses.gpl2Only;
-    platforms = lib.platforms.unix;
-    mainProgram = "nagios";
-    maintainers = with lib.maintainers; [ immae thoughtpolice relrod anthonyroussel ];
-  };
-})
diff --git a/pkgs/servers/monitoring/nagios/nagios.patch b/pkgs/servers/monitoring/nagios/nagios.patch
deleted file mode 100644
index cec4c4942b53..000000000000
--- a/pkgs/servers/monitoring/nagios/nagios.patch
+++ /dev/null
@@ -1,23 +0,0 @@
-diff -ruN nagios-4.0.7.orig/configure nagios-4.0.7/configure
---- nagios-4.0.7.orig/configure	2014-06-03 10:41:42.000000000 -0400
-+++ nagios-4.0.7/configure	2014-06-12 00:30:17.516468583 -0400
-@@ -6014,7 +6014,8 @@
- #define DEFAULT_NAGIOS_GROUP "$nagios_grp"
- _ACEOF
- 
--INSTALL_OPTS="-o $nagios_user -g $nagios_grp"
-+#INSTALL_OPTS="-o $nagios_user -g $nagios_grp"
-+INSTALL_OPTS=""
- 
- 
- 
-@@ -6035,7 +6036,8 @@
- 
- 
- 
--COMMAND_OPTS="-o $command_user -g $command_grp"
-+#COMMAND_OPTS="-o $command_user -g $command_grp"
-+COMMAND_OPTS=""
- 
- 
- MAIL_PROG=no
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 406f7b239157..f7e2d60c86b3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24719,8 +24719,6 @@ with pkgs;
 
   munin = callPackage ../servers/monitoring/munin { };
 
-  nagios = callPackage ../servers/monitoring/nagios { };
-
   nagiosPlugins = recurseIntoAttrs (callPackages ../servers/monitoring/nagios-plugins { });
 
   monitoring-plugins = callPackage ../servers/monitoring/plugins { };
