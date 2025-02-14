From: "Sophie Taylor" <sophie@spacekitteh.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kanidm: Fix timeout from endless loop when provisioning
Date: Fri, 14 Feb 2025 04:35:29 +0000
Message-ID: <381954.patch.ad55bb968869@nixpkgs.nixlore.dev>
In-Reply-To: <381954@nixpkgs.nixlore.dev>
References: <381954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381954/commits/ad55bb96886971d106a144e2b7aac91916838513
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/kanidm.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/security/kanidm.nix b/nixos/modules/services/security/kanidm.nix
index a54471c0b956..d8ea6f4cc14b 100644
--- a/nixos/modules/services/security/kanidm.nix
+++ b/nixos/modules/services/security/kanidm.nix
@@ -196,7 +196,7 @@ let
         echo "Tried for at least 30 seconds, giving up..."
         exit 1
       fi
-      count=$((count++))
+      count=$((++count))
     done
 
     ${recoverIdmAdmin}
