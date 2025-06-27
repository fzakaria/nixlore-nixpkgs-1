From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixosTests.corteza: init
Date: Fri, 27 Jun 2025 05:13:15 +0000
Message-ID: <420428.patch.354d9d798638@nixpkgs.nixlore.dev>
In-Reply-To: <420428@nixpkgs.nixlore.dev>
References: <420428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420428/commits/354d9d7986387d6ef8b91777f54b746eed9c49a7
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix           |  1 +
 nixos/tests/corteza.nix             | 23 +++++++++++++++++++++++
 pkgs/by-name/co/corteza/package.nix |  2 ++
 3 files changed, 26 insertions(+)
 create mode 100644 nixos/tests/corteza.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index b92e76ed60af..d11e03391d94 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -347,6 +347,7 @@ in
   containers-unified-hierarchy = runTest ./containers-unified-hierarchy.nix;
   convos = runTest ./convos.nix;
   corerad = handleTest ./corerad.nix { };
+  corteza = runTest ./corteza.nix;
   cosmic = runTest {
     imports = [ ./cosmic.nix ];
     _module.args.testName = "cosmic";
diff --git a/nixos/tests/corteza.nix b/nixos/tests/corteza.nix
new file mode 100644
index 000000000000..514bb5339fc8
--- /dev/null
+++ b/nixos/tests/corteza.nix
@@ -0,0 +1,23 @@
+{ lib, ... }:
+let
+  port = 8080;
+in
+{
+  name = "corteza";
+  meta.maintainers = [ lib.teams.ngi.members ];
+
+  nodes.machine = {
+    services.corteza = {
+      enable = true;
+      inherit port;
+    };
+  };
+
+  testScript = ''
+    machine.start()
+
+    machine.wait_for_unit("default.target")
+
+    machine.wait_until_succeeds("curl http://localhost:${toString port}/auth/login | grep button-login")
+  '';
+}
diff --git a/pkgs/by-name/co/corteza/package.nix b/pkgs/by-name/co/corteza/package.nix
index e99ec15c81f6..612a3769b835 100644
--- a/pkgs/by-name/co/corteza/package.nix
+++ b/pkgs/by-name/co/corteza/package.nix
@@ -5,6 +5,7 @@
   callPackage,
   fetchFromGitHub,
   lib,
+  nixosTests,
   stdenvNoCC,
 }:
 
@@ -161,6 +162,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   passthru = {
     srcs = { inherit corteza-server corteza-webapp; };
+    tests = { inherit (nixosTests) corteza; };
   };
 
   inherit (corteza-server) meta;
