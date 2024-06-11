From: "yelircaasi" <isaac.r.riley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nvidia-docker: fix nix type error involving systemd.tmpfiles.rule
Date: Tue, 11 Jun 2024 11:32:20 +0000
Message-ID: <319041.patch.1c9ef9f85c5a@nixpkgs.nixlore.dev>
In-Reply-To: <319041@nixpkgs.nixlore.dev>
References: <319041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319041/commits/1c9ef9f85c5a26ff09efb91820c450e6e487f34c
X-GitHub-Login: yelircaasi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/video/nvidia.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
index 71f792a7a4e6..56ddba29bf16 100644
--- a/nixos/modules/hardware/video/nvidia.nix
+++ b/nixos/modules/hardware/video/nvidia.nix
@@ -288,7 +288,7 @@ in
               softdep nvidia post: nvidia-uvm
             '';
           };
-          systemd.tmpfiles.rules = lib.mkIf config.virtualisation.docker.enableNvidia "L+ /run/nvidia-docker/bin - - - - ${nvidia_x11.bin}/origBin";
+          systemd.tmpfiles.rules = lib.mkIf config.virtualisation.docker.enableNvidia ["L+ /run/nvidia-docker/bin - - - - ${nvidia_x11.bin}/origBin"];
           services.udev.extraRules = ''
             # Create /dev/nvidia-uvm when the nvidia-uvm module is loaded.
             KERNEL=="nvidia", RUN+="${pkgs.runtimeShell} -c 'mknod -m 666 /dev/nvidiactl c 195 255'"
