From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] texlive: fix/remove broken symlinks
Date: Fri, 31 Jan 2025 14:35:44 +0000
Message-ID: <378286.patch.9265d7bcd324@nixpkgs.nixlore.dev>
In-Reply-To: <378286@nixpkgs.nixlore.dev>
References: <378286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378286/commits/9265d7bcd324019245c4969cd2c5c960a8d18f2f
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/tex/texlive/bin.nix | 30 +++++++++++++++++-----
 1 file changed, 23 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/typesetting/tex/texlive/bin.nix b/pkgs/tools/typesetting/tex/texlive/bin.nix
index 58b35678ddd6..ec515dc611d0 100644
--- a/pkgs/tools/typesetting/tex/texlive/bin.nix
+++ b/pkgs/tools/typesetting/tex/texlive/bin.nix
@@ -222,6 +222,10 @@ let
           else
             mkdir -p "''${!package}"/bin
             mv "$out/bin/$bin" "''${!package}"/bin/
+            if [[ -e "$out/share/texmf-dist/scripts/$bin" ]] ; then
+              mkdir -p "''${!package}"/share/texmf-dist/scripts
+              mv "$out/share/texmf-dist/scripts/$bin" "''${!package}"/share/texmf-dist/scripts/
+            fi
           fi
         else
           echo "WARNING: no output known for binary '$bin', leaving in 'out'"
@@ -332,16 +336,24 @@ rec {
 
     # TODO: perhaps improve texmf.cnf search locations
     postInstall =
-      # remove redundant texmf-dist (content provided by TeX Live packages)
-      ''
-        rm -fr "$out"/share/texmf-dist
-      ''
       # install himktables in separate output for use in cross compilation
-      + ''
+      ''
         mkdir -p $dev/bin
         cp texk/web2c/.libs/himktables $dev/bin/himktables
       ''
-      + common.moveBins;
+      + common.moveBins
+      # remove redundant texmf-dist (content provided by TeX Live packages)
+      + ''
+        rm -frv "$out"/share/texmf-dist
+
+        mkdir -p "${placeholder "psutils"}"/share/texmf-dist/scripts/psutils
+        cp texk/psutils/{extractres.pl,includeres.pl,psjoin.pl} "${placeholder "psutils"}"/share/texmf-dist/scripts/psutils
+      ''
+      # remove broken symlinks
+      + ''
+        rm "$out"/bin/{eptex,ptex,uptex}
+        rm "${placeholder "ptex"}"/bin/{pbibtex,pdvitype,ppltotf,ptftopl}
+      '';
 
     passthru = { inherit version buildInputs; };
 
@@ -501,7 +513,11 @@ rec {
         "tie"
         "web"
       ];
-    postInstall = common.moveBins;
+    postInstall =
+      common.moveBins
+      + ''
+        rm "${placeholder "ptex"}"/bin/{pbibtex,pdvitype,ppltotf,ptftopl}
+      '';
   };
 
   chktex = stdenv.mkDerivation {
