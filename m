From: "Jeff Spiers" <jeff@cusk.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] fix: specifically exclude offending 'dangerous link' from being extracted for .dmg archive
Date: Wed, 04 Dec 2024 23:45:12 +0000
Message-ID: <361912.patch.271bbf0739aa@nixpkgs.nixlore.dev>
In-Reply-To: <361912@nixpkgs.nixlore.dev>
References: <361912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361912/commits/271bbf0739aa9e29668dd6938f5fddf1b93575d6
X-GitHub-Login: jspiers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jo/joplin-desktop/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/jo/joplin-desktop/package.nix b/pkgs/by-name/jo/joplin-desktop/package.nix
index 003488c9393a..378252cc5bf5 100644
--- a/pkgs/by-name/jo/joplin-desktop/package.nix
+++ b/pkgs/by-name/jo/joplin-desktop/package.nix
@@ -68,7 +68,7 @@ let
 
     unpackPhase = ''
       runHook preUnpack
-      7zz x $src || true
+      7zz x -x'!Joplin ${version}/Applications' $src
       runHook postUnpack
     '';
 
