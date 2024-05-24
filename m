From: "Aidan Gauland" <aidalgol@fastmail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/nvidia: revert libXNVCtrl changes
Date: Fri, 24 May 2024 21:57:21 +0000
Message-ID: <314402.patch.bdde136d4f2e@nixpkgs.nixlore.dev>
In-Reply-To: <314402@nixpkgs.nixlore.dev>
References: <314402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314402/commits/bdde136d4f2e74439973c9fb04264762da22c4c0
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This library does not actually need to match the Nvidia driver version,
so we do not need to make it available impurely.

This reverts the following commits.
9b3461e7ae40cfab93ff21e5ca263b97fa05888e
4e353b67f667766b1c6489f23c20b920ab0c82f5

(cherry picked from commit 19960c426dc6797ec7341a04ee3287bb29f95c08)
---
 nixos/modules/hardware/video/nvidia.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
index 626d6ee40abe..37d8e53a2e04 100644
--- a/nixos/modules/hardware/video/nvidia.nix
+++ b/nixos/modules/hardware/video/nvidia.nix
@@ -289,7 +289,6 @@ in {
         hardware.opengl = {
           extraPackages = [
             nvidia_x11.out
-            nvidia_x11.settings.libXNVCtrl
           ];
           extraPackages32 = [
             nvidia_x11.lib32
