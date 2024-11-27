From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/22] correct arg order
Date: Wed, 27 Nov 2024 20:55:46 +0000
Message-ID: <359668.patch.cee3d0711992@nixpkgs.nixlore.dev>
In-Reply-To: <359668@nixpkgs.nixlore.dev>
References: <359668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359668/commits/cee3d07119920ad6b4bd2dfe6da87e6898c44992
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 0c4380ce2313..289226657e92 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -1341,7 +1341,7 @@ let
     { config, options, ... }:
     let
       attrPaths = lib.attrsets.associateWithAttrPath spec;
-      existsInSpec = op: spec != { } && hasAttr attrPaths op;
+      existsInSpec = op: spec != { } && hasAttr op attrPaths;
       getPathForOp =
         op:
         if existsInSpec op then
