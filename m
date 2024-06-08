From: =?utf-8?q?Rolf_Schr=C3=B6der?= <rolf.schr@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] geoserver: add service
Date: Sat, 08 Jun 2024 05:31:59 +0000
Message-ID: <318188.patch.5924550167bf@nixpkgs.nixlore.dev>
In-Reply-To: <318188@nixpkgs.nixlore.dev>
References: <318188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318188/commits/5924550167bf572596c62108f9d562a0c7b5911c
X-GitHub-Login: rolfschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2411.section.md   |  2 +
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/services/web-apps/geoserver.nix | 76 +++++++++++++++++
 nixos/tests/geoserver.nix                     | 83 ++++++++++++-------
 pkgs/by-name/ge/geoserver/extensions.nix      | 55 +++++++-----
 .../ge/geoserver/forward-jetty-opts.patch     |  8 ++
 pkgs/by-name/ge/geoserver/package.nix         | 56 ++++++++-----
 7 files changed, 209 insertions(+), 72 deletions(-)
 create mode 100644 nixos/modules/services/web-apps/geoserver.nix
 create mode 100644 pkgs/by-name/ge/geoserver/forward-jetty-opts.patch

diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
index b2930f3b6f29..434e014ff936 100644
--- a/nixos/doc/manual/release-notes/rl-2411.section.md
+++ b/nixos/doc/manual/release-notes/rl-2411.section.md
@@ -181,6 +181,8 @@
 
 - [Fedimint](https://github.com/fedimint/fedimint), a module based system for building federated applications (Federated E-Cash Mint). Available as [services.fedimintd](#opt-services.fedimintd).
 
+- [Geoserver](https://geoserver.org/), a server for sharing geospatial data. Available as [services.geoserver](#opt-services.geoserver.enable).
+
 ## Backward Incompatibilities {#sec-release-24.11-incompatibilities}
 
 - The `sound` options have been removed or renamed, as they had a lot of unintended side effects. See [below](#sec-release-24.11-migration-sound) for details.
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 6f5357382dc5..44e9bb4bf6c1 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1419,6 +1419,7 @@
   ./services/web-apps/freshrss.nix
   ./services/web-apps/galene.nix
   ./services/web-apps/gancio.nix
+  ./services/web-apps/geoserver.nix
   ./services/web-apps/gerrit.nix
   ./services/web-apps/glance.nix
   ./services/web-apps/gotify-server.nix
diff --git a/nixos/modules/services/web-apps/geoserver.nix b/nixos/modules/services/web-apps/geoserver.nix
new file mode 100644
index 000000000000..ff1f989adcd7
--- /dev/null
+++ b/nixos/modules/services/web-apps/geoserver.nix
@@ -0,0 +1,76 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+with lib;
+
+let
+
+  cfg = config.services.geoserver;
+
+in
+{
+  options = {
+    services.geoserver = {
+      enable = mkEnableOption "Geoserver service";
+
+      package = lib.mkPackageOption pkgs "geoserver" { };
+
+      dataDir = mkOption {
+        type = types.path;
+        default = "/var/lib/geoserver";
+        description = ''
+          The data directory of the server.
+
+          When a non-default location is used, the systemd unit will get a bind
+          mount to it. Furthermore, the directory must exist, be writeable for
+          the dynamic user and outside of protected directories (e.g. /home).
+        '';
+      };
+
+      jvmOpts = mkOption {
+        type = types.lines;
+        default = "";
+        description = "Any options passed to the JVM.";
+      };
+
+      jettyOpts = mkOption {
+        type = types.lines;
+        default = "";
+        example = "jetty.http.port=1234";
+        description = "Any options passed to the Jetty web server.";
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+
+    systemd.services.geoserver = {
+      description = "Geoserver";
+
+      wantedBy = [ "multi-user.target" ];
+
+      environment = {
+        GEOSERVER_HOME = "${cfg.package}/share/geoserver";
+        GEOSERVER_DATA_DIR = "/var/lib/geoserver";
+        JAVA_OPTS = "${cfg.jvmOpts}";
+        JETTY_OPTS = "${cfg.jettyOpts}";
+      };
+
+      serviceConfig = {
+        ExecStart = "${cfg.package}/bin/geoserver-startup";
+        ExecStop = "${cfg.package}/bin/geoserver-shutdown";
+        DynamicUser = true;
+        NoNewPrivileges = true;
+        ProtectHome = true; # true=deny access to /home, /root, /run/user
+        StateDirectory = "geoserver";
+        BindPaths = [ "${cfg.dataDir}:/var/lib/geoserver" ];
+      };
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [ teams.geospatial.members ];
+}
diff --git a/nixos/tests/geoserver.nix b/nixos/tests/geoserver.nix
index 4f6f2b209d07..16f18c22d48f 100644
--- a/nixos/tests/geoserver.nix
+++ b/nixos/tests/geoserver.nix
@@ -1,5 +1,8 @@
-{ pkgs, lib, ... }:
-
+{
+  pkgs,
+  lib,
+  ...
+}:
 let
   geoserver = pkgs.geoserver;
   geoserverWithImporterExtension = pkgs.geoserver.withExtensions (ps: with ps; [ importer ]);
@@ -8,27 +11,37 @@ let
   # - wps-jdbc needs a running (Postrgres) db server.
   blacklist = [ "wps-jdbc" ];
 
-  blacklistedToNull = n: v: if ! builtins.elem n blacklist then v else null;
-  getNonBlackistedExtensionsAsList = ps: builtins.filter (x: x != null) (lib.attrsets.mapAttrsToList blacklistedToNull ps);
-  geoserverWithAllExtensions = pkgs.geoserver.withExtensions (ps: getNonBlackistedExtensionsAsList ps);
+  blacklistedToNull = n: v: if !builtins.elem n blacklist then v else null;
+  getNonBlackistedExtensionsAsList =
+    ps: builtins.filter (x: x != null) (lib.attrsets.mapAttrsToList blacklistedToNull ps);
+  geoserverWithAllExtensions = pkgs.geoserver.withExtensions (
+    ps: getNonBlackistedExtensionsAsList ps
+  );
 in
 {
-
   name = "geoserver";
   meta = {
     maintainers = with lib; [ teams.geospatial.members ];
   };
 
   nodes = {
-    machine = { pkgs, ... }: {
-      virtualisation.diskSize = 2 * 1024;
-
-      environment.systemPackages = [
-        geoserver
-        geoserverWithImporterExtension
-        geoserverWithAllExtensions
-      ];
-    };
+    machine =
+      { pkgs, ... }:
+      {
+        virtualisation.diskSize = 2 * 1024;
+
+        environment.systemPackages = [
+          geoserver
+          geoserverWithAllExtensions
+        ];
+
+        services.geoserver = {
+          enable = true;
+          jettyOpts = "jetty.http.port=8090";
+          package = geoserverWithImporterExtension;
+        };
+        systemd.services.geoserver.wantedBy = lib.mkForce [ ]; # do not start the service at boot
+      };
   };
 
   testScript = ''
@@ -36,38 +49,50 @@ in
 
     curl_cmd = "curl --fail --connect-timeout 2"
     curl_cmd_rest = f"{curl_cmd} -u admin:geoserver -X GET"
-    base_url = "http://localhost:8080/geoserver"
+    base_url_pkg = "http://localhost:8080/geoserver"
+    base_url_service = "http://localhost:8090/geoserver"
     log_file = "./log.txt"
 
     @contextmanager
-    def running_geoserver(pkg):
+    def running_geoserver_pkg(pkg):
       try:
         print(f"Launching geoserver from {pkg}...")
         machine.execute(f"{pkg}/bin/geoserver-startup > {log_file} 2>&1 &")
-        machine.wait_until_succeeds(f"{curl_cmd} {base_url} 2>&1", timeout=60)
+        machine.wait_until_succeeds(f"{curl_cmd} {base_url_pkg} 2>&1", timeout=60)
         yield
       finally:
         # We need to wait a little bit to make sure the server is properly
         # shutdown before launching a new instance.
         machine.execute(f"{pkg}/bin/geoserver-shutdown; sleep 1")
 
+    @contextmanager
+    def running_geoserver_service(service="geoserver"):
+      try:
+        print(f"Launching service {service}...")
+        machine.execute(f"systemctl start {service} > tee {log_file} 2>&1")
+        machine.wait_until_succeeds(f"{curl_cmd} {base_url_service} 2>&1", timeout=60)
+        yield
+      finally:
+        # We need to wait a little bit to make sure the server is properly
+        # shutdown before launching a new instance.
+        machine.execute(f"systemctl stop {service}; sleep 1")
+
     start_all()
 
-    with running_geoserver("${geoserver}"):
-      machine.succeed(f"{curl_cmd} {base_url}/ows?service=WMS&version=1.3.0&request=GetCapabilities")
+    with running_geoserver_pkg("${geoserver}"):
+      machine.succeed(f"{curl_cmd} {base_url_pkg}/ows?service=WMS&version=1.3.0&request=GetCapabilities")
 
       # No extensions yet.
-      machine.fail(f"{curl_cmd_rest} {base_url}/rest/imports")
-      machine.fail(f"{curl_cmd_rest} {base_url}/rest/monitor/requests.csv")
-
+      machine.fail(f"{curl_cmd_rest} {base_url_pkg}/rest/imports")
+      machine.fail(f"{curl_cmd_rest} {base_url_pkg}/rest/monitor/requests.csv")
 
-    with running_geoserver("${geoserverWithImporterExtension}"):
-      machine.succeed(f"{curl_cmd_rest} {base_url}/rest/imports")
-      machine.fail(f"{curl_cmd_rest} {base_url}/rest/monitor/requests.csv")
+    with running_geoserver_service():
+      machine.succeed(f"{curl_cmd_rest} {base_url_service}/rest/imports")
+      machine.fail(f"{curl_cmd_rest} {base_url_service}/rest/monitor/requests.csv")
 
-    with running_geoserver("${geoserverWithAllExtensions}"):
-      machine.succeed(f"{curl_cmd_rest} {base_url}/rest/imports")
-      machine.succeed(f"{curl_cmd_rest} {base_url}/rest/monitor/requests.csv")
+    with running_geoserver_pkg("${geoserverWithAllExtensions}"):
+      machine.succeed(f"{curl_cmd_rest} {base_url_pkg}/rest/imports")
+      machine.succeed(f"{curl_cmd_rest} {base_url_pkg}/rest/monitor/requests.csv")
       _, stdout = machine.execute(f"cat {log_file}")
       print(stdout.replace("\\n", "\n"))
       assert "GDAL Native Library loaded" in stdout, "gdal"
diff --git a/pkgs/by-name/ge/geoserver/extensions.nix b/pkgs/by-name/ge/geoserver/extensions.nix
index 5fbecd9da070..1cd4b3ca73a6 100644
--- a/pkgs/by-name/ge/geoserver/extensions.nix
+++ b/pkgs/by-name/ge/geoserver/extensions.nix
@@ -1,29 +1,42 @@
 # DO *NOT* MODIFY THE LINES CONTAINING "hash = ..." OR "version = ...".
 # THEY ARE GENERATED. SEE ./update.sh.
-{ fetchzip, libjpeg, netcdf, pkgs, stdenv }:
+{
+  fetchzip,
+  libjpeg,
+  netcdf,
+  pkgs,
+  stdenv,
+}:
 
 let
-  mkGeoserverExtension = { name, version, hash, buildInputs ? [ ] }: stdenv.mkDerivation {
-    pname = "geoserver-${name}-extension";
-    inherit buildInputs version;
-
-    src = fetchzip {
-      url = "mirror://sourceforge/geoserver/GeoServer/${version}/extensions/geoserver-${version}-${name}-plugin.zip";
-      inherit hash;
-      # We expect several files.
-      stripRoot = false;
+  mkGeoserverExtension =
+    {
+      name,
+      version,
+      hash,
+      buildInputs ? [ ],
+    }:
+    stdenv.mkDerivation {
+      pname = "geoserver-${name}-extension";
+      inherit buildInputs version;
+
+      src = fetchzip {
+        url = "mirror://sourceforge/geoserver/GeoServer/${version}/extensions/geoserver-${version}-${name}-plugin.zip";
+        inherit hash;
+        # We expect several files.
+        stripRoot = false;
+      };
+
+      installPhase = ''
+        runHook preInstall
+
+        DIR=$out/share/geoserver/webapps/geoserver/WEB-INF/lib
+        mkdir -p $DIR
+        cp -r $src/* $DIR
+
+        runHook postInstall
+      '';
     };
-
-    installPhase = ''
-      runHook preInstall
-
-      DIR=$out/share/geoserver/webapps/geoserver/WEB-INF/lib
-      mkdir -p $DIR
-      cp -r $src/* $DIR
-
-      runHook postInstall
-    '';
-  };
 in
 
 {
diff --git a/pkgs/by-name/ge/geoserver/forward-jetty-opts.patch b/pkgs/by-name/ge/geoserver/forward-jetty-opts.patch
new file mode 100644
index 000000000000..6e841cfb660a
--- /dev/null
+++ b/pkgs/by-name/ge/geoserver/forward-jetty-opts.patch
@@ -0,0 +1,8 @@
+--- a/bin/startup.sh
++++ b/bin/startup.sh
+@@ -86,4 +86,4 @@ echo "GEOSERVER DATA DIR is ${GEOSERVER_DATA_DIR}"
+ #added headless to true by default, if this messes anyone up let the list
+ #know and we can change it back, but it seems like it won't hurt -ch
+ IFS=$(printf '\n\t ')
+-exec "${_RUNJAVA}" ${JAVA_OPTS:--DNoJavaOpts} "${MARLIN_ENABLER:--DMarlinDisabled}" "${RENDERER:--DDefaultrenderer}" "-Djetty.base=${GEOSERVER_HOME}" "-DGEOSERVER_DATA_DIR=${GEOSERVER_DATA_DIR}" -Djava.awt.headless=true -DSTOP.PORT=8079 -DSTOP.KEY=geoserver -jar "${GEOSERVER_HOME}/start.jar"
++exec "${_RUNJAVA}" ${JAVA_OPTS:--DNoJavaOpts} "${MARLIN_ENABLER:--DMarlinDisabled}" "${RENDERER:--DDefaultrenderer}" "-Djetty.base=${GEOSERVER_HOME}" "-DGEOSERVER_DATA_DIR=${GEOSERVER_DATA_DIR}" -Djava.awt.headless=true -DSTOP.PORT=8079 -DSTOP.KEY=geoserver -jar "${GEOSERVER_HOME}/start.jar" ${JETTY_OPTS:-}
diff --git a/pkgs/by-name/ge/geoserver/package.nix b/pkgs/by-name/ge/geoserver/package.nix
index 76a68eea8c3a..2d29d3e84296 100644
--- a/pkgs/by-name/ge/geoserver/package.nix
+++ b/pkgs/by-name/ge/geoserver/package.nix
@@ -1,11 +1,12 @@
-{ lib
-, callPackage
-, fetchurl
-, makeWrapper
-, nixosTests
-, stdenv
-, jre
-, unzip
+{
+  lib,
+  callPackage,
+  fetchurl,
+  makeWrapper,
+  nixosTests,
+  stdenv,
+  jre,
+  unzip,
 }:
 stdenv.mkDerivation (finalAttrs: rec {
   pname = "geoserver";
@@ -19,10 +20,15 @@ stdenv.mkDerivation (finalAttrs: rec {
   patches = [
     # set GEOSERVER_DATA_DIR to current working directory if not provided
     ./data-dir.patch
+    # forward any JETTY_OPTS if that environment variable exists
+    ./forward-jetty-opts.patch
   ];
 
   sourceRoot = ".";
-  nativeBuildInputs = [ unzip makeWrapper ];
+  nativeBuildInputs = [
+    unzip
+    makeWrapper
+  ];
 
   installPhase =
     let
@@ -48,28 +54,34 @@ stdenv.mkDerivation (finalAttrs: rec {
       runHook postInstall
     '';
 
-
   passthru =
     let
       geoserver = finalAttrs.finalPackage;
       extensions = lib.attrsets.filterAttrs (n: v: lib.isDerivation v) (callPackage ./extensions.nix { });
     in
     {
-      withExtensions = selector:
+      withExtensions =
+        selector:
         let
           selectedExtensions = selector extensions;
         in
-        geoserver.overrideAttrs (finalAttrs: previousAttrs: {
-          pname = previousAttrs.pname + "-with-extensions";
-          buildInputs = lib.lists.unique ((previousAttrs.buildInputs or [ ]) ++ lib.lists.concatMap (drv: drv.buildInputs) selectedExtensions);
-          postInstall = (previousAttrs.postInstall or "") + ''
-            for extension in ${builtins.toString selectedExtensions} ; do
-              cp -r $extension/* $out
-              # Some files are the same for all/several extensions. We allow overwriting them again.
-              chmod -R +w $out
-            done
-          '';
-        });
+        geoserver.overrideAttrs (
+          finalAttrs: previousAttrs: {
+            pname = previousAttrs.pname + "-with-extensions";
+            buildInputs = lib.lists.unique (
+              (previousAttrs.buildInputs or [ ]) ++ lib.lists.concatMap (drv: drv.buildInputs) selectedExtensions
+            );
+            postInstall =
+              (previousAttrs.postInstall or "")
+              + ''
+                for extension in ${builtins.toString selectedExtensions} ; do
+                  cp -r $extension/* $out
+                  # Some files are the same for all/several extensions. We allow overwriting them again.
+                  chmod -R +w $out
+                done
+              '';
+          }
+        );
       tests.geoserver = nixosTests.geoserver;
       updateScript = ./update.sh;
     };
