From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/freshrss: organize tests
Date: Thu, 09 Jan 2025 22:19:17 +0000
Message-ID: <372493.patch.65e8fb2dacaa@nixpkgs.nixlore.dev>
In-Reply-To: <372493@nixpkgs.nixlore.dev>
References: <372493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372493/commits/65e8fb2dacaa1f6639e5fa14f969069fb254468a
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix                  |  6 +--
 nixos/tests/freshrss-extensions.nix        | 24 ----------
 nixos/tests/freshrss-http-auth.nix         | 25 ----------
 nixos/tests/freshrss-none-auth.nix         | 24 ----------
 nixos/tests/freshrss-pgsql.nix             | 54 ----------------------
 nixos/tests/freshrss-sqlite.nix            | 28 -----------
 nixos/tests/freshrss/default.nix           |  9 ++++
 nixos/tests/freshrss/extensions.nix        | 24 ++++++++++
 nixos/tests/freshrss/http-auth.nix         | 25 ++++++++++
 nixos/tests/freshrss/none-auth.nix         | 24 ++++++++++
 nixos/tests/freshrss/pgsql.nix             | 54 ++++++++++++++++++++++
 nixos/tests/freshrss/sqlite.nix            | 28 +++++++++++
 pkgs/servers/web-apps/freshrss/default.nix |  2 +-
 13 files changed, 166 insertions(+), 161 deletions(-)
 delete mode 100644 nixos/tests/freshrss-extensions.nix
 delete mode 100644 nixos/tests/freshrss-http-auth.nix
 delete mode 100644 nixos/tests/freshrss-none-auth.nix
 delete mode 100644 nixos/tests/freshrss-pgsql.nix
 delete mode 100644 nixos/tests/freshrss-sqlite.nix
 create mode 100644 nixos/tests/freshrss/default.nix
 create mode 100644 nixos/tests/freshrss/extensions.nix
 create mode 100644 nixos/tests/freshrss/http-auth.nix
 create mode 100644 nixos/tests/freshrss/none-auth.nix
 create mode 100644 nixos/tests/freshrss/pgsql.nix
 create mode 100644 nixos/tests/freshrss/sqlite.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index be077353de00..56653b64e5c7 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -360,11 +360,7 @@ in {
   freenet = handleTest ./freenet.nix {};
   freeswitch = handleTest ./freeswitch.nix {};
   freetube = discoverTests (import ./freetube.nix);
-  freshrss-extensions = handleTest ./freshrss-extensions.nix {};
-  freshrss-sqlite = handleTest ./freshrss-sqlite.nix {};
-  freshrss-pgsql = handleTest ./freshrss-pgsql.nix {};
-  freshrss-http-auth = handleTest ./freshrss-http-auth.nix {};
-  freshrss-none-auth = handleTest ./freshrss-none-auth.nix {};
+  freshrss = handleTest ./freshrss {};
   frigate = handleTest ./frigate.nix {};
   frp = handleTest ./frp.nix {};
   frr = handleTest ./frr.nix {};
diff --git a/nixos/tests/freshrss-extensions.nix b/nixos/tests/freshrss-extensions.nix
deleted file mode 100644
index 3de954260fdc..000000000000
--- a/nixos/tests/freshrss-extensions.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-import ./make-test-python.nix (
-  { lib, pkgs, ... }:
-  {
-    name = "freshrss";
-
-    nodes.machine =
-      { pkgs, ... }:
-      {
-        services.freshrss = {
-          enable = true;
-          baseUrl = "http://localhost";
-          authType = "none";
-          extensions = [ pkgs.freshrss-extensions.youtube ];
-        };
-      };
-
-    testScript = ''
-      machine.wait_for_unit("multi-user.target")
-      machine.wait_for_open_port(80)
-      response = machine.succeed("curl -vvv -s http://127.0.0.1:80/i/?c=extension")
-      assert '<span class="ext_name disabled">YouTube Video Feed</span>' in response, "Extension not present in extensions page."
-    '';
-  }
-)
diff --git a/nixos/tests/freshrss-http-auth.nix b/nixos/tests/freshrss-http-auth.nix
deleted file mode 100644
index 4fcacc22d308..000000000000
--- a/nixos/tests/freshrss-http-auth.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-import ./make-test-python.nix (
-  { lib, pkgs, ... }:
-  {
-    name = "freshrss";
-    meta.maintainers = with lib.maintainers; [ mattchrist ];
-
-    nodes.machine =
-      { pkgs, ... }:
-      {
-        services.freshrss = {
-          enable = true;
-          baseUrl = "http://localhost";
-          dataDir = "/srv/freshrss";
-          authType = "http_auth";
-        };
-      };
-
-    testScript = ''
-      machine.wait_for_unit("multi-user.target")
-      machine.wait_for_open_port(80)
-      response = machine.succeed("curl -vvv -s -H 'Host: freshrss' -H 'Remote-User: testuser' http://127.0.0.1:80/i/")
-      assert 'Account: testuser' in response, "http_auth method didn't work."
-    '';
-  }
-)
diff --git a/nixos/tests/freshrss-none-auth.nix b/nixos/tests/freshrss-none-auth.nix
deleted file mode 100644
index 0dc484dd535a..000000000000
--- a/nixos/tests/freshrss-none-auth.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-import ./make-test-python.nix (
-  { lib, pkgs, ... }:
-  {
-    name = "freshrss";
-    meta.maintainers = with lib.maintainers; [ mattchrist ];
-
-    nodes.machine =
-      { pkgs, ... }:
-      {
-        services.freshrss = {
-          enable = true;
-          baseUrl = "http://localhost";
-          authType = "none";
-        };
-      };
-
-    testScript = ''
-      machine.wait_for_unit("multi-user.target")
-      machine.wait_for_open_port(80)
-      response = machine.succeed("curl -vvv -s http://127.0.0.1:80/i/")
-      assert '<title>Main stream · FreshRSS</title>' in response, "FreshRSS stream page didn't load successfully"
-    '';
-  }
-)
diff --git a/nixos/tests/freshrss-pgsql.nix b/nixos/tests/freshrss-pgsql.nix
deleted file mode 100644
index 678633dea1d6..000000000000
--- a/nixos/tests/freshrss-pgsql.nix
+++ /dev/null
@@ -1,54 +0,0 @@
-import ./make-test-python.nix (
-  { lib, pkgs, ... }:
-  {
-    name = "freshrss";
-    meta.maintainers = with lib.maintainers; [
-      etu
-      stunkymonkey
-    ];
-
-    nodes.machine =
-      { pkgs, ... }:
-      {
-        services.freshrss = {
-          enable = true;
-          baseUrl = "http://localhost";
-          passwordFile = pkgs.writeText "password" "secret";
-          dataDir = "/srv/freshrss";
-          database = {
-            type = "pgsql";
-            port = 5432;
-            user = "freshrss";
-            passFile = pkgs.writeText "db-password" "db-secret";
-          };
-        };
-
-        services.postgresql = {
-          enable = true;
-          ensureDatabases = [ "freshrss" ];
-          ensureUsers = [
-            {
-              name = "freshrss";
-              ensureDBOwnership = true;
-            }
-          ];
-          initialScript = pkgs.writeText "postgresql-password" ''
-            CREATE ROLE freshrss WITH LOGIN PASSWORD 'db-secret' CREATEDB;
-          '';
-        };
-
-        systemd.services."freshrss-config" = {
-          requires = [ "postgresql.service" ];
-          after = [ "postgresql.service" ];
-        };
-      };
-
-    testScript = ''
-      machine.wait_for_unit("multi-user.target")
-      machine.wait_for_open_port(5432)
-      machine.wait_for_open_port(80)
-      response = machine.succeed("curl -vvv -s -H 'Host: freshrss' http://127.0.0.1:80/i/")
-      assert '<title>Login · FreshRSS</title>' in response, "Login page didn't load successfully"
-    '';
-  }
-)
diff --git a/nixos/tests/freshrss-sqlite.nix b/nixos/tests/freshrss-sqlite.nix
deleted file mode 100644
index c72ab93ca73d..000000000000
--- a/nixos/tests/freshrss-sqlite.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-import ./make-test-python.nix (
-  { lib, pkgs, ... }:
-  {
-    name = "freshrss";
-    meta.maintainers = with lib.maintainers; [
-      etu
-      stunkymonkey
-    ];
-
-    nodes.machine =
-      { pkgs, ... }:
-      {
-        services.freshrss = {
-          enable = true;
-          baseUrl = "http://localhost";
-          passwordFile = pkgs.writeText "password" "secret";
-          dataDir = "/srv/freshrss";
-        };
-      };
-
-    testScript = ''
-      machine.wait_for_unit("multi-user.target")
-      machine.wait_for_open_port(80)
-      response = machine.succeed("curl -vvv -s -H 'Host: freshrss' http://127.0.0.1:80/i/")
-      assert '<title>Login · FreshRSS</title>' in response, "Login page didn't load successfully"
-    '';
-  }
-)
diff --git a/nixos/tests/freshrss/default.nix b/nixos/tests/freshrss/default.nix
new file mode 100644
index 000000000000..67892596ba23
--- /dev/null
+++ b/nixos/tests/freshrss/default.nix
@@ -0,0 +1,9 @@
+{ system, pkgs, ... }:
+
+{
+  extensions = import ./extensions.nix { inherit system pkgs; };
+  http-auth = import ./http-auth.nix { inherit system pkgs; };
+  none-auth = import ./none-auth.nix { inherit system pkgs; };
+  pgsql = import ./pgsql.nix { inherit system pkgs; };
+  sqlite = import ./sqlite.nix { inherit system pkgs; };
+}
diff --git a/nixos/tests/freshrss/extensions.nix b/nixos/tests/freshrss/extensions.nix
new file mode 100644
index 000000000000..7aba55a3f5e1
--- /dev/null
+++ b/nixos/tests/freshrss/extensions.nix
@@ -0,0 +1,24 @@
+import ../make-test-python.nix (
+  { lib, pkgs, ... }:
+  {
+    name = "freshrss-extensions";
+
+    nodes.machine =
+      { pkgs, ... }:
+      {
+        services.freshrss = {
+          enable = true;
+          baseUrl = "http://localhost";
+          authType = "none";
+          extensions = [ pkgs.freshrss-extensions.youtube ];
+        };
+      };
+
+    testScript = ''
+      machine.wait_for_unit("multi-user.target")
+      machine.wait_for_open_port(80)
+      response = machine.succeed("curl -vvv -s http://127.0.0.1:80/i/?c=extension")
+      assert '<span class="ext_name disabled">YouTube Video Feed</span>' in response, "Extension not present in extensions page."
+    '';
+  }
+)
diff --git a/nixos/tests/freshrss/http-auth.nix b/nixos/tests/freshrss/http-auth.nix
new file mode 100644
index 000000000000..84c308a7e48d
--- /dev/null
+++ b/nixos/tests/freshrss/http-auth.nix
@@ -0,0 +1,25 @@
+import ../make-test-python.nix (
+  { lib, pkgs, ... }:
+  {
+    name = "freshrss-http-auth";
+    meta.maintainers = with lib.maintainers; [ mattchrist ];
+
+    nodes.machine =
+      { pkgs, ... }:
+      {
+        services.freshrss = {
+          enable = true;
+          baseUrl = "http://localhost";
+          dataDir = "/srv/freshrss";
+          authType = "http_auth";
+        };
+      };
+
+    testScript = ''
+      machine.wait_for_unit("multi-user.target")
+      machine.wait_for_open_port(80)
+      response = machine.succeed("curl -vvv -s -H 'Host: freshrss' -H 'Remote-User: testuser' http://127.0.0.1:80/i/")
+      assert 'Account: testuser' in response, "http_auth method didn't work."
+    '';
+  }
+)
diff --git a/nixos/tests/freshrss/none-auth.nix b/nixos/tests/freshrss/none-auth.nix
new file mode 100644
index 000000000000..1a945ebb9b38
--- /dev/null
+++ b/nixos/tests/freshrss/none-auth.nix
@@ -0,0 +1,24 @@
+import ../make-test-python.nix (
+  { lib, pkgs, ... }:
+  {
+    name = "freshrss-none-auth";
+    meta.maintainers = with lib.maintainers; [ mattchrist ];
+
+    nodes.machine =
+      { pkgs, ... }:
+      {
+        services.freshrss = {
+          enable = true;
+          baseUrl = "http://localhost";
+          authType = "none";
+        };
+      };
+
+    testScript = ''
+      machine.wait_for_unit("multi-user.target")
+      machine.wait_for_open_port(80)
+      response = machine.succeed("curl -vvv -s http://127.0.0.1:80/i/")
+      assert '<title>Main stream · FreshRSS</title>' in response, "FreshRSS stream page didn't load successfully"
+    '';
+  }
+)
diff --git a/nixos/tests/freshrss/pgsql.nix b/nixos/tests/freshrss/pgsql.nix
new file mode 100644
index 000000000000..feb3b3bf1314
--- /dev/null
+++ b/nixos/tests/freshrss/pgsql.nix
@@ -0,0 +1,54 @@
+import ../make-test-python.nix (
+  { lib, pkgs, ... }:
+  {
+    name = "freshrss-pgsql";
+    meta.maintainers = with lib.maintainers; [
+      etu
+      stunkymonkey
+    ];
+
+    nodes.machine =
+      { pkgs, ... }:
+      {
+        services.freshrss = {
+          enable = true;
+          baseUrl = "http://localhost";
+          passwordFile = pkgs.writeText "password" "secret";
+          dataDir = "/srv/freshrss";
+          database = {
+            type = "pgsql";
+            port = 5432;
+            user = "freshrss";
+            passFile = pkgs.writeText "db-password" "db-secret";
+          };
+        };
+
+        services.postgresql = {
+          enable = true;
+          ensureDatabases = [ "freshrss" ];
+          ensureUsers = [
+            {
+              name = "freshrss";
+              ensureDBOwnership = true;
+            }
+          ];
+          initialScript = pkgs.writeText "postgresql-password" ''
+            CREATE ROLE freshrss WITH LOGIN PASSWORD 'db-secret' CREATEDB;
+          '';
+        };
+
+        systemd.services."freshrss-config" = {
+          requires = [ "postgresql.service" ];
+          after = [ "postgresql.service" ];
+        };
+      };
+
+    testScript = ''
+      machine.wait_for_unit("multi-user.target")
+      machine.wait_for_open_port(5432)
+      machine.wait_for_open_port(80)
+      response = machine.succeed("curl -vvv -s -H 'Host: freshrss' http://127.0.0.1:80/i/")
+      assert '<title>Login · FreshRSS</title>' in response, "Login page didn't load successfully"
+    '';
+  }
+)
diff --git a/nixos/tests/freshrss/sqlite.nix b/nixos/tests/freshrss/sqlite.nix
new file mode 100644
index 000000000000..5edc081e5d7c
--- /dev/null
+++ b/nixos/tests/freshrss/sqlite.nix
@@ -0,0 +1,28 @@
+import ../make-test-python.nix (
+  { lib, pkgs, ... }:
+  {
+    name = "freshrss-sqlite";
+    meta.maintainers = with lib.maintainers; [
+      etu
+      stunkymonkey
+    ];
+
+    nodes.machine =
+      { pkgs, ... }:
+      {
+        services.freshrss = {
+          enable = true;
+          baseUrl = "http://localhost";
+          passwordFile = pkgs.writeText "password" "secret";
+          dataDir = "/srv/freshrss";
+        };
+      };
+
+    testScript = ''
+      machine.wait_for_unit("multi-user.target")
+      machine.wait_for_open_port(80)
+      response = machine.succeed("curl -vvv -s -H 'Host: freshrss' http://127.0.0.1:80/i/")
+      assert '<title>Login · FreshRSS</title>' in response, "Login page didn't load successfully"
+    '';
+  }
+)
diff --git a/pkgs/servers/web-apps/freshrss/default.nix b/pkgs/servers/web-apps/freshrss/default.nix
index e963b22fa302..3f8b4aa2196c 100644
--- a/pkgs/servers/web-apps/freshrss/default.nix
+++ b/pkgs/servers/web-apps/freshrss/default.nix
@@ -41,7 +41,7 @@ stdenvNoCC.mkDerivation rec {
   '';
 
   passthru.tests = {
-    inherit (nixosTests) freshrss-sqlite freshrss-pgsql freshrss-http-auth freshrss-none-auth freshrss-extensions;
+    inherit (nixosTests) freshrss;
   };
 
   meta = with lib; {
