From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_roboto:_keep_the_original_font_=E2=80=98modified?= =?utf-8?q?=E2=80=99_timestamp?=
Date: Thu, 27 Feb 2025 02:53:51 +0000
Message-ID: <385453.patch.bb8b838a0a1e@nixpkgs.nixlore.dev>
In-Reply-To: <385453@nixpkgs.nixlore.dev>
References: <385453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385453/commits/bb8b838a0a1ec195a97d94e488ad804872575738
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the option --no-recalc-timestamp, ttx uses the mtime of the font
file when generating the
timestamp (https://github.com/fonttools/fonttools/blob/b86a36fa46383947330f309121ec1b0feaf391ab/Lib/fontTools/ttx.py#L329),
resulting in an unreproducible package.
---
 pkgs/by-name/ro/roboto/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ro/roboto/package.nix b/pkgs/by-name/ro/roboto/package.nix
index b2b7880f9726..fe4a666fbc6a 100644
--- a/pkgs/by-name/ro/roboto/package.nix
+++ b/pkgs/by-name/ro/roboto/package.nix
@@ -30,7 +30,7 @@ stdenvNoCC.mkDerivation rec {
       ttx -v -o $fontname.xml $file
       substituteInPlace $fontname.xml \
         --replace-fail "<usWidthClass value=\"5\"/>" "<usWidthClass value=\"3\"/>"
-      ttx $fontname.xml -o $fontname.ttf
+      ttx --no-recalc-timestamp $fontname.xml -o $fontname.ttf
     done
 
     install -Dm644 *.ttf -t $out/share/fonts/truetype
