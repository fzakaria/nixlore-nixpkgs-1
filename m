From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] matomo: move to pkgs/by-name
Date: Wed, 15 Jan 2025 11:17:16 +0000
Message-ID: <374022.patch.252c0538e5df@nixpkgs.nixlore.dev>
In-Reply-To: <374022@nixpkgs.nixlore.dev>
References: <374022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374022/commits/252c0538e5dfcb84e687719293e7c1b9a17b5d9d
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/matomo/bootstrap.php          |   6 +
 .../ma/matomo/change-path-geoip2-5.x.patch    |  10 ++
 ...make-localhost-default-database-host.patch |  13 ++
 pkgs/by-name/ma/matomo/package.nix            | 114 ++++++++++++++++++
 pkgs/servers/web-apps/matomo/bootstrap.php    |   6 -
 .../matomo/change-path-geoip2-5.x.patch       |  10 --
 pkgs/servers/web-apps/matomo/default.nix      | 114 ------------------
 ...make-localhost-default-database-host.patch |  13 --
 pkgs/top-level/all-packages.nix               |   1 -
 9 files changed, 143 insertions(+), 144 deletions(-)
 create mode 100644 pkgs/by-name/ma/matomo/bootstrap.php
 create mode 100644 pkgs/by-name/ma/matomo/change-path-geoip2-5.x.patch
 create mode 100644 pkgs/by-name/ma/matomo/make-localhost-default-database-host.patch
 create mode 100644 pkgs/by-name/ma/matomo/package.nix
 delete mode 100644 pkgs/servers/web-apps/matomo/bootstrap.php
 delete mode 100644 pkgs/servers/web-apps/matomo/change-path-geoip2-5.x.patch
 delete mode 100644 pkgs/servers/web-apps/matomo/default.nix
 delete mode 100644 pkgs/servers/web-apps/matomo/make-localhost-default-database-host.patch

diff --git a/pkgs/by-name/ma/matomo/bootstrap.php b/pkgs/by-name/ma/matomo/bootstrap.php
new file mode 100644
index 000000000000..a8163f33e5c0
--- /dev/null
+++ b/pkgs/by-name/ma/matomo/bootstrap.php
@@ -0,0 +1,6 @@
+<?php
+// get PIWIK_USER_PATH from environment variable,
+// so this bootstrap.php can be read-only but still configure PIWIK_USER_PATH at runtime
+if ($path = getenv('PIWIK_USER_PATH')) {
+  define('PIWIK_USER_PATH', $path);
+}
diff --git a/pkgs/by-name/ma/matomo/change-path-geoip2-5.x.patch b/pkgs/by-name/ma/matomo/change-path-geoip2-5.x.patch
new file mode 100644
index 000000000000..601e0815cb6e
--- /dev/null
+++ b/pkgs/by-name/ma/matomo/change-path-geoip2-5.x.patch
@@ -0,0 +1,10 @@
+--- a/plugins/GeoIp2/config/config.php
++++ b/plugins/GeoIp2/config/config.php
+@@ -1,6 +1,6 @@
+ <?php
+ 
+ return [
+-    'path.geoip2' => Piwik\DI::string('{path.root}/misc/'),
++    'path.geoip2' => PIWIK_USER_PATH . '/misc/',
+     'geopip2.ispEnabled' => true
+ ];
diff --git a/pkgs/by-name/ma/matomo/make-localhost-default-database-host.patch b/pkgs/by-name/ma/matomo/make-localhost-default-database-host.patch
new file mode 100644
index 000000000000..5af8ef860b2f
--- /dev/null
+++ b/pkgs/by-name/ma/matomo/make-localhost-default-database-host.patch
@@ -0,0 +1,13 @@
+diff --git a/plugins/Installation/FormDatabaseSetup.php b/plugins/Installation/FormDatabaseSetup.php
+index 74de2535b4..bc172ad0eb 100644
+--- a/plugins/Installation/FormDatabaseSetup.php
++++ b/plugins/Installation/FormDatabaseSetup.php
+@@ -82,7 +82,7 @@ class FormDatabaseSetup extends QuickForm2
+ 
+ 
+         $defaults = array(
+-            'host'          => '127.0.0.1',
++            'host'          => 'localhost',
+             'type'          => $defaultDatabaseType,
+             'tables_prefix' => 'matomo_',
+         );
diff --git a/pkgs/by-name/ma/matomo/package.nix b/pkgs/by-name/ma/matomo/package.nix
new file mode 100644
index 000000000000..b63ed013ad5d
--- /dev/null
+++ b/pkgs/by-name/ma/matomo/package.nix
@@ -0,0 +1,114 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  makeWrapper,
+  php,
+  nixosTests,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "matomo";
+  version = "5.2.1";
+
+  src = fetchurl {
+    url = "https://builds.matomo.org/matomo-${finalAttrs.version}.tar.gz";
+    hash = "sha256-5glMwwIG0Uo8bu904u40FUa+yaUlrQe1nUCkv9/ATks=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  patches = [
+    # This changes the default value of the database server field
+    # from 127.0.0.1 to localhost.
+    # unix socket authentication only works with localhost,
+    # but password-based SQL authentication works with both.
+    # TODO: is upstream interested in this?
+    # -> discussion at https://github.com/matomo-org/matomo/issues/12646
+    ./make-localhost-default-database-host.patch
+    # This changes the default config for path.geoip2 so that it doesn't point
+    # to the nix store.
+    ./change-path-geoip2-5.x.patch
+  ];
+
+  # this bootstrap.php adds support for getting PIWIK_USER_PATH
+  # from an environment variable. Point it to a mutable location
+  # to be able to use matomo read-only from the nix store
+  postPatch = ''
+    cp ${./bootstrap.php} bootstrap.php
+  '';
+
+  # TODO: future versions might rename the PIWIK_… variables to MATOMO_…
+  # TODO: Move more unnecessary files from share/, especially using PIWIK_INCLUDE_PATH.
+  #       See https://forum.matomo.org/t/bootstrap-php/5926/10 and
+  #       https://github.com/matomo-org/matomo/issues/11654#issuecomment-297730843
+  installPhase = ''
+    runHook preInstall
+
+    # copy everything to share/, used as webroot folder, and then remove what's known to be not needed
+    mkdir -p $out/share
+    cp -ra * $out/share/
+    # tmp/ is created by matomo in PIWIK_USER_PATH
+    rmdir $out/share/tmp
+    # config/ needs to be accessed by PIWIK_USER_PATH anyway
+    ln -s $out/share/config $out/
+
+    makeWrapper ${php}/bin/php $out/bin/matomo-console \
+      --add-flags "$out/share/console"
+
+    runHook postInstall
+  '';
+
+  filesToFix = [
+    "misc/composer/build-xhprof.sh"
+    "misc/composer/clean-xhprof.sh"
+    "misc/cron/archive.sh"
+    "plugins/GeoIp2/config/config.php"
+    "plugins/Installation/FormDatabaseSetup.php"
+    "vendor/pear/archive_tar/sync-php4"
+    "vendor/szymach/c-pchart/coverage.sh"
+    "vendor/matomo/matomo-php-tracker/run_tests.sh"
+    "vendor/twig/twig/drupal_test.sh"
+  ];
+
+  # This fixes the consistency check in the admin interface
+  #
+  # The filesToFix list may contain files that are exclusive to only one of the versions we build
+  # make sure to test for existence to avoid erroring on an incompatible version and failing
+  postFixup = ''
+    pushd $out/share > /dev/null
+    for f in $filesToFix; do
+      if [ -f "$f" ]; then
+        length="$(wc -c "$f" | cut -d' ' -f1)"
+        hash="$(md5sum "$f" | cut -d' ' -f1)"
+        sed -i "s:\\(\"$f\"[^(]*(\\).*:\\1\"$length\", \"$hash\"),:g" config/manifest.inc.php
+      else
+        echo "INFO(files-to-fix): $f does not exist in this version"
+      fi
+    done
+    popd > /dev/null
+  '';
+
+  passthru = {
+    tests = lib.optionalAttrs stdenv.hostPlatform.isLinux {
+      inherit (nixosTests) matomo;
+    };
+  };
+
+  meta = with lib; {
+    description = "Real-time web analytics application";
+    mainProgram = "matomo-console";
+    license = licenses.gpl3Plus;
+    homepage = "https://matomo.org/";
+    platforms = platforms.all;
+    maintainers =
+      with maintainers;
+      [
+        florianjacob
+        sebbel
+        twey
+        boozedog
+      ]
+      ++ teams.flyingcircus.members;
+  };
+})
diff --git a/pkgs/servers/web-apps/matomo/bootstrap.php b/pkgs/servers/web-apps/matomo/bootstrap.php
deleted file mode 100644
index a8163f33e5c0..000000000000
--- a/pkgs/servers/web-apps/matomo/bootstrap.php
+++ /dev/null
@@ -1,6 +0,0 @@
-<?php
-// get PIWIK_USER_PATH from environment variable,
-// so this bootstrap.php can be read-only but still configure PIWIK_USER_PATH at runtime
-if ($path = getenv('PIWIK_USER_PATH')) {
-  define('PIWIK_USER_PATH', $path);
-}
diff --git a/pkgs/servers/web-apps/matomo/change-path-geoip2-5.x.patch b/pkgs/servers/web-apps/matomo/change-path-geoip2-5.x.patch
deleted file mode 100644
index 601e0815cb6e..000000000000
--- a/pkgs/servers/web-apps/matomo/change-path-geoip2-5.x.patch
+++ /dev/null
@@ -1,10 +0,0 @@
---- a/plugins/GeoIp2/config/config.php
-+++ b/plugins/GeoIp2/config/config.php
-@@ -1,6 +1,6 @@
- <?php
- 
- return [
--    'path.geoip2' => Piwik\DI::string('{path.root}/misc/'),
-+    'path.geoip2' => PIWIK_USER_PATH . '/misc/',
-     'geopip2.ispEnabled' => true
- ];
diff --git a/pkgs/servers/web-apps/matomo/default.nix b/pkgs/servers/web-apps/matomo/default.nix
deleted file mode 100644
index b63ed013ad5d..000000000000
--- a/pkgs/servers/web-apps/matomo/default.nix
+++ /dev/null
@@ -1,114 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  makeWrapper,
-  php,
-  nixosTests,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "matomo";
-  version = "5.2.1";
-
-  src = fetchurl {
-    url = "https://builds.matomo.org/matomo-${finalAttrs.version}.tar.gz";
-    hash = "sha256-5glMwwIG0Uo8bu904u40FUa+yaUlrQe1nUCkv9/ATks=";
-  };
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  patches = [
-    # This changes the default value of the database server field
-    # from 127.0.0.1 to localhost.
-    # unix socket authentication only works with localhost,
-    # but password-based SQL authentication works with both.
-    # TODO: is upstream interested in this?
-    # -> discussion at https://github.com/matomo-org/matomo/issues/12646
-    ./make-localhost-default-database-host.patch
-    # This changes the default config for path.geoip2 so that it doesn't point
-    # to the nix store.
-    ./change-path-geoip2-5.x.patch
-  ];
-
-  # this bootstrap.php adds support for getting PIWIK_USER_PATH
-  # from an environment variable. Point it to a mutable location
-  # to be able to use matomo read-only from the nix store
-  postPatch = ''
-    cp ${./bootstrap.php} bootstrap.php
-  '';
-
-  # TODO: future versions might rename the PIWIK_… variables to MATOMO_…
-  # TODO: Move more unnecessary files from share/, especially using PIWIK_INCLUDE_PATH.
-  #       See https://forum.matomo.org/t/bootstrap-php/5926/10 and
-  #       https://github.com/matomo-org/matomo/issues/11654#issuecomment-297730843
-  installPhase = ''
-    runHook preInstall
-
-    # copy everything to share/, used as webroot folder, and then remove what's known to be not needed
-    mkdir -p $out/share
-    cp -ra * $out/share/
-    # tmp/ is created by matomo in PIWIK_USER_PATH
-    rmdir $out/share/tmp
-    # config/ needs to be accessed by PIWIK_USER_PATH anyway
-    ln -s $out/share/config $out/
-
-    makeWrapper ${php}/bin/php $out/bin/matomo-console \
-      --add-flags "$out/share/console"
-
-    runHook postInstall
-  '';
-
-  filesToFix = [
-    "misc/composer/build-xhprof.sh"
-    "misc/composer/clean-xhprof.sh"
-    "misc/cron/archive.sh"
-    "plugins/GeoIp2/config/config.php"
-    "plugins/Installation/FormDatabaseSetup.php"
-    "vendor/pear/archive_tar/sync-php4"
-    "vendor/szymach/c-pchart/coverage.sh"
-    "vendor/matomo/matomo-php-tracker/run_tests.sh"
-    "vendor/twig/twig/drupal_test.sh"
-  ];
-
-  # This fixes the consistency check in the admin interface
-  #
-  # The filesToFix list may contain files that are exclusive to only one of the versions we build
-  # make sure to test for existence to avoid erroring on an incompatible version and failing
-  postFixup = ''
-    pushd $out/share > /dev/null
-    for f in $filesToFix; do
-      if [ -f "$f" ]; then
-        length="$(wc -c "$f" | cut -d' ' -f1)"
-        hash="$(md5sum "$f" | cut -d' ' -f1)"
-        sed -i "s:\\(\"$f\"[^(]*(\\).*:\\1\"$length\", \"$hash\"),:g" config/manifest.inc.php
-      else
-        echo "INFO(files-to-fix): $f does not exist in this version"
-      fi
-    done
-    popd > /dev/null
-  '';
-
-  passthru = {
-    tests = lib.optionalAttrs stdenv.hostPlatform.isLinux {
-      inherit (nixosTests) matomo;
-    };
-  };
-
-  meta = with lib; {
-    description = "Real-time web analytics application";
-    mainProgram = "matomo-console";
-    license = licenses.gpl3Plus;
-    homepage = "https://matomo.org/";
-    platforms = platforms.all;
-    maintainers =
-      with maintainers;
-      [
-        florianjacob
-        sebbel
-        twey
-        boozedog
-      ]
-      ++ teams.flyingcircus.members;
-  };
-})
diff --git a/pkgs/servers/web-apps/matomo/make-localhost-default-database-host.patch b/pkgs/servers/web-apps/matomo/make-localhost-default-database-host.patch
deleted file mode 100644
index 5af8ef860b2f..000000000000
--- a/pkgs/servers/web-apps/matomo/make-localhost-default-database-host.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/plugins/Installation/FormDatabaseSetup.php b/plugins/Installation/FormDatabaseSetup.php
-index 74de2535b4..bc172ad0eb 100644
---- a/plugins/Installation/FormDatabaseSetup.php
-+++ b/plugins/Installation/FormDatabaseSetup.php
-@@ -82,7 +82,7 @@ class FormDatabaseSetup extends QuickForm2
- 
- 
-         $defaults = array(
--            'host'          => '127.0.0.1',
-+            'host'          => 'localhost',
-             'type'          => $defaultDatabaseType,
-             'tables_prefix' => 'matomo_',
-         );
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b36768390ec6..5b8c12475582 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11882,7 +11882,6 @@ with pkgs;
   };
 
   tt-rss = callPackage ../servers/tt-rss { };
-  matomo = callPackage ../servers/web-apps/matomo { };
 
   unpackerr = callPackage ../servers/unpackerr {
     inherit (darwin.apple_sdk.frameworks) Cocoa WebKit;
