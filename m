From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/hound: add .json extension to the generated config file
Date: Tue, 28 Jan 2025 18:52:23 +0000
Message-ID: <377611.patch.4460c6bfe9e7@nixpkgs.nixlore.dev>
In-Reply-To: <377611@nixpkgs.nixlore.dev>
References: <377611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377611/commits/4460c6bfe9e70be02d6119a930906c3bc723a7a4
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is a JSON file, why not show it?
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
