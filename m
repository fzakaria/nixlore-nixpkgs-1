From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xen: patch with XSA-460 and XSA-461
Date: Tue, 13 Aug 2024 17:04:51 +0000
Message-ID: <334435.patch.cb8e8bbe7579@nixpkgs.nixlore.dev>
In-Reply-To: <334435@nixpkgs.nixlore.dev>
References: <334435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334435/commits/cb8e8bbe7579a5283f6fae1dd40a5a7386db2f2f
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Error handling in x86 IOMMU identity mapping  (CVE-2024-31145)
- PCI device pass-through with shared resources (CVE-2024-31146)

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 .../virtualization/xen/4.16/default.nix       |  6 ++-
 .../virtualization/xen/4.17/default.nix       |  2 +
 .../virtualization/xen/4.18/default.nix       |  2 +
 .../virtualization/xen/4.19/default.nix       |  6 ++-
 .../virtualization/xen/patches.nix            | 37 ++++++++++++++++++-
 5 files changed, 50 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/virtualization/xen/4.16/default.nix b/pkgs/applications/virtualization/xen/4.16/default.nix
index 980096e4bbfa..e67b2b052a6e 100644
--- a/pkgs/applications/virtualization/xen/4.16/default.nix
+++ b/pkgs/applications/virtualization/xen/4.16/default.nix
@@ -12,7 +12,11 @@ let
     inherit fetchpatch;
   };
 
-  upstreamPatchList = lib.lists.flatten [ upstreamPatches.XSA_458 ];
+  upstreamPatchList = lib.lists.flatten [
+    upstreamPatches.XSA_458
+    upstreamPatches.XSA_460
+    upstreamPatches.XSA_461
+  ];
 in
 
 callPackage (import ../generic.nix {
diff --git a/pkgs/applications/virtualization/xen/4.17/default.nix b/pkgs/applications/virtualization/xen/4.17/default.nix
index f20d15c9d59b..a179ac94d9c2 100644
--- a/pkgs/applications/virtualization/xen/4.17/default.nix
+++ b/pkgs/applications/virtualization/xen/4.17/default.nix
@@ -15,6 +15,8 @@ let
   upstreamPatchList = lib.lists.flatten [
     upstreamPatches.QUBES_REPRODUCIBLE_BUILDS
     upstreamPatches.XSA_458
+    upstreamPatches.XSA_460
+    upstreamPatches.XSA_461
   ];
 in
 
diff --git a/pkgs/applications/virtualization/xen/4.18/default.nix b/pkgs/applications/virtualization/xen/4.18/default.nix
index 89c3713c6286..292d55058e7b 100644
--- a/pkgs/applications/virtualization/xen/4.18/default.nix
+++ b/pkgs/applications/virtualization/xen/4.18/default.nix
@@ -15,6 +15,8 @@ let
   upstreamPatchList = lib.lists.flatten [
     upstreamPatches.QUBES_REPRODUCIBLE_BUILDS
     upstreamPatches.XSA_458
+    upstreamPatches.XSA_460
+    upstreamPatches.XSA_461
   ];
 in
 
diff --git a/pkgs/applications/virtualization/xen/4.19/default.nix b/pkgs/applications/virtualization/xen/4.19/default.nix
index ba1475cd7b25..278c40121433 100644
--- a/pkgs/applications/virtualization/xen/4.19/default.nix
+++ b/pkgs/applications/virtualization/xen/4.19/default.nix
@@ -12,7 +12,11 @@ let
     inherit fetchpatch;
   };
 
-  upstreamPatchList = lib.lists.flatten [ upstreamPatches.QUBES_REPRODUCIBLE_BUILDS ];
+  upstreamPatchList = lib.lists.flatten [
+    upstreamPatches.QUBES_REPRODUCIBLE_BUILDS
+    upstreamPatches.XSA_460
+    upstreamPatches.XSA_461
+  ];
 in
 
 callPackage (import ../generic.nix {
diff --git a/pkgs/applications/virtualization/xen/patches.nix b/pkgs/applications/virtualization/xen/patches.nix
index 7236fcf28e0f..33b4cdf8035e 100644
--- a/pkgs/applications/virtualization/xen/patches.nix
+++ b/pkgs/applications/virtualization/xen/patches.nix
@@ -99,7 +99,7 @@ in
     })
   ];
 
-  # Xen Security Advisory #458: (4.16 - 4.19-rc3)
+  # Xen Security Advisory #458: (4.16.6 - 4.19-rc3)
   "XSA_458" = xsaPatch {
     id = "458";
     title = "Double unlock in x86 guest IRQ handling";
@@ -114,4 +114,39 @@ in
     cve = [ "CVE-2024-31143" ];
     hash = "sha256-yHI9Sp/7Ed40iIYQ/HOOIULlfzAzL0c0MGqdF+GR+AQ=";
   };
+  # Xen Security Advisory #460: (4.16.6 - 4.19.0)
+  "XSA_460" = xsaPatch {
+    id = "460";
+    title = "Error handling in x86 IOMMU identity mapping";
+    description = ''
+      Certain PCI devices in a system might be assigned Reserved Memory
+      Regions (specified via Reserved Memory Region Reporting, "RMRR") for
+      Intel VT-d or Unity Mapping ranges for AMD-Vi.  These are typically used
+      for platform tasks such as legacy USB emulation.
+      Since the precise purpose of these regions is unknown, once a device
+      associated with such a region is active, the mappings of these regions
+      need to remain continuouly accessible by the device.  In the logic
+      establishing these mappings, error handling was flawed, resulting in
+      such mappings to potentially remain in place when they should have been
+      removed again.  Respective guests would then gain access to memory
+      regions which they aren't supposed to have access to.
+    '';
+    cve = [ "CVE-2024-31145" ];
+    hash = "sha256-3q4nAP2xGEptX6BIpSlALOt2r0kjj1up5pF3xCFp+l0=";
+  };
+  # Xen Security Advisory #461: (4.16.6 - 4.19.0)
+  "XSA_461" = xsaPatch {
+    id = "461";
+    title = "PCI device pass-through with shared resources";
+    description = ''
+      When multiple devices share resources and one of them is to be passed
+      through to a guest, security of the entire system and of respective
+      guests individually cannot really be guaranteed without knowing
+      internals of any of the involved guests.  Therefore such a configuration
+      cannot really be security-supported, yet making that explicit was so far
+      missing.
+    '';
+    cve = [ "CVE-2024-31146" ];
+    hash = "sha256-JQWoqf47hy9WXNkVC/LgmjUhkxN0SBF6w8PF4aFZxhM=";
+  };
 }
