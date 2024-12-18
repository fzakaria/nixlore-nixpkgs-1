From: "Beardhatcode" <git@beardhatcode.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/16] nextcloud30Packages.apps.recognize: patchPhase -> postPatch
Date: Wed, 18 Dec 2024 18:07:47 +0000
Message-ID: <366241.patch.d9f8ad0b07a5@nixpkgs.nixlore.dev>
In-Reply-To: <366241@nixpkgs.nixlore.dev>
References: <366241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366241/commits/d9f8ad0b07a5c5f2f3dc9f14c490f0eb45c8e43e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 115d3a6238052e8fb9e2f4f71c192356a38f68f8)
---
 pkgs/servers/nextcloud/packages/apps/recognize.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/nextcloud/packages/apps/recognize.nix b/pkgs/servers/nextcloud/packages/apps/recognize.nix
index 0002c571e118..c08d348ff821 100644
--- a/pkgs/servers/nextcloud/packages/apps/recognize.nix
+++ b/pkgs/servers/nextcloud/packages/apps/recognize.nix
@@ -73,7 +73,7 @@ stdenv.mkDerivation rec {
       tar -xzpf "${builtins.elemAt srcs 2}" -C recognize/node_modules/@tensorflow/tfjs-node/deps
     '';
 
-  patchPhase = ''
+  postPatch = ''
     # Make it clear we are not reading the node in settings
     sed -i "/'node_binary'/s:'""':'Nix Controled':" recognize/lib/Service/SettingsService.php
 
