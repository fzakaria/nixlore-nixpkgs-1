From: "summersamara" <126388106+summersamara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/13] Use postPatch instead of prePatch to apply fix
Date: Sun, 14 Jul 2024 18:27:43 +0000
Message-ID: <327172.patch.bec44da823f7@nixpkgs.nixlore.dev>
In-Reply-To: <327172@nixpkgs.nixlore.dev>
References: <327172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327172/commits/bec44da823f7acda7b7b744036cd80ba58d14777
X-GitHub-Login: summersamara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/by-name/vi/visual-hexdiff/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vi/visual-hexdiff/package.nix b/pkgs/by-name/vi/visual-hexdiff/package.nix
index 24adfd6f4a89..862c2b05bd19 100644
--- a/pkgs/by-name/vi/visual-hexdiff/package.nix
+++ b/pkgs/by-name/vi/visual-hexdiff/package.nix
@@ -13,10 +13,10 @@ stdenv.mkDerivation {
     url = "mirror://ubuntu/pool/universe/h/hexdiff/hexdiff_0.0.53.orig.tar.gz";
     sha256 = "sha256-M1bmkW63pHlfl9zNWEq0EGN1rpVGo+BTUKM9ot4HWqo=";
   };
-# Fix compiler error that wants a string literal as format string for `wprintw`
-  prePatch = ''
+  postPatch = ''
+  	# Fix compiler error that wants a string literal as format string for `wprintw`
     substituteInPlace sel_file.c \
-      --replace 'wprintw(win, txt_aide_fs[foo]);' 'wprintw(win, "%s", txt_aide_fs[foo]);'
+      --replace-fail 'wprintw(win, txt_aide_fs[foo]);' 'wprintw(win, "%s", txt_aide_fs[foo]);'
   '';
 
   patches = [
