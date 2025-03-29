From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.traefik: migrate to runTestOn
Date: Sat, 29 Mar 2025 21:19:05 +0000
Message-ID: <394433.patch.728e8e2b587f@nixpkgs.nixlore.dev>
In-Reply-To: <394433@nixpkgs.nixlore.dev>
References: <394433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394433/commits/728e8e2b587f04d4466dac2e25bb6efe6ecfe57a
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of #386873
---
 nixos/tests/all-tests.nix |   2 +-
 nixos/tests/traefik.nix   | 190 +++++++++++++++++++-------------------
 2 files changed, 95 insertions(+), 97 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 9b39343628e2..fe47d83902cb 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1231,7 +1231,7 @@ in {
   tomcat = handleTest ./tomcat.nix {};
   tor = handleTest ./tor.nix {};
   tpm-ek = handleTest ./tpm-ek {};
-  traefik = handleTestOn ["aarch64-linux" "x86_64-linux"] ./traefik.nix {};
+  traefik = runTestOn ["aarch64-linux" "x86_64-linux"] ./traefik.nix;
   trafficserver = handleTest ./trafficserver.nix {};
   transfer-sh = handleTest ./transfer-sh.nix {};
   transmission_3 = handleTest ./transmission.nix { transmission = pkgs.transmission_3; };
diff --git a/nixos/tests/traefik.nix b/nixos/tests/traefik.nix
index 5e0c88c8130a..e647528dae50 100644
--- a/nixos/tests/traefik.nix
+++ b/nixos/tests/traefik.nix
@@ -1,109 +1,107 @@
 # Test Traefik as a reverse proxy of a local web service
 # and a Docker container.
-import ./make-test-python.nix (
-  { pkgs, ... }:
-  {
-    name = "traefik";
-    meta = with pkgs.lib.maintainers; {
-      maintainers = [ joko ];
-    };
-
-    nodes = {
-      client =
-        { config, pkgs, ... }:
-        {
-          environment.systemPackages = [ pkgs.curl ];
-        };
-      traefik =
-        { config, pkgs, ... }:
-        {
-          virtualisation.oci-containers = {
-            backend = "docker";
-            containers.nginx = {
-              extraOptions = [
-                "-l"
-                "traefik.enable=true"
-                "-l"
-                "traefik.http.routers.nginx.entrypoints=web"
-                "-l"
-                "traefik.http.routers.nginx.rule=Host(`nginx.traefik.test`)"
-              ];
-              image = "nginx-container";
-              imageStream = pkgs.dockerTools.examples.nginxStream;
-            };
+{ pkgs, ... }:
+{
+  name = "traefik";
+  meta = with pkgs.lib.maintainers; {
+    maintainers = [ joko ];
+  };
+
+  nodes = {
+    client =
+      { config, pkgs, ... }:
+      {
+        environment.systemPackages = [ pkgs.curl ];
+      };
+    traefik =
+      { config, pkgs, ... }:
+      {
+        virtualisation.oci-containers = {
+          backend = "docker";
+          containers.nginx = {
+            extraOptions = [
+              "-l"
+              "traefik.enable=true"
+              "-l"
+              "traefik.http.routers.nginx.entrypoints=web"
+              "-l"
+              "traefik.http.routers.nginx.rule=Host(`nginx.traefik.test`)"
+            ];
+            image = "nginx-container";
+            imageStream = pkgs.dockerTools.examples.nginxStream;
           };
+        };
 
-          networking.firewall.allowedTCPPorts = [ 80 ];
-
-          services.traefik = {
-            enable = true;
-
-            dynamicConfigOptions = {
-              http.routers.simplehttp = {
-                rule = "Host(`simplehttp.traefik.test`)";
-                entryPoints = [ "web" ];
-                service = "simplehttp";
-              };
-
-              http.services.simplehttp = {
-                loadBalancer.servers = [
-                  {
-                    url = "http://127.0.0.1:8000";
-                  }
-                ];
-              };
-            };
+        networking.firewall.allowedTCPPorts = [ 80 ];
 
-            staticConfigOptions = {
-              global = {
-                checkNewVersion = false;
-                sendAnonymousUsage = false;
-              };
+        services.traefik = {
+          enable = true;
 
-              entryPoints.web.address = ":\${HTTP_PORT}";
+          dynamicConfigOptions = {
+            http.routers.simplehttp = {
+              rule = "Host(`simplehttp.traefik.test`)";
+              entryPoints = [ "web" ];
+              service = "simplehttp";
+            };
 
-              providers.docker.exposedByDefault = false;
+            http.services.simplehttp = {
+              loadBalancer.servers = [
+                {
+                  url = "http://127.0.0.1:8000";
+                }
+              ];
             };
-            environmentFiles = [
-              (pkgs.writeText "traefik.env" ''
-                HTTP_PORT=80
-              '')
-            ];
           };
 
-          systemd.services.simplehttp = {
-            script = "${pkgs.python3}/bin/python -m http.server 8000";
-            serviceConfig.Type = "simple";
-            wantedBy = [ "multi-user.target" ];
+          staticConfigOptions = {
+            global = {
+              checkNewVersion = false;
+              sendAnonymousUsage = false;
+            };
+
+            entryPoints.web.address = ":\${HTTP_PORT}";
+
+            providers.docker.exposedByDefault = false;
           };
+          environmentFiles = [
+            (pkgs.writeText "traefik.env" ''
+              HTTP_PORT=80
+            '')
+          ];
+        };
 
-          users.users.traefik.extraGroups = [ "docker" ];
+        systemd.services.simplehttp = {
+          script = "${pkgs.python3}/bin/python -m http.server 8000";
+          serviceConfig.Type = "simple";
+          wantedBy = [ "multi-user.target" ];
         };
-    };
-
-    testScript = ''
-      start_all()
-
-      traefik.wait_for_unit("docker-nginx.service")
-      traefik.wait_until_succeeds("docker ps | grep nginx-container")
-      traefik.wait_for_unit("simplehttp.service")
-      traefik.wait_for_unit("traefik.service")
-      traefik.wait_for_open_port(80)
-      traefik.wait_for_unit("multi-user.target")
-
-      client.wait_for_unit("multi-user.target")
-
-      client.wait_until_succeeds("curl -sSf -H Host:nginx.traefik.test http://traefik/")
-
-      with subtest("Check that a container can be reached via Traefik"):
-          assert "Hello from NGINX" in client.succeed(
-              "curl -sSf -H Host:nginx.traefik.test http://traefik/"
-          )
-
-      with subtest("Check that dynamic configuration works"):
-          assert "Directory listing for " in client.succeed(
-              "curl -sSf -H Host:simplehttp.traefik.test http://traefik/"
-          )
-    '';
-  }
-)
+
+        users.users.traefik.extraGroups = [ "docker" ];
+      };
+  };
+
+  testScript = ''
+    start_all()
+
+    traefik.wait_for_unit("docker-nginx.service")
+    traefik.wait_until_succeeds("docker ps | grep nginx-container")
+    traefik.wait_for_unit("simplehttp.service")
+    traefik.wait_for_unit("traefik.service")
+    traefik.wait_for_open_port(80)
+    traefik.wait_for_unit("multi-user.target")
+
+    client.wait_for_unit("multi-user.target")
+
+    client.wait_until_succeeds("curl -sSf -H Host:nginx.traefik.test http://traefik/")
+
+    with subtest("Check that a container can be reached via Traefik"):
+        assert "Hello from NGINX" in client.succeed(
+            "curl -sSf -H Host:nginx.traefik.test http://traefik/"
+        )
+
+    with subtest("Check that dynamic configuration works"):
+        assert "Directory listing for " in client.succeed(
+            "curl -sSf -H Host:simplehttp.traefik.test http://traefik/"
+        )
+  '';
+}
