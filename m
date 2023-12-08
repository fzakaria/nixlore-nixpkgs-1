From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] lib.callPackageWith: Optimize levenshtein sort
Date: Fri, 08 Dec 2023 22:36:31 +0000
Message-ID: <273018.patch.0bb4c53b2ebe@nixpkgs.nixlore.dev>
In-Reply-To: <273018@nixpkgs.nixlore.dev>
References: <273018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273018/commits/0bb4c53b2ebe10f3e25a849a5c21593cea8593a3
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably not significant because of the limits already applied.
This is mostly cleanup.

(cherry picked from commit 016993237f083abba26f436eb201ac35ecc3ebd3)
---
 lib/customisation.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index 08fc5db0614d..2bf9935a80ba 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -162,7 +162,7 @@ rec {
         # levenshteinAtMost is only fast for 2 or less.
         (lib.filter (lib.strings.levenshteinAtMost 2 arg))
         # Put strings with shorter distance first
-        (lib.sort (x: y: lib.strings.levenshtein x arg < lib.strings.levenshtein y arg))
+        (lib.sortOn (lib.strings.levenshtein arg))
         # Only take the first couple results
         (lib.take 3)
         # Quote all entries
