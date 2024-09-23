From: "Sirio Balmelli" <sirio@b-ad.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixosTests/foundationdb: new test
Date: Mon, 23 Sep 2024 23:46:06 +0000
Message-ID: <344088.patch.17cc5097e402@nixpkgs.nixlore.dev>
In-Reply-To: <344088@nixpkgs.nixlore.dev>
References: <344088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344088/commits/17cc5097e402728380b9f50bb1332cebbbcf49a8
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sirio Balmelli <sirio@b-ad.ch>
---
 nixos/tests/all-tests.nix             |  1 +
 nixos/tests/foundationdb.nix          | 24 ++++++++++++++++++++++++
 pkgs/servers/foundationdb/default.nix |  5 +++++
 3 files changed, 30 insertions(+)
 create mode 100644 nixos/tests/foundationdb.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index a625cd92e236..5465da79dedf 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -349,6 +349,7 @@ in {
   fontconfig-default-fonts = handleTest ./fontconfig-default-fonts.nix {};
   forgejo = handleTest ./forgejo.nix { forgejoPackage = pkgs.forgejo; };
   forgejo-lts = handleTest ./forgejo.nix { forgejoPackage = pkgs.forgejo-lts; };
+  foundationdb = handleTest ./foundationdb.nix {};
   freenet = handleTest ./freenet.nix {};
   freeswitch = handleTest ./freeswitch.nix {};
   freetube = discoverTests (import ./freetube.nix);
diff --git a/nixos/tests/foundationdb.nix b/nixos/tests/foundationdb.nix
new file mode 100644
index 000000000000..6e676e895b9a
--- /dev/null
+++ b/nixos/tests/foundationdb.nix
@@ -0,0 +1,24 @@
+import ./make-test-python.nix ({ pkgs, lib, package ? pkgs.foundationdb, ...} : {
+  name = "foundationdb";
+  meta.maintainers = with lib.maintainers; [ siriobalmelli ];
+
+  nodes = {
+    server = { _, ... }: {
+      services.foundationdb = {
+        inherit package;
+        enable = true;
+        serverProcesses = 1;
+        traceFormat = "json";
+      };
+
+      # fail test if unable to start the first time
+      systemd.services.foundationdb.serviceConfig.Restart = lib.mkForce "no";
+    };
+  };
+
+  testScript = { nodes, ... }:
+  ''
+    server.wait_for_unit("foundationdb.service")
+    server.succeed("fdbcli --exec status")
+  '';
+})
diff --git a/pkgs/servers/foundationdb/default.nix b/pkgs/servers/foundationdb/default.nix
index 966069e6ed6e..a172f7260b89 100644
--- a/pkgs/servers/foundationdb/default.nix
+++ b/pkgs/servers/foundationdb/default.nix
@@ -3,6 +3,7 @@
 
 , cmake, ninja, python3, openjdk8, mono, openssl, boost178
 , pkg-config, msgpack-cxx, toml11
+, nixosTests
 }@args:
 
 let
@@ -26,5 +27,9 @@ in {
         hash = "sha256-bneRoZvCzJp0Hp/G0SzAyUyuDrWErSpzv+ickZQJR5w=";
       })
     ];
+  } // {
+    passthrough.tests = {
+      inherit (nixosTests) foundationdb;
+    };
   };
 }
