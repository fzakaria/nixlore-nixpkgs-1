From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] incus: fix CSM support
Date: Tue, 17 Dec 2024 04:06:07 +0000
Message-ID: <365778.patch.6cd3dd3c64ac@nixpkgs.nixlore.dev>
In-Reply-To: <365778@nixpkgs.nixlore.dev>
References: <365778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365778/commits/6cd3dd3c64ac3e2ea0b575769e4235e193fec8f2
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/incus.nix |  4 ++++
 nixos/tests/incus/incus-tests.nix      | 14 ++++++++++++--
 2 files changed, 16 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/virtualisation/incus.nix b/nixos/modules/virtualisation/incus.nix
index aa2102f49f0d..4292662a9152 100644
--- a/nixos/modules/virtualisation/incus.nix
+++ b/nixos/modules/virtualisation/incus.nix
@@ -108,6 +108,10 @@ let
       name = "OVMF_VARS.4MB.ms.fd";
       path = "${pkgs.OVMFFull.fd}/FV/${ovmf-prefix}_VARS.fd";
     }
+    {
+      name = "seabios.bin";
+      path = "${pkgs.seabios-qemu}/share/seabios/bios.bin";
+    }
   ];
 
   environment = lib.mkMerge [
diff --git a/nixos/tests/incus/incus-tests.nix b/nixos/tests/incus/incus-tests.nix
index e4a5f0d0a079..fb4599058225 100644
--- a/nixos/tests/incus/incus-tests.nix
+++ b/nixos/tests/incus/incus-tests.nix
@@ -307,7 +307,7 @@ import ../make-test-python.nix (
         ) "" initVariants
       )
       + lib.optionalString canTestVm (
-        lib.foldl (
+        (lib.foldl (
           acc: variant:
           acc
           # python
@@ -362,7 +362,17 @@ import ../make-test-python.nix (
 
             cleanup()
           ''
-        ) "" initVariants
+        ) "" initVariants)
+        +
+          # python
+          ''
+            with subtest("Can launch CSM virtual machine"):
+                machine.succeed("incus init csm --vm --empty -c security.csm=true -c security.secureboot=false")
+                machine.succeed("incus start csm")
+
+
+            cleanup()
+          ''
       )
       +
         lib.optionalString featureUser # python
