From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] nixos/ec2-data: use hostname-debian to set hostname from metadata
Date: Fri, 04 Jul 2025 04:59:23 +0000
Message-ID: <422282.patch.c21be3563ed3@nixpkgs.nixlore.dev>
In-Reply-To: <422282@nixpkgs.nixlore.dev>
References: <422282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422282/commits/c21be3563ed335e85ed205183c181abfb32aa37c
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the simpler, more lightweight and better maintained version of
the hostname utility.
---
 nixos/modules/virtualisation/ec2-data.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/ec2-data.nix b/nixos/modules/virtualisation/ec2-data.nix
index 84508da0c5a0..63fc61f12a78 100644
--- a/nixos/modules/virtualisation/ec2-data.nix
+++ b/nixos/modules/virtualisation/ec2-data.nix
@@ -34,7 +34,7 @@ with lib;
         ${optionalString (config.networking.hostName == "") ''
           echo "setting host name..."
           if [ -s /etc/ec2-metadata/hostname ]; then
-              ${pkgs.nettools}/bin/hostname $(cat /etc/ec2-metadata/hostname)
+              ${lib.getExe hostname-debian} -F /etc/ec2-metadata/hostname
           fi
         ''}
 
