From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixosTests.scx: init
Date: Sat, 26 Apr 2025 08:43:59 +0000
Message-ID: <401972.patch.76f38569829c@nixpkgs.nixlore.dev>
In-Reply-To: <401972@nixpkgs.nixlore.dev>
References: <401972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401972/commits/76f38569829c3106fd65603d9e65faf83e53a24e
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: John Titor <50095635+JohnRTitor@users.noreply.github.com>
---
 nixos/tests/all-tests.nix   |  3 +++
 nixos/tests/scx/common.nix  | 26 ++++++++++++++++++++++++++
 nixos/tests/scx/default.nix | 30 ++++++++++++++++++++++++++++++
 3 files changed, 59 insertions(+)
 create mode 100644 nixos/tests/scx/common.nix
 create mode 100644 nixos/tests/scx/default.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index e57f2a1ed0d5..48bbefcad544 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1189,6 +1189,9 @@ in
   schleuder = handleTest ./schleuder.nix { };
   scion-freestanding-deployment = handleTest ./scion/freestanding-deployment { };
   scrutiny = runTest ./scrutiny.nix;
+  scx = import ./scx/default.nix {
+    inherit runTest;
+  };
   sddm = handleTest ./sddm.nix { };
   sdl3 = handleTest ./sdl3.nix { };
   seafile = handleTest ./seafile.nix { };
diff --git a/nixos/tests/scx/common.nix b/nixos/tests/scx/common.nix
new file mode 100644
index 000000000000..084da75e8383
--- /dev/null
+++ b/nixos/tests/scx/common.nix
@@ -0,0 +1,26 @@
+{
+  pkgs,
+  schedulerName,
+  ...
+}:
+
+{
+  name = "${schedulerName}";
+  meta = {
+    inherit (pkgs.scx.full.meta) maintainers;
+  };
+
+  nodes.machine = {
+    boot.kernelPackages = pkgs.linuxPackages_latest;
+
+    services.scx = {
+      enable = true;
+      scheduler = "${schedulerName}";
+    };
+  };
+
+  testScript = ''
+    machine.wait_for_unit("scx.service")
+    machine.succeed("ps -U root -u root u | grep ${schedulerName}")
+  '';
+}
diff --git a/nixos/tests/scx/default.nix b/nixos/tests/scx/default.nix
new file mode 100644
index 000000000000..6a53858c548b
--- /dev/null
+++ b/nixos/tests/scx/default.nix
@@ -0,0 +1,30 @@
+{
+  runTest,
+}:
+
+{
+  bpfland = runTest {
+    imports = [ ./common.nix ];
+    _module.args.schedulerName = "scx_bpfland";
+  };
+  central = runTest {
+    imports = [ ./common.nix ];
+    _module.args.schedulerName = "scx_central";
+  };
+  lavd = runTest {
+    imports = [ ./common.nix ];
+    _module.args.schedulerName = "scx_lavd";
+  };
+  rlfifo = runTest {
+    imports = [ ./common.nix ];
+    _module.args.schedulerName = "scx_rlfifo";
+  };
+  rustland = runTest {
+    imports = [ ./common.nix ];
+    _module.args.schedulerName = "scx_rustland";
+  };
+  rusty = runTest {
+    imports = [ ./common.nix ];
+    _module.args.schedulerName = "scx_rusty";
+  };
+}
