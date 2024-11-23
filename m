From: "Steffen Vogel" <post@steffenvogel.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/chirpstack: add test
Date: Sat, 23 Nov 2024 22:52:13 +0000
Message-ID: <358582.patch.eb80e1822649@nixpkgs.nixlore.dev>
In-Reply-To: <358582@nixpkgs.nixlore.dev>
References: <358582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358582/commits/eb80e1822649b63b825be40a3ed2022b950fa04c
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix              |  1 +
 nixos/tests/chirpstack.nix             | 82 ++++++++++++++++++++++++++
 pkgs/by-name/ch/chirpstack/package.nix |  8 ++-
 3 files changed, 90 insertions(+), 1 deletion(-)
 create mode 100644 nixos/tests/chirpstack.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index db89304691f8..51b1cb6b5607 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -189,6 +189,7 @@ in {
   cassandra_3_0 = handleTest ./cassandra.nix { testPackage = pkgs.cassandra_3_0; };
   cassandra_3_11 = handleTest ./cassandra.nix { testPackage = pkgs.cassandra_3_11; };
   cassandra_4 = handleTest ./cassandra.nix { testPackage = pkgs.cassandra_4; };
+  chirpstack = handleTest ./chirdstack.nix {};
   centrifugo = runTest ./centrifugo.nix;
   ceph-multi-node = handleTestOn [ "aarch64-linux" "x86_64-linux" ] ./ceph-multi-node.nix {};
   ceph-single-node = handleTestOn [ "aarch64-linux" "x86_64-linux" ] ./ceph-single-node.nix {};
diff --git a/nixos/tests/chirpstack.nix b/nixos/tests/chirpstack.nix
new file mode 100644
index 000000000000..4dc149966751
--- /dev/null
+++ b/nixos/tests/chirpstack.nix
@@ -0,0 +1,82 @@
+{
+  system ? builtins.currentSystem,
+  pkgs ? import ../.. {
+    inherit system;
+    config = { };
+  },
+}:
+
+let
+  inherit (import ../lib/testing-python.nix { inherit system pkgs; }) makeTest;
+  inherit (pkgs.lib) optionalString;
+in
+makeTest {
+  name = "chirpstack";
+  nodes = {
+    server =
+      { config, ... }:
+      {
+        services = {
+          postgresql.enable = true;
+          redis.servers."".enable = true;
+          mosquitto.enable = true;
+          chirpstack = {
+            enable = true;
+            settings = {
+              monitoring = {
+                bind = "[::]:8081";
+              };
+            };
+          };
+        };
+
+        systemd.services.chirpstack-postgresql =
+          let
+            pgsql = config.services.postgresql;
+          in
+          {
+            after = [ "postgresql.service" ];
+            bindsTo = [ "postgresql.service" ];
+            wantedBy = [ "chirpstack.service" ];
+            partOf = [ "chirpstack.service" ];
+            path = [
+              pgsql.package
+            ];
+            script = ''
+              set -o errexit -o pipefail -o nounset -o errtrace
+              shopt -s inherit_errexit
+
+              psql << EOF
+              CREATE USER chirpstack WITH ENCRYPTED PASSWORD 'chirpstack';
+              CREATE DATABASE chirpstack OWNER chirpstack;
+              EOF
+
+              psql chirpstack << EOF
+              CREATE EXTENSION IF NOT EXISTS pg_trgm;
+              EOF
+            '';
+
+            serviceConfig = {
+              User = pgsql.superUser;
+              Type = "oneshot";
+              RemainAfterExit = true;
+            };
+          };
+      };
+  };
+
+  testScript = ''
+    start_all()
+
+    server.wait_for_unit("chirpstack.service")
+
+    server.wait_for_open_port(8080)
+
+    with subtest("Check health endpoint"):
+      server.succeed("curl --silent --fail http://localhost:8081/health")
+
+    with subtest("Check Web interface"):
+      out = server.succeed("curl --silent http://localhost:8080")
+      assert "ChirpStack LoRaWAN&reg; Network-Server" in out
+  '';
+}
diff --git a/pkgs/by-name/ch/chirpstack/package.nix b/pkgs/by-name/ch/chirpstack/package.nix
index 6180d9b1ad96..e8aaf992bd5a 100644
--- a/pkgs/by-name/ch/chirpstack/package.nix
+++ b/pkgs/by-name/ch/chirpstack/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  nixosTests,
   yarnConfigHook,
   yarnBuildHook,
   fetchYarnDeps,
@@ -248,7 +249,12 @@ rustPlatform.buildRustPackage {
     "--skip test::test_integration"
   ];
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    updateScript = nix-update-script { };
+    tests = {
+      inherit (nixosTests) chirpstack;
+    };
+  };
 
   meta = with lib; {
     description = "LoRaWAN Network Server";
