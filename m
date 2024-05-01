From: "Roman Timushev" <rtimush@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] node-red: do not ignore cfg.package if withNpmAndGcc is true
Date: Wed, 01 May 2024 21:19:07 +0000
Message-ID: <308369.patch.529bb0848e27@nixpkgs.nixlore.dev>
In-Reply-To: <308369@nixpkgs.nixlore.dev>
References: <308369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308369/commits/529bb0848e274b938ac3447d9c1a8708ca160811
X-GitHub-Login: rtimush
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/node-red.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/node-red.nix b/nixos/modules/services/web-apps/node-red.nix
index 7c8a2a6687b9..7a95870d2786 100644
--- a/nixos/modules/services/web-apps/node-red.nix
+++ b/nixos/modules/services/web-apps/node-red.nix
@@ -11,7 +11,7 @@ let
   }
   ''
     mkdir -p $out/bin
-    makeWrapper ${pkgs.nodePackages.node-red}/bin/node-red $out/bin/node-red \
+    makeWrapper ${cfg.package}/bin/node-red $out/bin/node-red \
       --set PATH '${lib.makeBinPath [ pkgs.nodePackages.npm pkgs.gcc ]}:$PATH' \
   '';
 in
