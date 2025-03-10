From: "oluceps" <secinia@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ecc: add test
Date: Mon, 10 Mar 2025 16:59:04 +0000
Message-ID: <388749.patch.6fb23c7331a5@nixpkgs.nixlore.dev>
In-Reply-To: <388749@nixpkgs.nixlore.dev>
References: <388749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388749/commits/6fb23c7331a5a560e7f5c136140187b64da07238
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: nikitax44 <49244351+nikitax44@users.noreply.github.com>
---
 nixos/tests/all-tests.nix       |  1 +
 nixos/tests/ecc.nix             | 25 +++++++++++++++++++++++++
 pkgs/by-name/ec/ecc/package.nix |  3 +++
 3 files changed, 29 insertions(+)
 create mode 100644 nixos/tests/ecc.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 87d07c0b0f23..cae54b983448 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -341,6 +341,7 @@ in {
   early-mount-options = handleTest ./early-mount-options.nix {};
   ec2-config = (handleTestOn ["x86_64-linux"] ./ec2.nix {}).boot-ec2-config or {};
   ec2-nixops = (handleTestOn ["x86_64-linux"] ./ec2.nix {}).boot-ec2-nixops or {};
+  ecc = handleTest ./ecc.nix {};
   echoip = handleTest ./echoip.nix {};
   ecryptfs = handleTest ./ecryptfs.nix {};
   fscrypt = handleTest ./fscrypt.nix {};
diff --git a/nixos/tests/ecc.nix b/nixos/tests/ecc.nix
new file mode 100644
index 000000000000..25a00575df6b
--- /dev/null
+++ b/nixos/tests/ecc.nix
@@ -0,0 +1,25 @@
+import ./make-test-python.nix (
+  { pkgs, lib, ... }:
+
+  let
+    # Well, we _can_ cross-compile from Linux :)
+    compileResult = pkgs.runCommand "empty.bpf.o" { } ''
+      touch empty.bpf.c
+      ${pkgs.ecc}/bin/ecc-rs empty.bpf.c
+      cp empty.bpf.o $out
+    '';
+  in
+  {
+    name = "ecc-rs";
+
+    meta.maintainers = with lib.maintainers; [ oluceps ];
+
+    nodes.machine = { };
+
+    testScript = ''
+      start_all()
+      machine.succeed("cat ${compileResult} >out")
+      machine.succeed("shutdown")
+    '';
+  }
+)
diff --git a/pkgs/by-name/ec/ecc/package.nix b/pkgs/by-name/ec/ecc/package.nix
index 36a437b58720..d4b2c1e520fb 100644
--- a/pkgs/by-name/ec/ecc/package.nix
+++ b/pkgs/by-name/ec/ecc/package.nix
@@ -8,6 +8,7 @@
   zlib,
   gnused,
   bash,
+  nixosTests,
 }:
 let
   inherit (rustPackages.rustc) llvmPackages;
@@ -127,6 +128,8 @@ rustPlatform.buildRustPackage rec {
       }
   '';
 
+  passthru.tests = { inherit (nixosTests) ecc; };
+
   meta = with lib; {
     homepage = "https://eunomia.dev";
     description = "EBPF compile toolchain for eunomia-bpf";
