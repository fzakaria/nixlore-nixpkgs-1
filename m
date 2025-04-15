From: "Anton Mosich" <anton@mosich.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] trackballs: fix build
Date: Tue, 15 Apr 2025 08:05:38 +0000
Message-ID: <398793.patch.aff8243f340a@nixpkgs.nixlore.dev>
In-Reply-To: <398793@nixpkgs.nixlore.dev>
References: <398793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398793/commits/aff8243f340a53938c209ec8e2e8ffe7262d62b1
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On the update of SDL2_ttf from 2.22.0 -> 2.24.0, trackballs got broken. The
relevant commit in SDL2_ttf is 22347419ee08e49d77411c680f15e314ef870ab7,
which renamed the struct _TTF_Font to TTF_Font.
---
 pkgs/by-name/tr/trackballs/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/tr/trackballs/package.nix b/pkgs/by-name/tr/trackballs/package.nix
index 1b21058149a1..c01235a7a806 100644
--- a/pkgs/by-name/tr/trackballs/package.nix
+++ b/pkgs/by-name/tr/trackballs/package.nix
@@ -25,6 +25,10 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-JKSiNe5mu8rRztUhduGFY6IsSMx6VyBqKcGO5EssI+8=";
   };
 
+  postPatch = ''
+    substituteInPlace src/glHelp.h --replace-fail _TTF_Font TTF_Font
+  '';
+
   nativeBuildInputs = [ cmake ];
   buildInputs = [
     zlib
