From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.types: remove __attrsFailEvaluation
Date: Mon, 01 Jul 2024 17:41:58 +0000
Message-ID: <323854.patch.6cf8ae90904e@nixpkgs.nixlore.dev>
In-Reply-To: <323854@nixpkgs.nixlore.dev>
References: <323854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323854/commits/6cf8ae90904e25d45c1f27d2f661887e3096256b
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test (`nix-build pkgs/test/release/default.nix`) continues to pass without this preventative measure.
---
 lib/types.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/lib/types.nix b/lib/types.nix
index 518b987dcd92..ae482eeef751 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -73,7 +73,6 @@ let
 
   outer_types =
 rec {
-  __attrsFailEvaluation = true;
   isType = type: x: (x._type or "") == type;
 
   setType = typeName: value: value // {
