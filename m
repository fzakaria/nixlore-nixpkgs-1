From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] nixos/meta: Dogfood meta.tests
Date: Wed, 04 Jun 2025 12:55:53 +0000
Message-ID: <413892.patch.a3c1ac6af039@nixpkgs.nixlore.dev>
In-Reply-To: <413892@nixpkgs.nixlore.dev>
References: <413892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413892/commits/a3c1ac6af03918b600ba04b7d1d1923879234145
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/misc/meta.nix       |  6 ++++-
 nixos/modules/misc/meta/tests.nix | 41 +++++++++++++++++++++++++++++++
 nixos/tests/all-tests.nix         |  6 +++++
 3 files changed, 52 insertions(+), 1 deletion(-)
 create mode 100644 nixos/modules/misc/meta/tests.nix

diff --git a/nixos/modules/misc/meta.nix b/nixos/modules/misc/meta.nix
index 6499b05ac4c4..bce535e1cccd 100644
--- a/nixos/modules/misc/meta.nix
+++ b/nixos/modules/misc/meta.nix
@@ -192,7 +192,11 @@ in
 
   config.meta = {
     # Make the option value valid even if not loaded into e.g. a NixOS with real definitions.
-    tests = _: { };
+    tests =
+      { nixosTests }:
+      {
+        inherit (nixosTests) meta;
+      };
   };
 
   meta.maintainers = [
diff --git a/nixos/modules/misc/meta/tests.nix b/nixos/modules/misc/meta/tests.nix
new file mode 100644
index 000000000000..7fdeff4f5b62
--- /dev/null
+++ b/nixos/modules/misc/meta/tests.nix
@@ -0,0 +1,41 @@
+{ lib, evalMinimalConfig, ... }:
+
+rec {
+  exampleModule1 = {
+    _file = "/tests/example.nix";
+    meta.tests =
+      { nixosTests }:
+      {
+        qux = nixosTests.foo;
+      };
+  };
+
+  exampleA = evalMinimalConfig {
+    imports = [
+      {
+        _module.args.pkgs = {
+          nixosTests = nixosTestsA;
+        };
+      }
+      ../meta.nix
+      exampleModule1
+    ];
+  };
+  nixosTestsA = {
+    foo = lib.recurseIntoAttrs {
+      bar = "Dummy nixosTestsA.foo.bar";
+    };
+  };
+  testsA = exampleA.config.meta.tests;
+
+  evalTests =
+    ok:
+    assert
+      exampleA.config.meta.tests.byModulePath."/tests/example.nix" == {
+        qux = lib.recurseIntoAttrs {
+          bar = "Dummy nixosTestsA.foo.bar";
+        };
+      };
+    ok;
+
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index d370a4180286..37b42617bd12 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1,6 +1,7 @@
 {
   system,
   pkgs,
+  lib ? pkgs.lib,
 
   # Projects the test configuration into a the desired value; usually
   # the test runner: `config: config.test`.
@@ -141,6 +142,8 @@ let
       node.pkgs = pkgs.pkgsLinux;
     };
 
+  inherit (pkgs) emptyFile;
+
 in
 {
 
@@ -856,6 +859,9 @@ in
   meilisearch = runTest ./meilisearch.nix;
   memcached = runTest ./memcached.nix;
   merecat = runTest ./merecat.nix;
+  meta =
+    (import ../modules/misc/meta/tests.nix { inherit lib evalMinimalConfig; }).evalTests
+      emptyFile;
   metabase = runTest ./metabase.nix;
   mihomo = runTest ./mihomo.nix;
   mindustry = runTest ./mindustry.nix;
