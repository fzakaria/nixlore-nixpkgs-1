From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 034/100] nixos/hound: add .json extension to the generated config file
Date: Fri, 07 Feb 2025 18:16:07 +0000
Message-ID: <380161.patch.ea1349b6a78b@nixpkgs.nixlore.dev>
In-Reply-To: <380161@nixpkgs.nixlore.dev>
References: <380161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380161/commits/ea1349b6a78b02cd3e9fa34e43b6ac9ec0bebdff
X-GitHub-Login: nickpnevmati
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is a JSON file, why not show it?

(cherry picked from commit 4460c6bfe9e70be02d6119a930906c3bc723a7a4)
---
 nixos/modules/services/search/hound.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/search/hound.nix b/nixos/modules/services/search/hound.nix
index 0d76db97759a..98ef752aa8e8 100644
--- a/nixos/modules/services/search/hound.nix
+++ b/nixos/modules/services/search/hound.nix
@@ -8,7 +8,7 @@ let
   cfg = config.services.hound;
   settingsFormat = pkgs.formats.json { };
   houndConfigFile = pkgs.writeTextFile {
-    name = "hound-config";
+    name = "hound-config.json";
     text = builtins.toJSON cfg.settings;
     checkPhase = ''
       ${cfg.package}/bin/houndd -check-conf -conf $out
