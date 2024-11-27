From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] nixos/clickhouse: Moved existing test to subdirectory
Date: Wed, 27 Nov 2024 19:15:19 +0000
Message-ID: <359653.patch.3e2703c74c87@nixpkgs.nixlore.dev>
In-Reply-To: <359653@nixpkgs.nixlore.dev>
References: <359653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359653/commits/3e2703c74c87b4c4db55c988849a2532917eab4c
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix          |  2 +-
 nixos/tests/clickhouse.nix         | 33 ----------------------------
 nixos/tests/clickhouse/base.nix    | 35 ++++++++++++++++++++++++++++++
 nixos/tests/clickhouse/default.nix |  9 ++++++++
 4 files changed, 45 insertions(+), 34 deletions(-)
 delete mode 100644 nixos/tests/clickhouse.nix
 create mode 100644 nixos/tests/clickhouse/base.nix
 create mode 100644 nixos/tests/clickhouse/default.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 6cb04827cb77..6b928e4f3b50 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -306,7 +306,7 @@ in
   cinnamon-wayland = runTest ./cinnamon-wayland.nix;
   cjdns = runTest ./cjdns.nix;
   clatd = runTest ./clatd.nix;
-  clickhouse = runTest ./clickhouse.nix;
+  clickhouse = handleTest ./clickhouse { };
   cloud-init = handleTest ./cloud-init.nix { };
   cloud-init-hostname = handleTest ./cloud-init-hostname.nix { };
   cloudlog = runTest ./cloudlog.nix;
diff --git a/nixos/tests/clickhouse.nix b/nixos/tests/clickhouse.nix
deleted file mode 100644
index 165f00a1ec4e..000000000000
--- a/nixos/tests/clickhouse.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{ pkgs, ... }:
-{
-  name = "clickhouse";
-  meta.maintainers = with pkgs.lib.maintainers; [ ];
-
-  nodes.machine = {
-    services.clickhouse.enable = true;
-    virtualisation.memorySize = 4096;
-  };
-
-  testScript =
-    let
-      # work around quote/substitution complexity by Nix, Perl, bash and SQL.
-      tableDDL = pkgs.writeText "ddl.sql" "CREATE TABLE `demo` (`value` FixedString(10)) engine = MergeTree PARTITION BY value ORDER BY tuple();";
-      insertQuery = pkgs.writeText "insert.sql" "INSERT INTO `demo` (`value`) VALUES ('foo');";
-      selectQuery = pkgs.writeText "select.sql" "SELECT * from `demo`";
-    in
-    ''
-      machine.start()
-      machine.wait_for_unit("clickhouse.service")
-      machine.wait_for_open_port(9000)
-
-      machine.succeed(
-          "cat ${tableDDL} | clickhouse-client"
-      )
-      machine.succeed(
-          "cat ${insertQuery} | clickhouse-client"
-      )
-      machine.succeed(
-          "cat ${selectQuery} | clickhouse-client | grep foo"
-      )
-    '';
-}
diff --git a/nixos/tests/clickhouse/base.nix b/nixos/tests/clickhouse/base.nix
new file mode 100644
index 000000000000..fef710b2e5ab
--- /dev/null
+++ b/nixos/tests/clickhouse/base.nix
@@ -0,0 +1,35 @@
+import ../make-test-python.nix (
+  { pkgs, ... }:
+  {
+    name = "clickhouse";
+    meta.maintainers = with pkgs.lib.maintainers; [ jpds ];
+
+    nodes.machine = {
+      services.clickhouse.enable = true;
+      virtualisation.memorySize = 4096;
+    };
+
+    testScript =
+      let
+        # work around quote/substitution complexity by Nix, Perl, bash and SQL.
+        tableDDL = pkgs.writeText "ddl.sql" "CREATE TABLE `demo` (`value` FixedString(10)) engine = MergeTree PARTITION BY value ORDER BY tuple();";
+        insertQuery = pkgs.writeText "insert.sql" "INSERT INTO `demo` (`value`) VALUES ('foo');";
+        selectQuery = pkgs.writeText "select.sql" "SELECT * from `demo`";
+      in
+      ''
+        machine.start()
+        machine.wait_for_unit("clickhouse.service")
+        machine.wait_for_open_port(9000)
+
+        machine.succeed(
+            "cat ${tableDDL} | clickhouse-client"
+        )
+        machine.succeed(
+            "cat ${insertQuery} | clickhouse-client"
+        )
+        machine.succeed(
+            "cat ${selectQuery} | clickhouse-client | grep foo"
+        )
+      '';
+  }
+)
diff --git a/nixos/tests/clickhouse/default.nix b/nixos/tests/clickhouse/default.nix
new file mode 100644
index 000000000000..931d58d1fa11
--- /dev/null
+++ b/nixos/tests/clickhouse/default.nix
@@ -0,0 +1,9 @@
+{
+  system ? builtins.currentSystem,
+  config ? { },
+  pkgs ? import ../../.. { inherit system config; },
+}:
+
+{
+  base = import ./base.nix { inherit system pkgs; };
+}
