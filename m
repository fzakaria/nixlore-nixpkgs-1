From: "Sirio Balmelli" <sirio@b-ad.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] nixosTests/foundationdb: new test
Date: Mon, 03 Feb 2025 12:45:03 +0000
Message-ID: <379091.patch.85552aec8108@nixpkgs.nixlore.dev>
In-Reply-To: <379091@nixpkgs.nixlore.dev>
References: <379091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379091/commits/85552aec8108c6dbf030954f69024b58f4ed6d18
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sirio Balmelli <sirio@b-ad.ch>
---
 nixos/tests/all-tests.nix             |  1 +
 nixos/tests/foundationdb.nix          | 35 +++++++++++++++++++++++++++
 pkgs/servers/foundationdb/default.nix |  6 +++++
 3 files changed, 42 insertions(+)
 create mode 100644 nixos/tests/foundationdb.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 8c38bdb081f5..fba86f3edf2a 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -518,6 +518,7 @@ in
     inherit runTest;
     forgejoPackage = pkgs.forgejo-lts;
   };
+  foundationdb = runTest ./foundationdb.nix { };
   freenet = runTest ./freenet.nix;
   freeswitch = handleTest ./freeswitch.nix { };
   freetube = discoverTests (import ./freetube.nix);
diff --git a/nixos/tests/foundationdb.nix b/nixos/tests/foundationdb.nix
new file mode 100644
index 000000000000..fea26cf86be9
--- /dev/null
+++ b/nixos/tests/foundationdb.nix
@@ -0,0 +1,35 @@
+import ./make-test-python.nix (
+  {
+    pkgs,
+    lib,
+    package ? pkgs.foundationdb,
+    ...
+  }:
+  {
+    name = "foundationdb";
+    meta.maintainers = with lib.maintainers; [ siriobalmelli ];
+
+    nodes = {
+      server =
+        { _, ... }:
+        {
+          services.foundationdb = {
+            inherit package;
+            enable = true;
+            serverProcesses = 1;
+            traceFormat = "json";
+          };
+
+          # fail test if unable to start the first time
+          systemd.services.foundationdb.serviceConfig.Restart = lib.mkForce "no";
+        };
+    };
+
+    testScript =
+      { nodes, ... }:
+      ''
+        server.wait_for_unit("foundationdb.service")
+        server.succeed("fdbcli --exec status")
+      '';
+  }
+)
diff --git a/pkgs/servers/foundationdb/default.nix b/pkgs/servers/foundationdb/default.nix
index 591e45485aea..28565da9bf86 100644
--- a/pkgs/servers/foundationdb/default.nix
+++ b/pkgs/servers/foundationdb/default.nix
@@ -17,6 +17,8 @@
   toml11,
   jemalloc,
   doctest,
+
+  nixosTests,
 }@args:
 
 let
@@ -46,4 +48,8 @@ in
       })
     ];
   };
+
+  passthru = {
+    tests.foundationdb = nixosTests.foundationdb;
+  };
 }
