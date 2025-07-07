From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/testing: Add test.onVMHost
Date: Mon, 07 Jul 2025 18:02:59 +0000
Message-ID: <423276.patch.92aee6bd0719@nixpkgs.nixlore.dev>
In-Reply-To: <423276@nixpkgs.nixlore.dev>
References: <423276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423276/commits/92aee6bd0719610ca967cef97ced152fcc7a84ab
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/testing/alternate-vm-host.nix | 36 +++++++++++++++++++++++++
 nixos/lib/testing/default.nix           |  1 +
 2 files changed, 37 insertions(+)
 create mode 100644 nixos/lib/testing/alternate-vm-host.nix

diff --git a/nixos/lib/testing/alternate-vm-host.nix b/nixos/lib/testing/alternate-vm-host.nix
new file mode 100644
index 000000000000..0711afb93426
--- /dev/null
+++ b/nixos/lib/testing/alternate-vm-host.nix
@@ -0,0 +1,36 @@
+{
+  extendModules,
+  hostPkgs,
+  lib,
+  ...
+}:
+let
+  # `meta.platforms` is not dependent on Nixpkgs configuration, so this should
+  # be constant (which is a stronger guarantee than we even need fwiw)
+  qemuPlatforms = hostPkgs.qemu.meta.platforms;
+
+  systemToPkgs =
+    system:
+    # This should instead be taken from a place where it's memoized,
+    # e.g. the flake (if this is consumed via the flake), or a file that
+    # contains something like `legacyPackages` as its only contents.
+    # That way we don't evaluate a new Nixpkgs for every test, when multiple
+    # tests are requested in the same Nix evaluation process.
+    import ../../../pkgs/top-level/default.nix {
+      localSystem = system;
+    };
+
+  useVMPlatform =
+    system:
+    let
+      hostPkgs = systemToPkgs system;
+      configuration = extendModules {
+        specialArgs = { inherit hostPkgs; };
+      };
+    in
+    configuration.config.test;
+
+in
+{
+  config.passthru.onVMHost = lib.genAttrs qemuPlatforms useVMPlatform;
+}
diff --git a/nixos/lib/testing/default.nix b/nixos/lib/testing/default.nix
index 7fdd454c22b8..571538c7743b 100644
--- a/nixos/lib/testing/default.nix
+++ b/nixos/lib/testing/default.nix
@@ -18,6 +18,7 @@ let
     )).config.result;
 
   testModules = [
+    ./alternate-vm-host.nix
     ./call-test.nix
     ./driver.nix
     ./interactive.nix
