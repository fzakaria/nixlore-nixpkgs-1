From: "Soner Sayakci" <s.sayakci@shopware.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 022/100] nixos/opensearch: check plugins directory exists before checking content
Date: Tue, 14 Nov 2023 04:22:49 +0000
Message-ID: <267356.patch.c3f96ec56b5d@nixpkgs.nixlore.dev>
In-Reply-To: <267356@nixpkgs.nixlore.dev>
References: <267356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267356/commits/c3f96ec56b5d71ee9bac7b922fef58b32f4d1218
X-GitHub-Login: Schweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/search/opensearch.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/search/opensearch.nix b/nixos/modules/services/search/opensearch.nix
index 67a8f7af3873..3c054b6d7caa 100644
--- a/nixos/modules/services/search/opensearch.nix
+++ b/nixos/modules/services/search/opensearch.nix
@@ -200,7 +200,7 @@ in
               # Install plugins
 
               # remove plugins directory if it is empty.
-              if [ -z "$(ls -A ${cfg.dataDir}/plugins)" ]; then
+              if [[ -d ${cfg.dataDir}/plugins && -z "$(ls -A ${cfg.dataDir}/plugins)" ]]; then
                 rm -r "${cfg.dataDir}/plugins"
               fi
 
