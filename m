From: "Arian van Putten" <arian.vanputten@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/amazon-image: embed stateVersion in image
Date: Mon, 23 Sep 2024 11:11:31 +0000
Message-ID: <343939.patch.de1995566943@nixpkgs.nixlore.dev>
In-Reply-To: <343939@nixpkgs.nixlore.dev>
References: <343939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343939/commits/de1995566943ae199579ed798937076755a07734
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/maintainers/scripts/ec2/amazon-image.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/maintainers/scripts/ec2/amazon-image.nix b/nixos/maintainers/scripts/ec2/amazon-image.nix
index 6c1aaabcf82e..2d5be39d50cf 100644
--- a/nixos/maintainers/scripts/ec2/amazon-image.nix
+++ b/nixos/maintainers/scripts/ec2/amazon-image.nix
@@ -75,6 +75,7 @@ in
       configFile = pkgs.writeText "configuration.nix" ''
         { modulesPath, ... }: {
           imports = [ "''${modulesPath}/virtualisation/amazon-image.nix" ];
+          system.stateVersion = "${config.system.stateVersion}";
           ${optionalString config.ec2.efi ''
             ec2.efi = true;
           ''}
