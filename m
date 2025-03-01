From: "Pogobanane" <aenderboy@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] runInLinuxVM: apply Qemu's vCPU limit
Date: Sat, 01 Mar 2025 21:35:32 +0000
Message-ID: <386224.patch.64503c863335@nixpkgs.nixlore.dev>
In-Reply-To: <386224@nixpkgs.nixlore.dev>
References: <386224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386224/commits/64503c8633359dac46f2b22234e964ab54b63e35
X-GitHub-Login: pogoba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Qemu only supports 255 vCPUs. We limit the number of vCPUs we request
from Qemu.
---
 pkgs/build-support/vm/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
index 65687b72461f..a054cc450c08 100644
--- a/pkgs/build-support/vm/default.nix
+++ b/pkgs/build-support/vm/default.nix
@@ -247,11 +247,17 @@ rec {
     eval "$preVM"
 
     if [ "$enableParallelBuilding" = 1 ]; then
+      QEMU_NR_VCPUS=0
       if [ ''${NIX_BUILD_CORES:-0} = 0 ]; then
-        QEMU_OPTS+=" -smp cpus=$(nproc)"
+        QEMU_NR_VCPUS="$(nproc)"
       else
-        QEMU_OPTS+=" -smp cpus=$NIX_BUILD_CORES"
+        QEMU_NR_VCPUS="$NIX_BUILD_CORES"
       fi
+      # qemu only supports 255 vCPUs (see error from `qemu-system-x86_64 -smp 256`)
+      if [ "$QEMU_NR_VCPUS" -gt 255 ]; then
+        QEMU_NR_VCPUS=255
+      fi
+      QEMU_OPTS+=" -smp cpus=$QEMU_NR_VCPUS"
     fi
 
     # Write the command to start the VM to a file so that the user can
