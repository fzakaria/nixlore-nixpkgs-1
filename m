From: "Matt C" <matthew.compton@mymail.champlain.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Apply suggestions from code review (using lib)
Date: Wed, 02 Oct 2024 11:35:38 +0000
Message-ID: <345912.patch.23f5ea2e4afb@nixpkgs.nixlore.dev>
In-Reply-To: <345912@nixpkgs.nixlore.dev>
References: <345912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345912/commits/23f5ea2e4afb5be8844c0a69f161da4d679b3839
X-GitHub-Login: SomethingGeneric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Bot_wxt1221 <3264117476@qq.com>
---
 pkgs/by-name/sc/screen-pipe/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sc/screen-pipe/package.nix b/pkgs/by-name/sc/screen-pipe/package.nix
index deef369841cd..2582286d326e 100644
--- a/pkgs/by-name/sc/screen-pipe/package.nix
+++ b/pkgs/by-name/sc/screen-pipe/package.nix
@@ -78,11 +78,11 @@ rustPlatform.buildRustPackage rec {
 
   doCheck = false; # Tests fail to build
 
-  meta = with lib; {
+  meta = {
     description = "Personalized AI powered by what you've seen, said, or heard";
     homepage = "https://github.com/mediar-ai/screen-pipe";
-    license = licenses.mit;
-    maintainers = with maintainers; [ dit7ya ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ dit7ya ];
     mainProgram = "screen-pipe";
   };
 }
