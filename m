From: "Shawn8901" <shawn8901@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/victorialogs: add integration test with vlagent
Date: Sun, 13 Jul 2025 22:11:53 +0000
Message-ID: <424934.patch.cea3b9b1e2c0@nixpkgs.nixlore.dev>
In-Reply-To: <424934@nixpkgs.nixlore.dev>
References: <424934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424934/commits/cea3b9b1e2c0b804892e16d190f3603a2a044e06
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix                     |  2 +-
 nixos/tests/victorialogs.nix                  | 26 ---------
 nixos/tests/victorialogs/default.nix          |  5 ++
 nixos/tests/victorialogs/local-write.nix      | 26 +++++++++
 .../remote-write-with-vlagent.nix             | 58 +++++++++++++++++++
 5 files changed, 90 insertions(+), 27 deletions(-)
 delete mode 100644 nixos/tests/victorialogs.nix
 create mode 100644 nixos/tests/victorialogs/default.nix
 create mode 100644 nixos/tests/victorialogs/local-write.nix
 create mode 100644 nixos/tests/victorialogs/remote-write-with-vlagent.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 82d53c0613c6..45781d6d3cd8 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1547,7 +1547,7 @@ in
   vector = import ./vector { inherit runTest; };
   velocity = runTest ./velocity.nix;
   vengi-tools = runTest ./vengi-tools.nix;
-  victorialogs = runTest ./victorialogs.nix;
+  victorialogs = import ./victorialogs { inherit runTest; };
   victoriametrics = import ./victoriametrics { inherit runTest; };
   vikunja = runTest ./vikunja.nix;
   virtualbox = handleTestOn [ "x86_64-linux" ] ./virtualbox.nix { };
diff --git a/nixos/tests/victorialogs.nix b/nixos/tests/victorialogs.nix
deleted file mode 100644
index 9545b61c402f..000000000000
--- a/nixos/tests/victorialogs.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{ lib, ... }:
-{
-  name = "victorialogs";
-  meta.maintainers = with lib.maintainers; [ marie ];
-
-  nodes.machine =
-    { pkgs, ... }:
-    {
-      services.victorialogs.enable = true;
-
-      services.journald.upload = {
-        enable = true;
-        settings = {
-          Upload.URL = "http://localhost:9428/insert/journald";
-        };
-      };
-      environment.systemPackages = [ pkgs.curl ];
-    };
-
-  testScript = ''
-    machine.wait_for_unit("victorialogs.service")
-
-    machine.succeed("echo 'meow' | systemd-cat -p info")
-    machine.wait_until_succeeds("curl --fail http://localhost:9428/select/logsql/query -d 'query=\"meow\"' | grep meow")
-  '';
-}
diff --git a/nixos/tests/victorialogs/default.nix b/nixos/tests/victorialogs/default.nix
new file mode 100644
index 000000000000..dff479d3d6a7
--- /dev/null
+++ b/nixos/tests/victorialogs/default.nix
@@ -0,0 +1,5 @@
+{ runTest }:
+{
+  local-write = runTest ./local-write.nix;
+  remote-write-with-vlagent = runTest ./remote-write-with-vlagent.nix;
+}
diff --git a/nixos/tests/victorialogs/local-write.nix b/nixos/tests/victorialogs/local-write.nix
new file mode 100644
index 000000000000..894394e2365f
--- /dev/null
+++ b/nixos/tests/victorialogs/local-write.nix
@@ -0,0 +1,26 @@
+{ lib, ... }:
+{
+  name = "victorialogs-local-write";
+  meta.maintainers = with lib.maintainers; [ marie ];
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      services.victorialogs.enable = true;
+
+      services.journald.upload = {
+        enable = true;
+        settings = {
+          Upload.URL = "http://localhost:9428/insert/journald";
+        };
+      };
+      environment.systemPackages = [ pkgs.curl ];
+    };
+
+  testScript = ''
+    machine.wait_for_unit("victorialogs.service")
+
+    machine.succeed("echo 'meow' | systemd-cat -p info")
+    machine.wait_until_succeeds("curl --fail http://localhost:9428/select/logsql/query -d 'query=\"meow\"' | grep meow")
+  '';
+}
diff --git a/nixos/tests/victorialogs/remote-write-with-vlagent.nix b/nixos/tests/victorialogs/remote-write-with-vlagent.nix
new file mode 100644
index 000000000000..e2bdc395d20e
--- /dev/null
+++ b/nixos/tests/victorialogs/remote-write-with-vlagent.nix
@@ -0,0 +1,58 @@
+{ lib, pkgs, ... }:
+let
+
+  username = "vltest";
+  password = "rUceu1W41U"; # random string
+  passwordFile = pkgs.writeText "password-file" password;
+in
+{
+  name = "victorialogs-remote-write-with-vlagent";
+  meta.maintainers = [ lib.maintainers.shawn8901 ];
+
+  nodes.server =
+    { pkgs, ... }:
+    {
+      networking.firewall.allowedTCPPorts = [ 9428 ];
+      services.victorialogs = {
+        enable = true;
+        basicAuthUsername = username;
+        basicAuthPasswordFile = toString passwordFile;
+      };
+    };
+
+  nodes.client =
+    { pkgs, ... }:
+    {
+      services.vlagent = {
+        enable = true;
+        remoteWrite = {
+          url = "http://server:9428/internal/insert";
+          basicAuthUsername = username;
+          basicAuthPasswordFile = toString passwordFile;
+        };
+      };
+
+      services.journald.upload = {
+        enable = true;
+        settings = {
+          Upload.URL = "http://localhost:9429/insert/journald";
+        };
+      };
+      environment.systemPackages = [ pkgs.curl ];
+
+    };
+
+  testScript = ''
+    server.wait_for_unit("victorialogs.service")
+    server.wait_for_open_port(9428)
+
+    client.wait_for_unit("vlagent")
+    client.wait_for_open_port(9429)
+
+    client.wait_for_unit("systemd-journal-upload")
+
+    client.succeed("echo 'meow' | systemd-cat -p info")
+
+    server.wait_until_succeeds("curl -u ${username}:${password} --fail http://localhost:9428/select/logsql/query -d 'query=\"meow\"' | grep meow")
+  '';
+}
