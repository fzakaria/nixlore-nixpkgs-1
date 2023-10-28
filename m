From: "nat" <nat@nekopon.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lkrg: 0.9.5 -> 0.9.7
Date: Sat, 28 Oct 2023 11:38:34 +0000
Message-ID: <263950.patch.bb0a384b6d39@nixpkgs.nixlore.dev>
In-Reply-To: <263950@nixpkgs.nixlore.dev>
References: <263950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263950/commits/bb0a384b6d398c8d81de896cc684b51578f5231a
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/lkrg/default.nix       | 22 +++++++++----------
 .../linux/lkrg/umh-enforce-0-by-default.patch | 13 +++++++++++
 2 files changed, 24 insertions(+), 11 deletions(-)
 create mode 100644 pkgs/os-specific/linux/lkrg/umh-enforce-0-by-default.patch

diff --git a/pkgs/os-specific/linux/lkrg/default.nix b/pkgs/os-specific/linux/lkrg/default.nix
index 4d6118f8b9f8..0396d40f5cbd 100644
--- a/pkgs/os-specific/linux/lkrg/default.nix
+++ b/pkgs/os-specific/linux/lkrg/default.nix
@@ -1,25 +1,25 @@
-{ lib, stdenv, fetchpatch, fetchFromGitHub, kernel }:
+{ fetchFromGitHub
+, kernel
+, lib
+, stdenv
+, umhLogOnly ? false
+}:
 let
   isKernelRT = (kernel.structuredExtraConfig ? PREEMPT_RT) && (kernel.structuredExtraConfig.PREEMPT_RT == lib.kernel.yes);
 in
 stdenv.mkDerivation rec {
   name = "${pname}-${version}-${kernel.version}";
   pname = "lkrg";
-  version = "0.9.5";
+  version = "0.9.7";
 
   src = fetchFromGitHub {
     owner = "lkrg-org";
     repo = "lkrg";
     rev = "v${version}";
-    sha256 = "sha256-+yIKkTvfVbLnFBoXSKGebB1A8KqpaRmsLh8SsNuI9Dc=";
+    hash = "sha256-96ubxSc1JcvwYFC273gp9RHlu3+wFbKW3j1vThkNm5w=";
   };
-  patches = [
-    (fetchpatch {
-      name = "fix-aarch64.patch";
-      url = "https://github.com/lkrg-org/lkrg/commit/a4e5c00f13f7081b346bc3736e4c035e3d17d3f7.patch";
-      sha256 = "sha256-DPscqi+DySHwFxGuGe7P2itPkoyb3XGu5Xp2S/ezP4Y=";
-    })
-  ];
+
+  patches = lib.optional umhLogOnly ./umh-enforce-0-by-default.patch;
 
   hardeningDisable = [ "pic" ];
 
@@ -48,6 +48,6 @@ stdenv.mkDerivation rec {
     license = licenses.gpl2Only;
     maintainers = with maintainers; [ chivay ];
     platforms = platforms.linux;
-    broken = kernel.kernelOlder "5.10" || kernel.kernelAtLeast "6.1" || isKernelRT;
+    broken = kernel.kernelOlder "5.10" || kernel.kernelAtLeast "6.6" || isKernelRT;
   };
 }
diff --git a/pkgs/os-specific/linux/lkrg/umh-enforce-0-by-default.patch b/pkgs/os-specific/linux/lkrg/umh-enforce-0-by-default.patch
new file mode 100644
index 000000000000..d15c2b06079f
--- /dev/null
+++ b/pkgs/os-specific/linux/lkrg/umh-enforce-0-by-default.patch
@@ -0,0 +1,13 @@
+diff --git a/src/p_lkrg_main.c b/src/p_lkrg_main.c
+index 9ed9d37..0fa83ed 100644
+--- a/src/p_lkrg_main.c
++++ b/src/p_lkrg_main.c
+@@ -29,7 +29,7 @@ unsigned int pint_enforce = 1;
+ unsigned int pcfi_validate = 2;
+ unsigned int pcfi_enforce = 1;
+ unsigned int umh_validate = 1;
+-unsigned int umh_enforce = 1;
++unsigned int umh_enforce = 0;
+ #if defined(CONFIG_X86)
+ unsigned int smep_validate = 1;
+ unsigned int smep_enforce = 2;
