From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixosTests.catnap: init
Date: Sat, 24 May 2025 17:19:35 +0000
Message-ID: <410591.patch.09761b224df1@nixpkgs.nixlore.dev>
In-Reply-To: <410591@nixpkgs.nixlore.dev>
References: <410591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410591/commits/09761b224df1527dd2ee76772edf3dca50558431
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 nixos/tests/all-tests.nix |  1 +
 nixos/tests/catnap.nix    | 14 ++++++++++++++
 2 files changed, 15 insertions(+)
 create mode 100644 nixos/tests/catnap.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 76c5ae0e6fc3..06fa51df9d65 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -403,6 +403,7 @@ in
     imports = [ ./cassandra.nix ];
     _module.args.getPackage = pkgs: pkgs.cassandra;
   };
+  catnap = runTest ./catnap.nix;
   centrifugo = runTest ./centrifugo.nix;
   ceph-multi-node-bluestore = runTestOn [ "aarch64-linux" "x86_64-linux" ] (
     import ./ceph-multi-node-bluestore.nix { }
diff --git a/nixos/tests/catnap.nix b/nixos/tests/catnap.nix
new file mode 100644
index 000000000000..e6b04571e4ea
--- /dev/null
+++ b/nixos/tests/catnap.nix
@@ -0,0 +1,14 @@
+{ lib, pkgs, ... }:
+{
+  name = "catnap";
+  meta.maintainers = with lib.maintainers; [ phanirithvij ];
+  nodes.machine = {
+    virtualisation.memorySize = 512;
+    environment.systemPackages = with pkgs; [ catnap ];
+  };
+  testScript = ''
+    machine.wait_for_unit("multi-user.target")
+    machine.succeed("catnap")
+    machine.succeed("${pkgs.catnap.testsout}/scripts/test-commandline-args.sh")
+  '';
+}
