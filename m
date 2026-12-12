From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] latex2html: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 11:40:59 +0000
Message-ID: <601271.patch.fb2f5ccb65b9@nixpkgs.nixlore.dev>
In-Reply-To: <601271@nixpkgs.nixlore.dev>
References: <601271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601271/commits/fb2f5ccb65b9188c0473c0c3f1c1bc122161fbf7
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/latex2html/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/la/latex2html/package.nix b/pkgs/by-name/la/latex2html/package.nix
index b2ff5ba4df73..a4ccc9907360 100644
--- a/pkgs/by-name/la/latex2html/package.nix
+++ b/pkgs/by-name/la/latex2html/package.nix
@@ -20,6 +20,9 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-xylIU2GY/1t9mA8zJzEjHwAIlvVxZmUAUdQ/IXEy+Wg=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   buildInputs = [
     ghostscript
     netpbm
@@ -28,13 +31,16 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ makeWrapper ];
 
+  # Host perl, gs and netpbm tools, which are not on PATH
   configurePhase = ''
     runHook preConfigure
 
     ./configure \
       --prefix="$out" \
       --without-mktexlsr \
-      --with-texpath=$out/share/texmf/tex/latex/html
+      --with-texpath=$out/share/texmf/tex/latex/html \
+      --with-perl=${lib.getExe perl} \
+      --with-extrapath=${lib.getBin ghostscript}/bin:${lib.getBin netpbm}/bin
 
     runHook postConfigure
   '';
