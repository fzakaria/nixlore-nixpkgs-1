From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] nixos/tests/systemtap: init smoke test
Date: Tue, 26 Dec 2023 03:49:48 +0000
Message-ID: <276840.patch.f6f2fe880e68@nixpkgs.nixlore.dev>
In-Reply-To: <276840@nixpkgs.nixlore.dev>
References: <276840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276840/commits/f6f2fe880e68f6aa2ba9f4006341d7c7d1c7dc2a
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix |  1 +
 nixos/tests/systemtap.nix | 60 +++++++++++++++++++++++++++++++++++++++
 2 files changed, 61 insertions(+)
 create mode 100644 nixos/tests/systemtap.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index dbfecc90fd60..edb2c44bdf12 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -856,6 +856,7 @@ in {
   systemd-misc = handleTest ./systemd-misc.nix {};
   systemd-userdbd = handleTest ./systemd-userdbd.nix {};
   systemd-homed = handleTest ./systemd-homed.nix {};
+  systemtap = handleTest ./systemtap.nix {};
   tandoor-recipes = handleTest ./tandoor-recipes.nix {};
   tang = handleTest ./tang.nix {};
   taskserver = handleTest ./taskserver.nix {};
diff --git a/nixos/tests/systemtap.nix b/nixos/tests/systemtap.nix
new file mode 100644
index 000000000000..f9ac630c3e8a
--- /dev/null
+++ b/nixos/tests/systemtap.nix
@@ -0,0 +1,60 @@
+{ system ? builtins.currentSystem
+, config ? { }
+, pkgs ? import ../.. { inherit system config; }
+}@args:
+
+with pkgs.lib;
+
+let
+  testsForLinuxPackages = linuxPackages: (import ./make-test-python.nix ({ pkgs, ... }: {
+    name = "kernel-${linuxPackages.kernel.version}";
+    meta = with pkgs.lib.maintainers; {
+      maintainers = [ bendlas ];
+    };
+
+    nodes.machine = { ... }:
+      {
+        boot.kernelPackages = linuxPackages;
+        programs.systemtap.enable = true;
+      };
+
+    testScript =
+      ''
+        print("SYSTEMTAP TESTS for ${linuxPackages.kernel.modDirVersion}")
+        machine.succeed("stap ${pkgs.writeText "test.stp" ''
+          probe begin {
+            println("hello world\n")
+            exit()
+          }
+        ''}")
+      '';
+  }) args);
+  kernels = {
+    inherit (pkgs.linuxKernel.vanillaPackages)
+      linux_6_1;
+  };
+  # kernels = pkgs.linuxKernel.vanillaPackages // {
+  #   inherit (pkgs.linuxKernel.packages)
+  #     linux_4_19_hardened
+  #     linux_5_4_hardened
+  #     linux_5_10_hardened
+  #     linux_5_15_hardened
+  #     linux_6_1_hardened
+  #     linux_6_5_hardened
+  #     linux_6_6_hardened
+  #     linux_rt_5_4
+  #     linux_rt_5_10
+  #     linux_rt_5_15
+  #     linux_rt_6_1
+  #     linux_libre
+
+  #     linux_testing;
+  # };
+
+in mapAttrs (_: lP: testsForLinuxPackages lP) kernels // {
+  passthru = {
+    inherit testsForLinuxPackages;
+
+    testsForKernel = kernel: testsForLinuxPackages (pkgs.linuxPackagesFor kernel);
+  };
+}
