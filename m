From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] matomo: format
Date: Mon, 09 Dec 2024 22:09:05 +0000
Message-ID: <363745.patch.4cbc532d2d98@nixpkgs.nixlore.dev>
In-Reply-To: <363745@nixpkgs.nixlore.dev>
References: <363745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363745/commits/4cbc532d2d9844a493573be3b2332a0104c48ed8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0b83ab49d58c8df90260f9a6b465f93b8f61ea4f)
---
 pkgs/servers/web-apps/matomo/default.nix | 198 +++++++++++++----------
 1 file changed, 111 insertions(+), 87 deletions(-)

diff --git a/pkgs/servers/web-apps/matomo/default.nix b/pkgs/servers/web-apps/matomo/default.nix
index 1aa62d93aba4..90a7b2bae252 100644
--- a/pkgs/servers/web-apps/matomo/default.nix
+++ b/pkgs/servers/web-apps/matomo/default.nix
@@ -1,4 +1,11 @@
-{ lib, stdenv, fetchurl, makeWrapper, php, nixosTests }:
+{
+  lib,
+  stdenv,
+  fetchurl,
+  makeWrapper,
+  php,
+  nixosTests,
+}:
 
 let
   versions = {
@@ -18,103 +25,120 @@ let
       hash = "sha256-OXxJCEXcrl6UXYh+jbNqLQGYphrSjxaOAZg3AZVPAqs=";
     };
   };
-  common = pname: { version, hash, beta ? null }:
-      stdenv.mkDerivation (finalAttrs: {
-        name = "${pname}-${finalAttrs.version}";
-        version = version + lib.optionalString (beta != null) "-${toString beta}";
+  common =
+    pname:
+    {
+      version,
+      hash,
+      beta ? null,
+    }:
+    stdenv.mkDerivation (finalAttrs: {
+      name = "${pname}-${finalAttrs.version}";
+      version = version + lib.optionalString (beta != null) "-${toString beta}";
 
-        src = fetchurl {
-          url = "https://builds.matomo.org/matomo-${finalAttrs.version}.tar.gz";
-          inherit hash;
-        };
+      src = fetchurl {
+        url = "https://builds.matomo.org/matomo-${finalAttrs.version}.tar.gz";
+        inherit hash;
+      };
 
-        nativeBuildInputs = [ makeWrapper ];
+      nativeBuildInputs = [ makeWrapper ];
 
-        patches = [
-          # This changes the default value of the database server field
-          # from 127.0.0.1 to localhost.
-          # unix socket authentication only works with localhost,
-          # but password-based SQL authentication works with both.
-          # TODO: is upstream interested in this?
-          # -> discussion at https://github.com/matomo-org/matomo/issues/12646
-          ./make-localhost-default-database-host.patch
-          # This changes the default config for path.geoip2 so that it doesn't point
-          # to the nix store.
-          (if lib.versionOlder finalAttrs.version "5.0"
-           then ./change-path-geoip2-4.x.patch
-           else ./change-path-geoip2-5.x.patch)
-        ];
+      patches = [
+        # This changes the default value of the database server field
+        # from 127.0.0.1 to localhost.
+        # unix socket authentication only works with localhost,
+        # but password-based SQL authentication works with both.
+        # TODO: is upstream interested in this?
+        # -> discussion at https://github.com/matomo-org/matomo/issues/12646
+        ./make-localhost-default-database-host.patch
+        # This changes the default config for path.geoip2 so that it doesn't point
+        # to the nix store.
+        (
+          if lib.versionOlder finalAttrs.version "5.0" then
+            ./change-path-geoip2-4.x.patch
+          else
+            ./change-path-geoip2-5.x.patch
+        )
+      ];
 
-        # this bootstrap.php adds support for getting PIWIK_USER_PATH
-        # from an environment variable. Point it to a mutable location
-        # to be able to use matomo read-only from the nix store
-        postPatch = ''
-          cp ${./bootstrap.php} bootstrap.php
-        '';
+      # this bootstrap.php adds support for getting PIWIK_USER_PATH
+      # from an environment variable. Point it to a mutable location
+      # to be able to use matomo read-only from the nix store
+      postPatch = ''
+        cp ${./bootstrap.php} bootstrap.php
+      '';
 
-        # TODO: future versions might rename the PIWIK_… variables to MATOMO_…
-        # TODO: Move more unnecessary files from share/, especially using PIWIK_INCLUDE_PATH.
-        #       See https://forum.matomo.org/t/bootstrap-php/5926/10 and
-        #       https://github.com/matomo-org/matomo/issues/11654#issuecomment-297730843
-        installPhase = ''
-          runHook preInstall
+      # TODO: future versions might rename the PIWIK_… variables to MATOMO_…
+      # TODO: Move more unnecessary files from share/, especially using PIWIK_INCLUDE_PATH.
+      #       See https://forum.matomo.org/t/bootstrap-php/5926/10 and
+      #       https://github.com/matomo-org/matomo/issues/11654#issuecomment-297730843
+      installPhase = ''
+        runHook preInstall
 
-          # copy everything to share/, used as webroot folder, and then remove what's known to be not needed
-          mkdir -p $out/share
-          cp -ra * $out/share/
-          # tmp/ is created by matomo in PIWIK_USER_PATH
-          rmdir $out/share/tmp
-          # config/ needs to be accessed by PIWIK_USER_PATH anyway
-          ln -s $out/share/config $out/
+        # copy everything to share/, used as webroot folder, and then remove what's known to be not needed
+        mkdir -p $out/share
+        cp -ra * $out/share/
+        # tmp/ is created by matomo in PIWIK_USER_PATH
+        rmdir $out/share/tmp
+        # config/ needs to be accessed by PIWIK_USER_PATH anyway
+        ln -s $out/share/config $out/
 
-          makeWrapper ${php}/bin/php $out/bin/matomo-console \
-            --add-flags "$out/share/console"
+        makeWrapper ${php}/bin/php $out/bin/matomo-console \
+          --add-flags "$out/share/console"
 
-          runHook postInstall
-        '';
+        runHook postInstall
+      '';
 
-        filesToFix = [
-          "misc/composer/build-xhprof.sh"
-          "misc/composer/clean-xhprof.sh"
-          "misc/cron/archive.sh"
-          "plugins/GeoIp2/config/config.php"
-          "plugins/Installation/FormDatabaseSetup.php"
-          "vendor/pear/archive_tar/sync-php4"
-          "vendor/szymach/c-pchart/coverage.sh"
-          "vendor/matomo/matomo-php-tracker/run_tests.sh"
-          "vendor/twig/twig/drupal_test.sh"
-        ];
+      filesToFix = [
+        "misc/composer/build-xhprof.sh"
+        "misc/composer/clean-xhprof.sh"
+        "misc/cron/archive.sh"
+        "plugins/GeoIp2/config/config.php"
+        "plugins/Installation/FormDatabaseSetup.php"
+        "vendor/pear/archive_tar/sync-php4"
+        "vendor/szymach/c-pchart/coverage.sh"
+        "vendor/matomo/matomo-php-tracker/run_tests.sh"
+        "vendor/twig/twig/drupal_test.sh"
+      ];
 
-        # This fixes the consistency check in the admin interface
-        #
-        # The filesToFix list may contain files that are exclusive to only one of the versions we build
-        # make sure to test for existence to avoid erroring on an incompatible version and failing
-        postFixup = ''
-          pushd $out/share > /dev/null
-          for f in $filesToFix; do
-            if [ -f "$f" ]; then
-              length="$(wc -c "$f" | cut -d' ' -f1)"
-              hash="$(md5sum "$f" | cut -d' ' -f1)"
-              sed -i "s:\\(\"$f\"[^(]*(\\).*:\\1\"$length\", \"$hash\"),:g" config/manifest.inc.php
-            else
-              echo "INFO(files-to-fix): $f does not exist in this version"
-            fi
-          done
-          popd > /dev/null
-        '';
+      # This fixes the consistency check in the admin interface
+      #
+      # The filesToFix list may contain files that are exclusive to only one of the versions we build
+      # make sure to test for existence to avoid erroring on an incompatible version and failing
+      postFixup = ''
+        pushd $out/share > /dev/null
+        for f in $filesToFix; do
+          if [ -f "$f" ]; then
+            length="$(wc -c "$f" | cut -d' ' -f1)"
+            hash="$(md5sum "$f" | cut -d' ' -f1)"
+            sed -i "s:\\(\"$f\"[^(]*(\\).*:\\1\"$length\", \"$hash\"),:g" config/manifest.inc.php
+          else
+            echo "INFO(files-to-fix): $f does not exist in this version"
+          fi
+        done
+        popd > /dev/null
+      '';
 
-        passthru = {
-          tests = nixosTests.matomo."${pname}";
-        };
+      passthru = {
+        tests = nixosTests.matomo."${pname}";
+      };
 
-        meta = with lib; {
-          description = "Real-time web analytics application";
-          mainProgram = "matomo-console";
-          license = licenses.gpl3Plus;
-          homepage = "https://matomo.org/";
-          platforms = platforms.all;
-          maintainers = with maintainers; [ florianjacob sebbel twey boozedog ] ++ teams.flyingcircus.members;
-        };
-      });
+      meta = with lib; {
+        description = "Real-time web analytics application";
+        mainProgram = "matomo-console";
+        license = licenses.gpl3Plus;
+        homepage = "https://matomo.org/";
+        platforms = platforms.all;
+        maintainers =
+          with maintainers;
+          [
+            florianjacob
+            sebbel
+            twey
+            boozedog
+          ]
+          ++ teams.flyingcircus.members;
+      };
+    });
 in
 lib.mapAttrs common versions
