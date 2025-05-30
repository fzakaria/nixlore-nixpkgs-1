From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] haskellPackages.selda-json: unbreak
Date: Fri, 30 May 2025 23:46:08 +0000
Message-ID: <412515.patch.a98936ab27a5@nixpkgs.nixlore.dev>
In-Reply-To: <412515@nixpkgs.nixlore.dev>
References: <412515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412515/commits/a98936ab27a547bd78007ba6c7024740374c72e3
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 3e26a0d579fa..c71837d5b8f4 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1045,8 +1045,9 @@ self: super:
               }
               + "/${name}";
             # 2025-04-09: jailbreak to allow bytestring >= 0.12, text >= 2.1
+            jailbreak = true;
             # Note: jailbreak ignores constraints under an if(flag)
-            postPatch = ''
+            postPatch = lib.optionalString (name == "selda-sqlite") ''
               check_sed() {
                 if ! test -s "$1"; then
                   echo "sed: pattern '$2' doesn't match anything" >&2
@@ -1054,10 +1055,8 @@ self: super:
                 fi
               }
               sed -i ${name}.cabal \
-                -e 's/\(bytestring\) .*/\1/w c1' \
-                -e 's/\(text\) .*/\1/w c2'
+                -e 's/\(bytestring\) .*/\1,/w c1'
               check_sed c1 'bytestring .*'
-              check_sed c2 'text .*'
             '';
           }) super.${name};
       in
