From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qemu: 8.2.6 -> 8.2.7
Date: Fri, 25 Oct 2024 07:21:40 +0000
Message-ID: <351100.patch.92a98f122dd6@nixpkgs.nixlore.dev>
In-Reply-To: <351100@nixpkgs.nixlore.dev>
References: <351100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351100/commits/92a98f122dd6075edddbfc3bebfadc8ed2436d5a
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: CVE-2024-6505
Fixes: CVE-2024-7409
---
 pkgs/applications/virtualization/qemu/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
index b587d8f6588f..109cf1909a42 100644
--- a/pkgs/applications/virtualization/qemu/default.nix
+++ b/pkgs/applications/virtualization/qemu/default.nix
@@ -55,11 +55,11 @@ stdenv.mkDerivation (finalAttrs: {
     + lib.optionalString hostCpuOnly "-host-cpu-only"
     + lib.optionalString nixosTestRunner "-for-vm-tests"
     + lib.optionalString toolsOnly "-utils";
-  version = "8.2.6";
+  version = "8.2.7";
 
   src = fetchurl {
     url = "https://download.qemu.org/qemu-${finalAttrs.version}.tar.xz";
-    hash = "sha256-jK2x5rA5lU5nLUp8w6XzBzi0y5m8ksJkCxXMifj5H6I=";
+    hash = "sha256-HwYE8parmstIVMBUdkobpAhkP8KZvVSmUAzM+qymW1U=";
   };
 
   depsBuildBuild = [ buildPackages.stdenv.cc ]
