From: "qoijjj" <129108030+qoijjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] feat: add additional kargs to the hardening profile
Date: Sun, 31 Mar 2024 07:47:56 +0000
Message-ID: <300438.patch.a62ad7fc75a3@nixpkgs.nixlore.dev>
In-Reply-To: <300438@nixpkgs.nixlore.dev>
References: <300438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300438/commits/a62ad7fc75a3817db65e11d681722e6b43cb88d4
X-GitHub-Login: RoyalOughtness
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/profiles/hardened.nix | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/profiles/hardened.nix b/nixos/modules/profiles/hardened.nix
index b85a2ac7e69d..951a95b8bd6c 100644
--- a/nixos/modules/profiles/hardened.nix
+++ b/nixos/modules/profiles/hardened.nix
@@ -39,7 +39,7 @@ with lib;
   security.apparmor.killUnconfinedConfinables = mkDefault true;
 
   boot.kernelParams = [
-    # Don't merge slabs
+    # Don't merge slabs, increasing difficulty of heap exploitation
     "slab_nomerge"
 
     # Overwrite free'd pages
@@ -50,6 +50,19 @@ with lib;
 
     # Disable debugfs
     "debugfs=off"
+
+    # Disable vsyscall as it is both obsolete and enables an ROP attack vector
+    vsyscall=none
+
+    # Enable kernel stack offset randomization
+    randomize_kstack_offset=on
+
+    # enable iommu
+    iommu=force
+    intel_iommu=on
+    amd_iommu=force_isolation
+    iommu.passthrough=0
+    iommu.strict=1
   ];
 
   boot.blacklistedKernelModules = [
