From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixosTests.scx: migrate to a specialisation based setup
Date: Sat, 26 Apr 2025 08:44:01 +0000
Message-ID: <401972.patch.e8f239054819@nixpkgs.nixlore.dev>
In-Reply-To: <401972@nixpkgs.nixlore.dev>
References: <401972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401972/commits/e8f23905481939c09c7136721ed7b297427d0a20
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now building nixosTests.scx builds all the tests.

Co-authored-by: Gliczy <129636582+Gliczy@users.noreply.github.com>
Signed-off-by: John Titor <50095635+JohnRTitor@users.noreply.github.com>
---
 nixos/tests/all-tests.nix               |  4 +-
 nixos/tests/scx/common.nix              | 26 -----------
 nixos/tests/scx/default.nix             | 62 +++++++++++++++----------
 pkgs/os-specific/linux/scx/scx_full.nix |  2 +-
 4 files changed, 39 insertions(+), 55 deletions(-)
 delete mode 100644 nixos/tests/scx/common.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 48bbefcad544..2fd4edfd641d 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1189,9 +1189,7 @@ in
   schleuder = handleTest ./schleuder.nix { };
   scion-freestanding-deployment = handleTest ./scion/freestanding-deployment { };
   scrutiny = runTest ./scrutiny.nix;
-  scx = import ./scx/default.nix {
-    inherit runTest;
-  };
+  scx = runTest ./scx/default.nix;
   sddm = handleTest ./sddm.nix { };
   sdl3 = handleTest ./sdl3.nix { };
   seafile = handleTest ./seafile.nix { };
diff --git a/nixos/tests/scx/common.nix b/nixos/tests/scx/common.nix
deleted file mode 100644
index 084da75e8383..000000000000
--- a/nixos/tests/scx/common.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{
-  pkgs,
-  schedulerName,
-  ...
-}:
-
-{
-  name = "${schedulerName}";
-  meta = {
-    inherit (pkgs.scx.full.meta) maintainers;
-  };
-
-  nodes.machine = {
-    boot.kernelPackages = pkgs.linuxPackages_latest;
-
-    services.scx = {
-      enable = true;
-      scheduler = "${schedulerName}";
-    };
-  };
-
-  testScript = ''
-    machine.wait_for_unit("scx.service")
-    machine.succeed("ps -U root -u root u | grep ${schedulerName}")
-  '';
-}
diff --git a/nixos/tests/scx/default.nix b/nixos/tests/scx/default.nix
index 6a53858c548b..67627d0ed3e3 100644
--- a/nixos/tests/scx/default.nix
+++ b/nixos/tests/scx/default.nix
@@ -1,30 +1,42 @@
-{
-  runTest,
-}:
+{ pkgs, ... }:
 
 {
-  bpfland = runTest {
-    imports = [ ./common.nix ];
-    _module.args.schedulerName = "scx_bpfland";
-  };
-  central = runTest {
-    imports = [ ./common.nix ];
-    _module.args.schedulerName = "scx_central";
-  };
-  lavd = runTest {
-    imports = [ ./common.nix ];
-    _module.args.schedulerName = "scx_lavd";
-  };
-  rlfifo = runTest {
-    imports = [ ./common.nix ];
-    _module.args.schedulerName = "scx_rlfifo";
-  };
-  rustland = runTest {
-    imports = [ ./common.nix ];
-    _module.args.schedulerName = "scx_rustland";
+  name = "scx_full";
+  meta = {
+    inherit (pkgs.scx.full.meta) maintainers;
   };
-  rusty = runTest {
-    imports = [ ./common.nix ];
-    _module.args.schedulerName = "scx_rusty";
+
+  nodes.machine = {
+    boot.kernelPackages = pkgs.linuxPackages_latest;
+    services.scx.enable = true;
+
+    specialisation = {
+      bpfland.configuration.services.scx.scheduler = "scx_bpfland";
+      central.configuration.services.scx.scheduler = "scx_central";
+      lavd.configuration.services.scx.scheduler = "scx_lavd";
+      rlfifo.configuration.services.scx.scheduler = "scx_rlfifo";
+      rustland.configuration.services.scx.scheduler = "scx_rustland";
+      rusty.configuration.services.scx.scheduler = "scx_rusty";
+    };
   };
+
+  testScript = ''
+    specialisation = [
+      "bpfland",
+      "central",
+      "lavd",
+      "rlfifo",
+      "rustland",
+      "rusty"
+    ]
+
+    def activate_specialisation(name: str):
+      machine.succeed(f"/run/booted-system/specialisation/{name}/bin/switch-to-configuration test >&2")
+
+    for sched in specialisation:
+      with subtest(f"{sched}"):
+        activate_specialisation(sched)
+        machine.succeed("systemctl restart scx.service")
+        machine.succeed(f"ps -U root -u root u | grep scx_{sched}")
+  '';
 }
diff --git a/pkgs/os-specific/linux/scx/scx_full.nix b/pkgs/os-specific/linux/scx/scx_full.nix
index d2d997b3e606..ea1d9ad7b23e 100644
--- a/pkgs/os-specific/linux/scx/scx_full.nix
+++ b/pkgs/os-specific/linux/scx/scx_full.nix
@@ -13,7 +13,7 @@ scx.cscheds.overrideAttrs (oldAttrs: {
       cp ${scx.rustscheds}/bin/* ${placeholder "bin"}/bin/
     '';
 
-  passthru.tests = nixosTests.scx;
+  passthru.tests.basic = nixosTests.scx;
 
   passthru.updateScript.command = ./update.sh;
 
