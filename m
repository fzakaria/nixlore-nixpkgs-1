From: "WilliButz" <willibutz@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.mm-tools: rename from vm-tools, add alias
Date: Fri, 10 May 2024 17:49:17 +0000
Message-ID: <310648.patch.7192c09b8aa2@nixpkgs.nixlore.dev>
In-Reply-To: <310648@nixpkgs.nixlore.dev>
References: <310648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310648/commits/7192c09b8aa2ce7e853012add785be4983599808
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://lore.kernel.org/all/20230103180754.129637-4-sj@kernel.org
---
 pkgs/os-specific/linux/mm-tools/default.nix | 16 ++++++++++++++++
 pkgs/os-specific/linux/vm-tools/default.nix | 16 ----------------
 pkgs/top-level/linux-kernels.nix            |  3 ++-
 3 files changed, 18 insertions(+), 17 deletions(-)
 create mode 100644 pkgs/os-specific/linux/mm-tools/default.nix
 delete mode 100644 pkgs/os-specific/linux/vm-tools/default.nix

diff --git a/pkgs/os-specific/linux/mm-tools/default.nix b/pkgs/os-specific/linux/mm-tools/default.nix
new file mode 100644
index 000000000000..38f16ca4e7d2
--- /dev/null
+++ b/pkgs/os-specific/linux/mm-tools/default.nix
@@ -0,0 +1,16 @@
+{ lib, stdenv, linux }:
+
+stdenv.mkDerivation {
+  pname = "mm-tools";
+  inherit (linux) version src;
+
+  makeFlags = [ "sbindir=${placeholder "out"}/bin" ];
+
+  preConfigure = "cd tools/mm";
+
+  meta = with lib; {
+    inherit (linux.meta) license platforms;
+    description = "Set of virtual memory tools";
+    maintainers = [ maintainers.evils ];
+  };
+}
diff --git a/pkgs/os-specific/linux/vm-tools/default.nix b/pkgs/os-specific/linux/vm-tools/default.nix
deleted file mode 100644
index c5981bfc2713..000000000000
--- a/pkgs/os-specific/linux/vm-tools/default.nix
+++ /dev/null
@@ -1,16 +0,0 @@
-{ lib, stdenv, linux }:
-
-stdenv.mkDerivation {
-  pname = "vm-tools";
-  inherit (linux) version src;
-
-  makeFlags = [ "sbindir=${placeholder "out"}/bin" ];
-
-  preConfigure = "cd tools/vm";
-
-  meta = with lib; {
-    inherit (linux.meta) license platforms;
-    description = "Set of virtual memory tools";
-    maintainers = [ maintainers.evils ];
-  };
-}
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index 91a8c2f53926..5094f8637ab5 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -538,7 +538,7 @@ in {
 
     virtualboxGuestAdditions = callPackage ../applications/virtualization/virtualbox/guest-additions { };
 
-    vm-tools = callPackage ../os-specific/linux/vm-tools { };
+    mm-tools = callPackage ../os-specific/linux/mm-tools { };
 
     vmm_clock = callPackage ../os-specific/linux/vmm_clock { };
 
@@ -587,6 +587,7 @@ in {
     hid-nintendo = throw "hid-nintendo was added in mainline kernel version 5.16"; # Added 2023-07-30
     sch_cake = throw "sch_cake was added in mainline kernel version 4.19"; # Added 2023-06-14
     rtl8723bs = throw "rtl8723bs was added in mainline kernel version 4.12"; # Added 2023-06-14
+    vm-tools = self.mm-tools;
     xmm7360-pci = throw "Support for the XMM7360 WWAN card was added to the iosm kmod in mainline kernel version 5.18";
   });
 
