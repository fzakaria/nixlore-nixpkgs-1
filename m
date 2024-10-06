From: "mkenkel" <35666729+mkenkel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Apply suggestions from code review
Date: Sun, 06 Oct 2024 20:38:36 +0000
Message-ID: <346943.patch.64fafe6b4894@nixpkgs.nixlore.dev>
In-Reply-To: <346943@nixpkgs.nixlore.dev>
References: <346943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346943/commits/64fafe6b4894c95727fce8bade41a33e0f6ce51b
X-GitHub-Login: mkenkel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the quick turnaround!

Co-authored-by: Daniil Nartsissov <daniilnartsissov@gmail.com>
---
 pkgs/by-name/sa/sarasa-term-nerdfont/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/sa/sarasa-term-nerdfont/package.nix b/pkgs/by-name/sa/sarasa-term-nerdfont/package.nix
index b350a758b6ad..fe9b9d51ff48 100644
--- a/pkgs/by-name/sa/sarasa-term-nerdfont/package.nix
+++ b/pkgs/by-name/sa/sarasa-term-nerdfont/package.nix
@@ -7,10 +7,10 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "sarasa-term-sc-nerd";
-  version = "v1.1.0";
+  version = "1.1.0";
 
   src = fetchurl {
-    url = "https://github.com/laishulu/Sarasa-Term-SC-Nerd/releases/download/${version}/sarasa-term-sc-nerd.ttf.tar.gz";
+    url = "https://github.com/laishulu/Sarasa-Term-SC-Nerd/releases/download/v${version}/sarasa-term-sc-nerd.ttf.tar.gz";
     hash = "sha256-ADS5KTYQMTELd8MjAE+ugEwC5Gr8qDpN5kPirvgogAc=";
   };
 
@@ -27,7 +27,7 @@ stdenvNoCC.mkDerivation rec {
     runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Font based on Sarasa Term SC font.";
     longDescription = "Sarasa Term SC Nerd font is based on Sarasa Term SC font. Nerd fonts
     patch program is modified, Nerd fonts is merged into Sarasa Term SC by this program,
@@ -35,8 +35,8 @@ stdenvNoCC.mkDerivation rec {
 
     This font is especially suitable for Simplified Chinese users to use in terminal or code editor.";
     homepage = "https://github.com/laishulu/Sarasa-Term-SC-Nerd";
-    license = licenses.ofl;
-    maintainers = with maintainers; [ mkenkel ];
-    platforms = platforms.all;
+    license = lib.licenses.ofl;
+    maintainers = with lib.maintainers; [ mkenkel ];
+    platforms = lib.platforms.all;
   };
 }
