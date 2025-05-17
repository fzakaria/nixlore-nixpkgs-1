From: "Arian van Putten" <arian.vanputten@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/amazon-image: remove amazon tag
Date: Sat, 17 May 2025 15:05:11 +0000
Message-ID: <408007.patch.3e7b1c4a1dac@nixpkgs.nixlore.dev>
In-Reply-To: <408007@nixpkgs.nixlore.dev>
References: <408007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408007/commits/3e7b1c4a1dacf1de664fad4d6d71342f4cd644f5
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes it so we maintain the naming convention of AMIs as I didn't want to break them
---
 nixos/maintainers/scripts/ec2/amazon-image.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/maintainers/scripts/ec2/amazon-image.nix b/nixos/maintainers/scripts/ec2/amazon-image.nix
index d5b23d8a65f6..df710c588496 100644
--- a/nixos/maintainers/scripts/ec2/amazon-image.nix
+++ b/nixos/maintainers/scripts/ec2/amazon-image.nix
@@ -86,7 +86,6 @@ in
   config.virtualisation.diskSize = lib.mkOverride 1490 (3 * 1024);
   config.virtualisation.diskSizeAutoSupported = !config.ec2.zfs.enable;
 
-  config.system.nixos.tags = [ "amazon" ];
   config.system.build.image = config.system.build.amazonImage;
   config.image.extension = cfg.format;
 
