From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/wyoming-faster-whisper: update CUDA device allowlist
Date: Mon, 18 Nov 2024 02:26:17 +0000
Message-ID: <356854.patch.5576dfb73870@nixpkgs.nixlore.dev>
In-Reply-To: <356854@nixpkgs.nixlore.dev>
References: <356854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356854/commits/5576dfb73870eb2015f3577967488470888cec67
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This list can change between driver versions, and it requires an update
now to find my GPU.

(cherry picked from commit ee595b709e18882162ef5e435ef5c9fe275bdf80)
---
 .../home-automation/wyoming/faster-whisper.nix   | 16 ++++------------
 1 file changed, 4 insertions(+), 12 deletions(-)

diff --git a/nixos/modules/services/home-automation/wyoming/faster-whisper.nix b/nixos/modules/services/home-automation/wyoming/faster-whisper.nix
index 45664103665f..691ffab6464a 100644
--- a/nixos/modules/services/home-automation/wyoming/faster-whisper.nix
+++ b/nixos/modules/services/home-automation/wyoming/faster-whisper.nix
@@ -142,18 +142,10 @@ in
           CapabilityBoundingSet = "";
           DeviceAllow = if builtins.elem options.device [ "cuda" "auto" ] then [
             # https://docs.nvidia.com/dgx/pdf/dgx-os-5-user-guide.pdf
-            # CUDA not working? Check DeviceAllow and PrivateDevices first!
-            "/dev/nvidia0"
-            "/dev/nvidia1"
-            "/dev/nvidia2"
-            "/dev/nvidia3"
-            "/dev/nvidia4"
-            "/dev/nvidia-caps/nvidia-cap1"
-            "/dev/nvidia-caps/nvidia-cap2"
-            "/dev/nvidiactl"
-            "/dev/nvidia-modeset"
-            "/dev/nvidia-uvm"
-            "/dev/nvidia-uvm-tools"
+            "char-nvidia-uvm"
+            "char-nvidia-frontend"
+            "char-nvidia-caps"
+            "char-nvidiactl"
           ] else "";
           DevicePolicy = "closed";
           LockPersonality = true;
