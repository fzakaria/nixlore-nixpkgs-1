From: "Steffen Vogel" <post@steffenvogel.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] ethercat: package documentation
Date: Tue, 09 Apr 2024 22:49:02 +0000
Message-ID: <302959.patch.7131e294e36e@nixpkgs.nixlore.dev>
In-Reply-To: <302959@nixpkgs.nixlore.dev>
References: <302959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302959/commits/7131e294e36e9cf17f2032eb1e4113b8568d6adc
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/et/ethercat/package.nix | 42 ++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)

diff --git a/pkgs/by-name/et/ethercat/package.nix b/pkgs/by-name/et/ethercat/package.nix
index de80d14438a5..3876412f69b0 100644
--- a/pkgs/by-name/et/ethercat/package.nix
+++ b/pkgs/by-name/et/ethercat/package.nix
@@ -7,6 +7,13 @@
   gitUpdater,
   pkg-config,
   systemdMinimal,
+  doxygen,
+  fig2dev,
+  python3,
+  inkscape,
+  graphviz,
+  texlive,
+  git,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "ethercat";
@@ -17,6 +24,8 @@ stdenv.mkDerivation (finalAttrs: {
     repo = "ethercat";
     rev = "refs/tags/${finalAttrs.version}";
     hash = "sha256-NgRyvNvHy04jr7ieOscBYULRdWJ7YuHbuYbRrSfXYRU=";
+    fetchSubmodules = true;
+    leaveDotGit = true;
   };
 
   separateDebugInfo = true;
@@ -31,6 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
   outputs = [
     "bin"
     "dev"
+    "doc"
   ];
 
   configureFlags = [
@@ -58,6 +68,38 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru.updateScript = gitUpdater { };
 
+  # See: https://gitlab.com/etherlab.org/ethercat/-/blob/6e8119b95563ba955954a68e5e2f4f3f861ac72e/.gitlab-ci.yml#L117
+  postPatch = ''
+    git show -s --format="\def\revision{%h}\def\gitversion{%(describe)}\def\gittag{%(describe:abbrev=0)}\def\gitauthor{%an}\def\isodate#1-#2-#3x{\day=#3 \month=#2 \year=#1}\isodate %csx" HEAD > documentation/git.tex
+  '';
+
+  postInstall = ''
+    mkdir -p $doc
+
+    echo "Build Doxygen docs"
+    make doc
+    cp -r doxygen-output/html $doc/html
+
+    echo "Build Doxygen LaTeX docs"
+    make -C doxygen-output/latex
+    cp -r doxygen-output/latex/refman.pdf $doc/ethercat_ref.pdf
+
+    echo "Build LateX manual"
+    mkdir -p documentation/external
+    make -C documentation
+    make -C documentation index
+    make -C documentation
+
+    cp documentation/*.pdf $doc
+  '';
+
+  postFixup = ''
+    mv $out/{share,lib,etc} $bin
+    find $out
+    echo
+    find $bin
+  '';
+
   meta = with lib; {
     description = "IgH EtherCAT Master for Linux";
     homepage = "https://etherlab.org/ethercat";
