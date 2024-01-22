From: "Jade Lovelace" <software@lfcode.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/33] nixos/pptpd: order after network-online.target
Date: Mon, 22 Jan 2024 05:30:40 +0000
Message-ID: <282795.patch.47e8f1a64a3a@nixpkgs.nixlore.dev>
In-Reply-To: <282795@nixpkgs.nixlore.dev>
References: <282795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282795/commits/47e8f1a64a3a449b074361581762cccc98d92b6e
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we believe the author of this module that network-online.target is
required to begin with (possibly dubious), we need to be ordered after
it.
---
 nixos/modules/services/networking/pptpd.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/pptpd.nix b/nixos/modules/services/networking/pptpd.nix
index 703dda99803e..b6882008c53b 100644
--- a/nixos/modules/services/networking/pptpd.nix
+++ b/nixos/modules/services/networking/pptpd.nix
@@ -93,6 +93,7 @@ with lib;
     in {
       description = "pptpd server";
 
+      after    = [ "network-online.target" ];
       requires = [ "network-online.target" ];
       wantedBy = [ "multi-user.target" ];
 
