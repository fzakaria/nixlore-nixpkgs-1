From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/virtualisation.containers.cdi.dynamic.nvidia: expose driverLink
Date: Tue, 27 Feb 2024 12:54:34 +0000
Message-ID: <291828.patch.2a63db4e6f25@nixpkgs.nixlore.dev>
In-Reply-To: <291828@nixpkgs.nixlore.dev>
References: <291828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291828/commits/2a63db4e6f252d2a8d9ff438a60be301daf7cf25
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

..shallowly
---
 .../cdi-generate.nix                                   | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/nixos/modules/services/hardware/nvidia-container-toolkit-cdi-generator/cdi-generate.nix b/nixos/modules/services/hardware/nvidia-container-toolkit-cdi-generator/cdi-generate.nix
index efa0243aa782..1aaa2d07b9bd 100644
--- a/nixos/modules/services/hardware/nvidia-container-toolkit-cdi-generator/cdi-generate.nix
+++ b/nixos/modules/services/hardware/nvidia-container-toolkit-cdi-generator/cdi-generate.nix
@@ -1,4 +1,5 @@
 {
+  addDriverRunpath,
   glibc,
   jq,
   lib,
@@ -10,6 +11,7 @@
 let
   mountOptions = { options = ["ro" "nosuid" "nodev" "bind"]; };
   mounts = [
+    # FIXME: Making /usr mounts optional
     { hostPath = lib.getExe' nvidia-driver "nvidia-cuda-mps-control";
       containerPath = "/usr/bin/nvidia-cuda-mps-control"; }
     { hostPath = lib.getExe' nvidia-driver "nvidia-cuda-mps-server";
@@ -24,6 +26,14 @@ let
       containerPath = "/usr/bin/nvidia-ctk"; }
     { hostPath = "${lib.getLib glibc}/lib";
       containerPath = "${lib.getLib glibc}/lib"; }
+
+    # FIXME: use closureinfo
+    {
+      hostPath = addDriverRunpath.driverLink;
+      containerPath = addDriverRunpath.driverLink;
+    }
+    { hostPath = "${lib.getLib glibc}/lib";
+      containerPath = "${lib.getLib glibc}/lib"; }
     { hostPath = "${lib.getLib glibc}/lib64";
       containerPath = "${lib.getLib glibc}/lib64"; }
   ];
