From: "oluceps" <i@oluceps.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/juicity: add test
Date: Mon, 18 Mar 2024 18:20:41 +0000
Message-ID: <296972.patch.3880943fef98@nixpkgs.nixlore.dev>
In-Reply-To: <296972@nixpkgs.nixlore.dev>
References: <296972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296972/commits/3880943fef9829b543c64f58d30f23f65763117b
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Arne Keller <2012gdwu+github@posteo.de>
---
 nixos/tests/all-tests.nix           |  1 +
 nixos/tests/juicity.nix             | 46 +++++++++++++++++++++++++++++
 pkgs/by-name/ju/juicity/package.nix | 16 ++++++++--
 3 files changed, 60 insertions(+), 3 deletions(-)
 create mode 100644 nixos/tests/juicity.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 1288955272aa..16365caf2b7f 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -492,6 +492,7 @@ in {
   jitsi-meet = handleTest ./jitsi-meet.nix {};
   jool = import ./jool.nix { inherit pkgs runTest; };
   jotta-cli = handleTest ./jotta-cli.nix {};
+  juicity = handleTest ./juicity.nix {};
   k3s = handleTest ./k3s {};
   kafka = handleTest ./kafka.nix {};
   kanidm = handleTest ./kanidm.nix {};
diff --git a/nixos/tests/juicity.nix b/nixos/tests/juicity.nix
new file mode 100644
index 000000000000..2c0fca905c3f
--- /dev/null
+++ b/nixos/tests/juicity.nix
@@ -0,0 +1,46 @@
+import ./make-test-python.nix (
+  { lib, ... }:
+  {
+
+    name = "juicity";
+
+    meta = {
+      maintainers = with lib.maintainers; [ oluceps ];
+    };
+
+    nodes.machine =
+      { pkgs, ... }:
+      {
+        services.juicity.instances = {
+          test = {
+            enable = true;
+            serve = true;
+            credentials = [
+              "cert:${./nginx-proxyprotocol/_.test.nix.cert.pem}"
+              "key:${./nginx-proxyprotocol/_.test.nix.key.pem}"
+            ];
+            configFile = toString (
+              pkgs.writeText "config.json" ''
+                {
+                  "listen": ":23180",
+                  "users": {
+                    "1846d4df-89b5-413d-b0e9-ee275a433eba": "test"
+                  },
+
+                  "certificate": "/run/credentials/juicity-test.service/cert",
+                  "private_key": "/run/credentials/juicity-test.service/key",
+                  "congestion_control": "bbr",
+                  "log_level": "info"
+                }
+              ''
+            );
+          };
+        };
+      };
+
+    testScript = ''
+      machine.wait_for_unit("juicity-test.service")
+    '';
+
+  }
+)
diff --git a/pkgs/by-name/ju/juicity/package.nix b/pkgs/by-name/ju/juicity/package.nix
index 84eb2ac006a9..39cfb124118d 100644
--- a/pkgs/by-name/ju/juicity/package.nix
+++ b/pkgs/by-name/ju/juicity/package.nix
@@ -1,6 +1,9 @@
-{ lib
-, fetchFromGitHub
-, buildGoModule
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+  nix-update-script,
+  nixosTests,
 }:
 buildGoModule rec {
   pname = "juicity";
@@ -37,6 +40,13 @@ buildGoModule rec {
       --replace /usr/bin/juicity-client $out/bin/juicity-client
   '';
 
+  passthru = {
+    updateScript = nix-update-script { };
+    tests = {
+      inherit (nixosTests) juicity;
+    };
+  };
+
   meta = with lib; {
     homepage = "https://github.com/juicity/juicity";
     description = "Quic-based proxy protocol";
