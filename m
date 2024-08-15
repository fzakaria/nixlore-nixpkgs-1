From: "r33drichards" <rwendt1337@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update nixos/modules/services/misc/metabase.nix
Date: Thu, 15 Aug 2024 08:02:26 +0000
Message-ID: <334804.patch.d6683b666755@nixpkgs.nixlore.dev>
In-Reply-To: <334804@nixpkgs.nixlore.dev>
References: <334804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334804/commits/d6683b666755b586c5e7a3ec0327359f813629d8
X-GitHub-Login: r33drichards
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Arne Keller <arne.keller@posteo.de>
---
 nixos/modules/services/misc/metabase.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/metabase.nix b/nixos/modules/services/misc/metabase.nix
index aa8e4af99bc5..e0c68410081d 100644
--- a/nixos/modules/services/misc/metabase.nix
+++ b/nixos/modules/services/misc/metabase.nix
@@ -94,7 +94,7 @@ in {
       serviceConfig = {
         DynamicUser = true;
         StateDirectory = baseNameOf dataDir;
-        ExecStart = "${cfg.package}/bin/metabase";
+        ExecStart = lib.getExe cfg.package;
       };
     };
 
