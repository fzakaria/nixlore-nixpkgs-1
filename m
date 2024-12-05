From: "stevelr" <stevelr.git@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] changed timeout back to 30 seconds to match original
Date: Thu, 05 Dec 2024 22:17:20 +0000
Message-ID: <362218.patch.d3fb8936d823@nixpkgs.nixlore.dev>
In-Reply-To: <362218@nixpkgs.nixlore.dev>
References: <362218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362218/commits/d3fb8936d82394d013877bd3645afee86f0f49b1
X-GitHub-Login: stevelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: stevelr <stevelr.git@pm.me>
---
 nixos/modules/services/security/kanidm.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/security/kanidm.nix b/nixos/modules/services/security/kanidm.nix
index b4de4c13fe50..2b4d38cf99c8 100644
--- a/nixos/modules/services/security/kanidm.nix
+++ b/nixos/modules/services/security/kanidm.nix
@@ -194,7 +194,7 @@ let
 
     count=0
     while [[ ! "$(health_check)" =~ 'true' ]]; do
-      if [ $((count++)) -ge 15 ]; then
+      if [ $((count++)) -ge 30 ]; then
         echo "Giving up after at least $count seconds ..."
         exit 1
       fi
