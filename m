From: "Angel J" <78835633+Iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/24] Update pkgs/data/icons/kuyen-icon-theme/default.nix
Date: Sun, 14 Jan 2024 06:28:21 +0000
Message-ID: <280874.patch.d2f707bb5d8e@nixpkgs.nixlore.dev>
In-Reply-To: <280874@nixpkgs.nixlore.dev>
References: <280874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280874/commits/d2f707bb5d8e912172fa3b6feba810c3effb859a
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: h7x4 <h7x4@nani.wtf>
---
 pkgs/data/icons/kuyen-icon-theme/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/data/icons/kuyen-icon-theme/default.nix b/pkgs/data/icons/kuyen-icon-theme/default.nix
index 20c19b849258..8c3ea9e3c65e 100644
--- a/pkgs/data/icons/kuyen-icon-theme/default.nix
+++ b/pkgs/data/icons/kuyen-icon-theme/default.nix
@@ -14,8 +14,12 @@ stdenvNoCC.mkDerivation rec {
   dontDropIconThemeCache = true;
 
   installPhase = ''
+    runHook preInstall
+  
     mkdir -p $out/share/icons/kuyen-icons
     cp -r * $out/share/icons/kuyen-icons
+    
+    runHook postInstall
   '';
 
   meta = with lib; {
