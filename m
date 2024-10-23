From: "t4ccer" <t4ccer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] pds: add NixOS test
Date: Wed, 23 Oct 2024 05:59:48 +0000
Message-ID: <350645.patch.6d0241ebb0d9@nixpkgs.nixlore.dev>
In-Reply-To: <350645@nixpkgs.nixlore.dev>
References: <350645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350645/commits/6d0241ebb0d98e9562554b66be10c893fb269bfb
X-GitHub-Login: t4ccer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix       |  1 +
 nixos/tests/pds.nix             | 29 +++++++++++++++++++++++++++++
 pkgs/by-name/pd/pds/package.nix |  5 +++++
 3 files changed, 35 insertions(+)
 create mode 100644 nixos/tests/pds.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index dd117cca93b8..5b11b5e55903 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -806,6 +806,7 @@ in {
   parsedmarc = handleTest ./parsedmarc {};
   password-option-override-ordering = handleTest ./password-option-override-ordering.nix {};
   pdns-recursor = handleTest ./pdns-recursor.nix {};
+  pds = handleTest ./pds.nix {};
   peerflix = handleTest ./peerflix.nix {};
   peering-manager = handleTest ./web-apps/peering-manager.nix {};
   peertube = handleTestOn ["x86_64-linux"] ./web-apps/peertube.nix {};
diff --git a/nixos/tests/pds.nix b/nixos/tests/pds.nix
new file mode 100644
index 000000000000..4c4ab2a64326
--- /dev/null
+++ b/nixos/tests/pds.nix
@@ -0,0 +1,29 @@
+import ./make-test-python.nix (
+  { lib, ... }:
+  {
+    name = "PDS";
+
+    nodes.machine = {
+      services.pds = {
+        enable = true;
+        settings = {
+          PDS_PORT = 3000;
+          PDS_HOSTNAME = "example.com";
+
+          # Snake oil testing credentials
+          PDS_JWT_SECRET = "7b93fee53be046bf59c27a32a0fb2069";
+          PDS_ADMIN_PASSWORD = "3a4077bc0d5f04eca945ef0509f7e809";
+          PDS_PLC_ROTATION_KEY_K256_PRIVATE_KEY_HEX = "ae4f5028d04c833ba630f29debd5ff80b7700e43e9f4bf70f729a88cd6a6ce35";
+        };
+      };
+    };
+
+    testScript = ''
+      machine.wait_for_unit("pds.service")
+      machine.wait_for_open_port(3000)
+      machine.succeed("curl --fail http://localhost:3000")
+    '';
+
+    meta.maintainers = with lib.maintainers; [ t4ccer ];
+  }
+)
diff --git a/pkgs/by-name/pd/pds/package.nix b/pkgs/by-name/pd/pds/package.nix
index 8f6fbdf29c73..4dbe0e355763 100644
--- a/pkgs/by-name/pd/pds/package.nix
+++ b/pkgs/by-name/pd/pds/package.nix
@@ -9,6 +9,7 @@
   nodejs,
   vips,
   pkg-config,
+  nixosTests,
   lib,
 }:
 
@@ -78,6 +79,10 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  passthru.tests = {
+    inherit (nixosTests) pds;
+  };
+
   meta = {
     description = "Bluesky Personal Data Server (PDS)";
     homepage = "https://github.com/bluesky-social/pds";
