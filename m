From: "Summer Tea" <zestypurple@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] newcomputermodern: 6.0.0 -> 7.0.2
Date: Mon, 16 Jun 2025 10:46:53 +0000
Message-ID: <417208.patch.d0e93a618d83@nixpkgs.nixlore.dev>
In-Reply-To: <417208@nixpkgs.nixlore.dev>
References: <417208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417208/commits/d0e93a618d83448ec3c05aab9046e27a6045637a
X-GitHub-Login: acuteaangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog:
- Version 7.0.2
  - Fontspec files reworked to fully support slshape and scshape in
    all text faces.
  - Additional fontspec files for Mono-Regular+Book to cover the missing
    Oblique Mono fonts.
  - Some more kerning for upright partialdiff and some capital letters.
- Version 7.0.1
  - Math kerning introduced for Latin Italic Math Capitals and Capital
    Calligraphics with period and comma.
  - Several metrics bug fixes.
- Version 7.0.0
  - Added NewCMSansMath-Regular
  - Sans letters used for math variables are a new design (and not the
    original with a slant) so they really look as variables!
  - NewCM mathbb/symbb symbols in Sans have been reworked to match the
    Sans design in both style and wight.
  - Same goes for mathcal/symcal letters.
  - Math Kerning has been introduced in ALL math fonts to compensate for
    bad spacing especially of the index of mathcal/symcal letters.
  - Added ss06 and ss07 to be selected for auto middle beta and theta in Greek.
  - The kerning of Greek Oblique block has been greatly improved;
    "theorem" statements now look much better.
  - testmath-newcm.tex/pdf has been added to the documentation from the
    AMS bundle to showcase the new SansMath font.

Full changelog available at:
https://mirrors.rit.edu/CTAN/fonts/newcomputermodern/README
---
 pkgs/by-name/ne/newcomputermodern/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/newcomputermodern/package.nix b/pkgs/by-name/ne/newcomputermodern/package.nix
index 029519211241..47dc34fef7ba 100644
--- a/pkgs/by-name/ne/newcomputermodern/package.nix
+++ b/pkgs/by-name/ne/newcomputermodern/package.nix
@@ -8,12 +8,12 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "newcomputermodern";
-  version = "6.0.0";
+  version = "7.0.2";
 
   src = fetchgit {
     url = "https://git.gnu.org.ua/newcm.git";
     rev = finalAttrs.version;
-    hash = "sha256-AMzEytBn9PbyYFNJ2CMPg8ejsL3eFhY+eZHXShaLG9E=";
+    hash = "sha256-J2k3gbQgmb+hsIYQi+kCccejrNccHryuC140rNwNPTQ=";
   };
 
   nativeBuildInputs = [ fontforge ];
