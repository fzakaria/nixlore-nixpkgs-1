From: "Guanran Wang" <guanran928@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gamemode: integrate with nvidia optimus offloading
Date: Sat, 09 Dec 2023 18:18:16 +0000
Message-ID: <273177.patch.1b9178da9fe4@nixpkgs.nixlore.dev>
In-Reply-To: <273177@nixpkgs.nixlore.dev>
References: <273177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273177/commits/1b9178da9fe49f2b627b3de03aa2098802d5f8ad
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/gamemode.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/nixos/modules/programs/gamemode.nix b/nixos/modules/programs/gamemode.nix
index c43e2c2296f5..52b544bf0690 100644
--- a/nixos/modules/programs/gamemode.nix
+++ b/nixos/modules/programs/gamemode.nix
@@ -50,6 +50,17 @@ in
     environment = {
       systemPackages = [ pkgs.gamemode ];
       etc."gamemode.ini".source = configFile;
+
+      # Integrate with NVIDIA Optimus offloading.
+      # https://github.com/FeralInteractive/gamemode#note-for-hybrid-gpu-users
+      sessionVariables = {
+        "GAMEMODERUNEXEC" = let
+          inherit (config.hardware.nvidia.prime) offload;
+        in
+          lib.mkIf
+          (builtins.elem "nvidia" config.services.xserver.videoDrivers && offload.enable && offload.enableOffloadCmd)
+          (lib.mkDefault "nvidia-offload");
+      };
     };
 
     security = {
