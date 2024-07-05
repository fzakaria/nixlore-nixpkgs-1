From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] nixos/tests/web-apps/baserow: init
Date: Fri, 05 Jul 2024 09:30:40 +0000
Message-ID: <324777.patch.da7198966517@nixpkgs.nixlore.dev>
In-Reply-To: <324777@nixpkgs.nixlore.dev>
References: <324777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324777/commits/da71989665171509db16d4be7be81c41de308e43
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix        |  1 +
 nixos/tests/web-apps/baserow.nix | 82 ++++++++++++++++++++++++++++++++
 pkgs/servers/baserow/default.nix | 14 ++++++
 3 files changed, 97 insertions(+)
 create mode 100644 nixos/tests/web-apps/baserow.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 6c207a2758ba..fefff84c396a 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -144,6 +144,7 @@ in {
   avahi-with-resolved = handleTest ./avahi.nix { networkd = true; };
   ayatana-indicators = runTest ./ayatana-indicators.nix;
   babeld = handleTest ./babeld.nix {};
+  baserow = handleTest ./web-apps/baserow.nix {};
   bazarr = handleTest ./bazarr.nix {};
   bcachefs = handleTestOn ["x86_64-linux" "aarch64-linux"] ./bcachefs.nix {};
   beanstalkd = handleTest ./beanstalkd.nix {};
diff --git a/nixos/tests/web-apps/baserow.nix b/nixos/tests/web-apps/baserow.nix
new file mode 100644
index 000000000000..1be45e85a9f4
--- /dev/null
+++ b/nixos/tests/web-apps/baserow.nix
@@ -0,0 +1,82 @@
+import ../make-test-python.nix ({ lib, pkgs, ... }: {
+  name = "baserow";
+
+  meta = with lib.maintainers; {
+    maintainers = [ raitobezarius julienmalka ];
+  };
+
+  nodes.machine = { ... }: {
+    services.baserow = {
+      enable = true;
+      environment = {
+        # Needed for the frontend.
+        PUBLIC_BACKEND_URL = "http://localhost/api/";
+        BASEROW_DISABLE_PUBLIC_URL_CHECK = "1";
+        PRIVATE_BACKEND_URL = "http://[::1]:8000";
+        BASEROW_PUBLIC_URL = "http://localhost";
+        BASEROW_BACKEND_DEBUG = "on";
+        BASEROW_BACKEND_LOG_LEVEL = "DEBUG";
+        # Ensure we are allowed to do those requests.
+        BASEROW_EXTRA_ALLOWED_HOSTS	= "localhost,[::1],127.0.0.1";
+      };
+      # Do not do this in production.
+      secretFile = pkgs.writeText "secret" ''
+      SECRET_KEY=aaaaaaaaaaaaaaaaaaaaaaaa
+      '';
+    };
+
+    services.nginx = {
+      enable = true;
+      recommendedProxySettings = true;
+      virtualHosts."localhost" = {
+        locations."~ ^/(api|ws)/" = {
+          proxyPass = "http://[::1]:8000";
+          proxyWebsockets = true;
+        };
+        locations."/media/" = {
+          extraConfig = ''
+            if ($arg_dl) {
+              add_header Content-disposition "attachment; filename=$arg_dl";
+            }
+            alias /var/lib/baserow/media;
+          '';
+        };
+        locations."/" = {
+          proxyPass = "http://[::1]:3000";
+        };
+      };
+    };
+  };
+
+  testScript = { nodes }: ''
+    machine.start()
+    machine.wait_for_unit("baserow.target")
+    machine.wait_for_open_port(8000)
+
+    print(machine.succeed(
+        "curl -H 'Host: localhost' -sSfL http://[::1]:8000/api/settings/"
+    ))
+    # [::1] is not an allowed host.
+    machine.fail(
+        "curl -sSfL http://[::1]:8000/api/settings/"
+    )
+    machine.wait_for_unit("nginx.service")
+    machine.wait_for_open_port(80)
+
+    # Backend
+    print(machine.succeed(
+        "curl -sSfL http://localhost/api/_health/"
+    ))
+
+    # Frontend
+    machine.wait_for_unit("baserow-nuxt.service")
+    machine.wait_for_open_port(3000)
+    # Test connection to backend through frontend
+    print(machine.succeed(
+        "curl -sSfL http://localhost/login/"
+    ))
+    print(machine.succeed(
+        "curl -sSfL http://localhost/_health/"
+    ))
+  '';
+})
diff --git a/pkgs/servers/baserow/default.nix b/pkgs/servers/baserow/default.nix
index c42dc0d55a31..e0c5a6ef7773 100644
--- a/pkgs/servers/baserow/default.nix
+++ b/pkgs/servers/baserow/default.nix
@@ -3,6 +3,7 @@
 , makeWrapper
 , python3
 , antlr4_9
+, nixosTests
 }:
 
 let
@@ -150,6 +151,19 @@ with python.pkgs; buildPythonApplication rec {
 
   DJANGO_SETTINGS_MODULE = "baserow.config.settings.test";
 
+<<<<<<< HEAD
+=======
+  passthru = {
+    # PYTHONPATH of all dependencies used by the package
+    inherit python;
+    pythonPath = python.pkgs.makePythonPath propagatedBuildInputs;
+
+    tests = {
+      inherit (nixosTests) baserow;
+    };
+  };
+
+>>>>>>> a7086efd42bc (nixos/tests/web-apps/baserow: init)
   meta = with lib; {
     description = "No-code database and Airtable alternative";
     homepage = "https://baserow.io";
