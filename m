From: "piegames" <git@piegames.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/stash: Fix regex in default value
Date: Thu, 01 May 2025 10:57:30 +0000
Message-ID: <403279.patch.8a71705aba96@nixpkgs.nixlore.dev>
In-Reply-To: <403279@nixpkgs.nixlore.dev>
References: <403279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403279/commits/8a71705aba961e761c9490f291a575ea0fcd0549
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`\.` in a Nix string is just `.`, so it will match on any characters
instead of just dot.
---
 nixos/modules/services/web-apps/stash.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/stash.nix b/nixos/modules/services/web-apps/stash.nix
index 60c8ad8a8eb4..47f66edb7ddb 100644
--- a/nixos/modules/services/web-apps/stash.nix
+++ b/nixos/modules/services/web-apps/stash.nix
@@ -225,7 +225,7 @@ let
       };
       gallery_cover_regex = mkOption {
         type = types.str;
-        default = "(poster|cover|folder|board)\.[^\.]+$";
+        default = "(poster|cover|folder|board)\\.[^.]+$";
         description = "Regex used to identify images as gallery covers";
       };
       no_proxy = mkOption {
