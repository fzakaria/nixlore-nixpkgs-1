From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 100/100] haskellPackages.selda-json: unbreak
Date: Sun, 01 Jun 2025 21:39:14 +0000
Message-ID: <413046.patch.194cbf4a0895@nixpkgs.nixlore.dev>
In-Reply-To: <413046@nixpkgs.nixlore.dev>
References: <413046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413046/commits/194cbf4a0895705600d67f5c98c9e2e0a1654811
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index e2e629424f94..9b85d839e7aa 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1099,9 +1099,11 @@ with haskellLib;
               }
               sed -i ${name}.cabal \
                 -e 's/\(bytestring\) .*/\1/w c1' \
-                -e 's/\(text\) .*/\1/w c2'
+                -e 's/\(text\) .*/\1/w c2' \
+                -e 's/\(aeson\) .*/\1/w c3'
               check_sed c1 'bytestring .*'
               check_sed c2 'text .*'
+              ${lib.optionalString (name == "selda-json") "check_sed c3 'aeson .*'"}
             '';
           }) super.${name};
       in
