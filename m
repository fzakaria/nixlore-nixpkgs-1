From: "Jade Lovelace" <software@lfcode.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/33] nixos/amazon-init: add after=network-online.target
Date: Mon, 22 Jan 2024 05:30:42 +0000
Message-ID: <282795.patch.c5f7c29716fc@nixpkgs.nixlore.dev>
In-Reply-To: <282795@nixpkgs.nixlore.dev>
References: <282795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282795/commits/c5f7c29716fccf01bbab59fbb3be4a090c9f9cae
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We suspect that this is the authorial intent. Not sure why it requires
after=multi-user.target, seems like suspicious code, but leaving it
as-is.
---
 nixos/modules/virtualisation/amazon-init.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/amazon-init.nix b/nixos/modules/virtualisation/amazon-init.nix
index 8b98f2e32dd5..568ffae0b497 100644
--- a/nixos/modules/virtualisation/amazon-init.nix
+++ b/nixos/modules/virtualisation/amazon-init.nix
@@ -72,7 +72,7 @@ in {
       description = "Reconfigure the system from EC2 userdata on startup";
 
       wantedBy = [ "multi-user.target" ];
-      after = [ "multi-user.target" ];
+      after = [ "multi-user.target" "network-online.target" ];
       requires = [ "network-online.target" ];
 
       restartIfChanged = false;
