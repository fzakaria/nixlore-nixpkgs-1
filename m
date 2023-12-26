From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] nixos/tests/systemtap: test on a few more kernels
Date: Tue, 26 Dec 2023 03:49:52 +0000
Message-ID: <276840.patch.008f40880ebc@nixpkgs.nixlore.dev>
In-Reply-To: <276840@nixpkgs.nixlore.dev>
References: <276840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276840/commits/008f40880ebc776468d2d6f17cb43856d8fa24b5
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/systemtap.nix | 26 ++++++++------------------
 1 file changed, 8 insertions(+), 18 deletions(-)

diff --git a/nixos/tests/systemtap.nix b/nixos/tests/systemtap.nix
index 3475801d12a5..c68fae5e9087 100644
--- a/nixos/tests/systemtap.nix
+++ b/nixos/tests/systemtap.nix
@@ -35,27 +35,17 @@ let
             assert "println works\n" == output, "println works\n != " + output
       '';
   }) args);
+
+  ## TODO shared infra with ../kernel-generic.nix
   kernels = {
     inherit (pkgs.linuxKernel.vanillaPackages)
-      linux_6_1;
+      linux_6_1 linux_6_6
+    ;
+    inherit (pkgs.linuxKernel.packages)
+      linux_rt_6_1 linux_6_1_hardened
+      linux_libre linux_testing
+    ;
   };
-  # kernels = pkgs.linuxKernel.vanillaPackages // {
-  #   inherit (pkgs.linuxKernel.packages)
-  #     linux_4_19_hardened
-  #     linux_5_4_hardened
-  #     linux_5_10_hardened
-  #     linux_5_15_hardened
-  #     linux_6_1_hardened
-  #     linux_6_5_hardened
-  #     linux_6_6_hardened
-  #     linux_rt_5_4
-  #     linux_rt_5_10
-  #     linux_rt_5_15
-  #     linux_rt_6_1
-  #     linux_libre
-
-  #     linux_testing;
-  # };
 
 in mapAttrs (_: lP: testsForLinuxPackages lP) kernels // {
   passthru = {
