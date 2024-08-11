From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/kanata: test enabling kanata using nixos-rebuild switch
Date: Sun, 11 Aug 2024 17:14:36 +0000
Message-ID: <333955.patch.1d1ce5b7da7b@nixpkgs.nixlore.dev>
In-Reply-To: <333955@nixpkgs.nixlore.dev>
References: <333955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333955/commits/1d1ce5b7da7b082010e6f1b7fa026d3c9a1c87b4
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a minimal reproducible example for https://github.com/NixOS/nixpkgs/issues/317282.
---
 nixos/tests/all-tests.nix            |  1 +
 nixos/tests/kanata.nix               | 36 ++++++++++++++++++++++++++++
 pkgs/tools/system/kanata/default.nix |  4 ++++
 3 files changed, 41 insertions(+)
 create mode 100644 nixos/tests/kanata.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 5c12507a05f7..3899a7ed76e0 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -483,6 +483,7 @@ in {
   jotta-cli = handleTest ./jotta-cli.nix {};
   k3s = handleTest ./k3s {};
   kafka = handleTest ./kafka.nix {};
+  kanata = runTest ./kanata.nix;
   kanidm = handleTest ./kanidm.nix {};
   karma = handleTest ./karma.nix {};
   kavita = handleTest ./kavita.nix {};
diff --git a/nixos/tests/kanata.nix b/nixos/tests/kanata.nix
new file mode 100644
index 000000000000..42cfb9527bdd
--- /dev/null
+++ b/nixos/tests/kanata.nix
@@ -0,0 +1,36 @@
+{ lib, ... }:
+
+{
+  name = "kanata";
+
+  meta = {
+    maintainers = with lib.maintainers; [ linj ];
+  };
+
+  nodes = {
+    machine = {
+      specialisation.withKanata.configuration = {
+        services.kanata = {
+          enable = true;
+          keyboards.all = {
+            config = ''
+              ;; map 1 to 2
+              (defsrc 1)
+              (deflayer default-layer 2)
+            '';
+          };
+        };
+      };
+    };
+  };
+
+  testScript = ''
+    machine.wait_for_unit("default.target")
+
+    # a minimal reproducible example for https://github.com/NixOS/nixpkgs/issues/317282 which is caused by
+    # https://github.com/NixOS/nixpkgs/issues/334017
+    with subtest("enabling kanata at runtime, i.e., nixos-rebuild switch"):
+      machine.succeed("/run/current-system/specialisation/withKanata/bin/switch-to-configuration switch")
+      machine.wait_for_unit("kanata-all.service")
+  '';
+}
diff --git a/pkgs/tools/system/kanata/default.nix b/pkgs/tools/system/kanata/default.nix
index 682158af76ca..25f7d52ff546 100644
--- a/pkgs/tools/system/kanata/default.nix
+++ b/pkgs/tools/system/kanata/default.nix
@@ -6,6 +6,7 @@
 , jq
 , moreutils
 , nix-update-script
+, nixosTests
 , withCmd ? false
 }:
 
@@ -53,6 +54,9 @@ rustPlatform.buildRustPackage rec {
 
   passthru = {
     updateScript = nix-update-script { };
+    tests = {
+      nixos = nixosTests.kanata;
+    };
   };
 
   meta = with lib; {
