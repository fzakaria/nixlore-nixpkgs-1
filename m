From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] matomo: move to pkgs/by-name
Date: Mon, 03 Feb 2025 11:39:15 +0000
Message-ID: <379079.patch.2409ec469bc2@nixpkgs.nixlore.dev>
In-Reply-To: <379079@nixpkgs.nixlore.dev>
References: <379079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379079/commits/2409ec469bc2161e783bf35616a69695c69a824f
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/matomo/bootstrap.php          |   6 +
 .../ma/matomo/change-path-geoip2-4.x.patch    |  10 ++
 .../ma/matomo/change-path-geoip2-5.x.patch    |  10 ++
 ...make-localhost-default-database-host.patch |  13 ++
 pkgs/by-name/ma/matomo/package.nix            | 122 ++++++++++++++++++
 pkgs/servers/web-apps/matomo/bootstrap.php    |   6 -
 .../matomo/change-path-geoip2-4.x.patch       |  10 --
 .../matomo/change-path-geoip2-5.x.patch       |  10 --
 pkgs/servers/web-apps/matomo/default.nix      | 122 ------------------
 ...make-localhost-default-database-host.patch |  13 --
 pkgs/top-level/all-packages.nix               |  30 +++--
 11 files changed, 181 insertions(+), 171 deletions(-)
 create mode 100644 pkgs/by-name/ma/matomo/bootstrap.php
 create mode 100644 pkgs/by-name/ma/matomo/change-path-geoip2-4.x.patch
 create mode 100644 pkgs/by-name/ma/matomo/change-path-geoip2-5.x.patch
 create mode 100644 pkgs/by-name/ma/matomo/make-localhost-default-database-host.patch
 create mode 100644 pkgs/by-name/ma/matomo/package.nix
 delete mode 100644 pkgs/servers/web-apps/matomo/bootstrap.php
 delete mode 100644 pkgs/servers/web-apps/matomo/change-path-geoip2-4.x.patch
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
diff --git a/pkgs/by-name/ma/matomo/change-path-geoip2-4.x.patch b/pkgs/by-name/ma/matomo/change-path-geoip2-4.x.patch
new file mode 100644
index 000000000000..5e3b32f2ef8c
--- /dev/null
+++ b/pkgs/by-name/ma/matomo/change-path-geoip2-4.x.patch
@@ -0,0 +1,10 @@
+--- a/plugins/GeoIp2/config/config.php
++++ b/plugins/GeoIp2/config/config.php
+@@ -1,6 +1,6 @@
+ <?php
+ 
+ return [
+-    'path.geoip2' => DI\string('{path.root}/misc/'),
++    'path.geoip2' => PIWIK_USER_PATH . '/misc/',
+     'geopip2.ispEnabled' => true
+ ];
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
index 000000000000..d3753c2b954a
--- /dev/null
+++ b/pkgs/by-name/ma/matomo/package.nix
@@ -0,0 +1,122 @@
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
+  name = "matomo";
+  version = "5.2.2";
+
+  src = fetchurl {
+    url = "https://builds.matomo.org/matomo-${finalAttrs.version}.tar.gz";
+    hash = "sha256-ZEwz/KKZZwTFsKfwR0iKZM1ta4CUXJsWgBXika+pjb0=";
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
+    (
+      if lib.versionOlder finalAttrs.version "5.0" then
+        ./change-path-geoip2-4.x.patch
+      else
+        ./change-path-geoip2-5.x.patch
+    )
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
+    tests =
+      if (lib.versionOlder finalAttrs.version "5.0") then
+        nixosTests.matomo.matomo
+      else
+        nixosTests.matomo.matomo_5;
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
+    knownVulnerabilities = lib.optional (lib.versionOlder finalAttrs.version "5.0") "Support for Matomo 4 ended on 2024-12-19. It is recommended to upgrade to `matomo_5` instead.";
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
diff --git a/pkgs/servers/web-apps/matomo/change-path-geoip2-4.x.patch b/pkgs/servers/web-apps/matomo/change-path-geoip2-4.x.patch
deleted file mode 100644
index 5e3b32f2ef8c..000000000000
--- a/pkgs/servers/web-apps/matomo/change-path-geoip2-4.x.patch
+++ /dev/null
@@ -1,10 +0,0 @@
---- a/plugins/GeoIp2/config/config.php
-+++ b/plugins/GeoIp2/config/config.php
-@@ -1,6 +1,6 @@
- <?php
- 
- return [
--    'path.geoip2' => DI\string('{path.root}/misc/'),
-+    'path.geoip2' => PIWIK_USER_PATH . '/misc/',
-     'geopip2.ispEnabled' => true
- ];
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
index d3753c2b954a..000000000000
--- a/pkgs/servers/web-apps/matomo/default.nix
+++ /dev/null
@@ -1,122 +0,0 @@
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
-  name = "matomo";
-  version = "5.2.2";
-
-  src = fetchurl {
-    url = "https://builds.matomo.org/matomo-${finalAttrs.version}.tar.gz";
-    hash = "sha256-ZEwz/KKZZwTFsKfwR0iKZM1ta4CUXJsWgBXika+pjb0=";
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
-    (
-      if lib.versionOlder finalAttrs.version "5.0" then
-        ./change-path-geoip2-4.x.patch
-      else
-        ./change-path-geoip2-5.x.patch
-    )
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
-    tests =
-      if (lib.versionOlder finalAttrs.version "5.0") then
-        nixosTests.matomo.matomo
-      else
-        nixosTests.matomo.matomo_5;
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
-    knownVulnerabilities = lib.optional (lib.versionOlder finalAttrs.version "5.0") "Support for Matomo 4 ended on 2024-12-19. It is recommended to upgrade to `matomo_5` instead.";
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
index 085c09cc1ee5..5a7bc46e3b71 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12269,16 +12269,26 @@ with pkgs;
 
   tt-rss = callPackage ../servers/tt-rss { };
 
-  matomo_5 = callPackage ../servers/web-apps/matomo {};
-  # Matomo 4 reached EOL and will be replaced by matomo_5 in NixOS 25.05
-  matomo = matomo_5.overrideAttrs rec {
-    version = "4.16.1";
-    # fetchurl does not support `.override`
-    src = fetchurl {
-      url = "https://builds.matomo.org/matomo-${version}.tar.gz";
-      hash = "sha256-cGnsxfpvt7FyhxFcA2/gWWe7CyanVGZVKtCDES3XLdI=";
-    };
-  };
+  inherit
+    ({
+      # To allow automatic backports of Matomo 5 PRs, the path must match what we
+      # have on `master`.
+      # We still want to provide the contents of this package as `matomo_5` in 24.11
+      # to not introduce a breaking change while preserving `matomo` as the EOL
+      # Matomo 4.x.
+      matomo_5 = callPackage ../by-name/ma/matomo/package.nix { };
+      # Matomo 4 reached EOL and will be replaced by matomo_5 in NixOS 25.05
+      matomo = matomo_5.overrideAttrs rec {
+        version = "4.16.1";
+        # fetchurl does not support `.override`
+        src = fetchurl {
+          url = "https://builds.matomo.org/matomo-${version}.tar.gz";
+          hash = "sha256-cGnsxfpvt7FyhxFcA2/gWWe7CyanVGZVKtCDES3XLdI=";
+        };
+      };
+    })
+    matomo_5
+    matomo;
 
   inherit (callPackages ../servers/unifi { })
     unifi8;
