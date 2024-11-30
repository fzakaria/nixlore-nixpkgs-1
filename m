From: "Nicholas Sielicki" <nix@opensource.nslick.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] linuxPackages.nvidia_x11.open: vend symvers under $dev
Date: Sat, 30 Nov 2024 11:00:47 +0000
Message-ID: <360375.patch.9865c98dd665@nixpkgs.nixlore.dev>
In-Reply-To: <360375@nixpkgs.nixlore.dev>
References: <360375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360375/commits/9865c98dd6650de9c4fb8e34e760a0bc03582400
X-GitHub-Login: sielicki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Nicholas Sielicki <nix@opensource.nslick.com>
---
 pkgs/os-specific/linux/nvidia-x11/open.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/os-specific/linux/nvidia-x11/open.nix b/pkgs/os-specific/linux/nvidia-x11/open.nix
index d9926f9cc3eb..83512e1398ad 100644
--- a/pkgs/os-specific/linux/nvidia-x11/open.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/open.nix
@@ -18,6 +18,7 @@ stdenv.mkDerivation ({
     rev = nvidia_x11.version;
     inherit hash;
   };
+  outputs = [ "out" "dev" ];
 
   inherit patches;
 
@@ -33,6 +34,11 @@ stdenv.mkDerivation ({
     }.${stdenv.hostPlatform.system}
   ];
 
+  postInstall = ''
+    mkdir -p $dev/lib/modules/${kernel.modDirVersion}/build
+    cp kernel-open/Module.symvers $dev/lib/modules/${kernel.modDirVersion}/build
+  '';
+
   installTargets = [ "modules_install" ];
   enableParallelBuilding = true;
 
