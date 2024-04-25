From: "Elliot Cameron" <3noch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fortune: fix removal of men-women database
Date: Thu, 25 Apr 2024 19:18:03 +0000
Message-ID: <306842.patch.06156f4427b7@nixpkgs.nixlore.dev>
In-Reply-To: <306842@nixpkgs.nixlore.dev>
References: <306842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306842/commits/06156f4427b748d4f9be7d377cd66beaafb66dd5
X-GitHub-Login: 3noch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And get rid of `-f` which masked the failure.
---
 pkgs/tools/misc/fortune/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/fortune/default.nix b/pkgs/tools/misc/fortune/default.nix
index 91afc1f76fd6..516cfc201eb8 100644
--- a/pkgs/tools/misc/fortune/default.nix
+++ b/pkgs/tools/misc/fortune/default.nix
@@ -37,7 +37,7 @@ stdenv.mkDerivation rec {
   '') ];
 
   postFixup = lib.optionalString (!withOffensive) ''
-    rm -f $out/share/fortunes/men-women*
+    rm $out/share/games/fortunes/men-women*
   '';
 
   meta = with lib; {
