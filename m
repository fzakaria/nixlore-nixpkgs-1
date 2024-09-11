From: "Lin Yinfeng" <lin.yinfeng@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/userborn: support users.users.<name>.createHome
Date: Wed, 11 Sep 2024 10:33:16 +0000
Message-ID: <341180.patch.d3fdfb473d69@nixpkgs.nixlore.dev>
In-Reply-To: <341180@nixpkgs.nixlore.dev>
References: <341180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341180/commits/d3fdfb473d6906e9ed44697730d276281f2e9fbc
X-GitHub-Login: linyinfeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/system/userborn.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/system/userborn.nix b/nixos/modules/services/system/userborn.nix
index d73bd2646c80..9d97701f391d 100644
--- a/nixos/modules/services/system/userborn.nix
+++ b/nixos/modules/services/system/userborn.nix
@@ -104,7 +104,7 @@ in
             inherit (opts) group;
           };
         }
-      ) (lib.filterAttrs (_username: opts: opts.home != "/var/empty") userCfg.users);
+      ) (lib.filterAttrs (_username: opts: opts.createHome && opts.home != "/var/empty") userCfg.users);
 
       services.userborn = {
         wantedBy = [ "sysinit.target" ];
