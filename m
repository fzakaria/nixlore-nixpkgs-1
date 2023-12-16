From: "Ivan Timokhin" <nixpkgs@ivan.timokhin.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] junicode: 2.205 -> 2.206
Date: Sat, 16 Dec 2023 20:15:30 +0000
Message-ID: <274809.patch.b2429f864b07@nixpkgs.nixlore.dev>
In-Reply-To: <274809@nixpkgs.nixlore.dev>
References: <274809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274809/commits/b2429f864b07ac8a2d238fb7316d1178cfe91de5
X-GitHub-Login: ivan-timokhin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog:
https://github.com/psb1558/Junicode-font/releases/tag/v2.206

TeX package documentation is now part of the main manual, so no
separate texdoc output anymore.
---
 pkgs/data/fonts/junicode/default.nix | 15 +++------------
 1 file changed, 3 insertions(+), 12 deletions(-)

diff --git a/pkgs/data/fonts/junicode/default.nix b/pkgs/data/fonts/junicode/default.nix
index 1715dce9bba0..1bc12ad70abb 100644
--- a/pkgs/data/fonts/junicode/default.nix
+++ b/pkgs/data/fonts/junicode/default.nix
@@ -2,14 +2,14 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "junicode";
-  version = "2.205";
+  version = "2.206";
 
   src = fetchzip {
     url = "https://github.com/psb1558/Junicode-font/releases/download/v${version}/Junicode_${version}.zip";
-    hash = "sha256-/9vkc6Ic3xyfpKEE64dBpoVM/gcRsLnAcrZWie9lNa4=";
+    hash = "sha256-oOKg85Yz5/2/pvwjVqeQXE8xE7X+QJvPYwYN+E18oEc=";
   };
 
-  outputs = [ "out" "doc" "tex" "texdoc" ];
+  outputs = [ "out" "doc" "tex" ];
 
   patches = [ ./tex-font-path.patch ];
 
@@ -33,15 +33,6 @@ stdenvNoCC.mkDerivation rec {
     install -Dm 444 -t $tex/tex/latex/junicode TeX/junicode.sty
     install -Dm 444 -t $tex/tex/latex/junicodevf TeX/junicodevf.{sty,lua}
 
-    install -Dm 444 -t $texdoc/doc/tex/latex/junicode TeX/junicode-package.pdf
-    install -Dm 444 -t $texdoc/doc/tex/latex/junicodevf TeX/junicodevf-package.pdf
-
-    cat >$texdoc/doc/tex/latex/junicode/nix-font-note.txt <<EOF
-    The style file is patched to refer directly to the corresponding
-    font files; thus, contrary to the documentation, the fonts
-    do *not* have to be installed globally.
-    EOF
-
     runHook postInstall
   '';
 
