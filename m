From: "netali" <me@netali.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/zammad: set memory limit to 2048 MB
Date: Thu, 14 Dec 2023 17:07:09 +0000
Message-ID: <274262.patch.6fe98c3cc861@nixpkgs.nixlore.dev>
In-Reply-To: <274262@nixpkgs.nixlore.dev>
References: <274262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274262/commits/6fe98c3cc8617d43008dec60aa3b7cc921459688
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like Zammad and the postgreSQL need more then 1 GB memory after
the update to Zammad 6.2.0. So this commit sets the memory limit to 2 GB.
---
 nixos/tests/zammad.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/tests/zammad.nix b/nixos/tests/zammad.nix
index 1b2f24594699..faae1949e37b 100644
--- a/nixos/tests/zammad.nix
+++ b/nixos/tests/zammad.nix
@@ -7,6 +7,10 @@ import ./make-test-python.nix (
     meta.maintainers = with lib.maintainers; [ taeer n0emis netali ];
 
     nodes.machine = { config, ... }: {
+      virtualisation = {
+        memorySize = 2048;
+      };
+
       services.zammad.enable = true;
       services.zammad.secretKeyBaseFile = pkgs.writeText "secret" ''
         52882ef142066e09ab99ce816ba72522e789505caba224a52d750ec7dc872c2c371b2fd19f16b25dfbdd435a4dd46cb3df9f82eb63fafad715056bdfe25740d6
