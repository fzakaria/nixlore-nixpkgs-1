From: "Steffen Vogel" <post@steffenvogel.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] ethercat: make building of documentation optional
Date: Tue, 09 Apr 2024 22:49:05 +0000
Message-ID: <302959.patch.da57d7998d6f@nixpkgs.nixlore.dev>
In-Reply-To: <302959@nixpkgs.nixlore.dev>
References: <302959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302959/commits/da57d7998d6f3b3b8e009f53050f062ad77bf291
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/et/ethercat/common.nix  | 29 +++++++++++-----
 pkgs/by-name/et/ethercat/package.nix | 51 ++++++++++++++++------------
 2 files changed, 50 insertions(+), 30 deletions(-)

diff --git a/pkgs/by-name/et/ethercat/common.nix b/pkgs/by-name/et/ethercat/common.nix
index 829786a1ae5d..06560e1f4a65 100644
--- a/pkgs/by-name/et/ethercat/common.nix
+++ b/pkgs/by-name/et/ethercat/common.nix
@@ -5,19 +5,32 @@
   gitUpdater,
   autoreconfHook,
   pkg-config,
+  withDocs ? false,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "ethercat";
   version = "1.6.2";
 
-  src = fetchFromGitLab {
-    owner = "etherlab.org";
-    repo = "ethercat";
-    rev = "refs/tags/${finalAttrs.version}";
-    hash = "sha256-NgRyvNvHy04jr7ieOscBYULRdWJ7YuHbuYbRrSfXYRU=";
-    fetchSubmodules = true;
-    leaveDotGit = true;
-  };
+  src = fetchFromGitLab (
+    {
+      owner = "etherlab.org";
+      repo = "ethercat";
+      rev = "refs/tags/${finalAttrs.version}";
+
+    }
+    // (
+      if withDocs then
+        {
+          hash = "sha256-b04T33eYmlCkLE+bVdYkUGtNaQDUZ+xlDdXM2w3Me3k=";
+          fetchSubmodules = true;
+          leaveDotGit = true;
+        }
+      else
+        {
+          hash = "sha256-NgRyvNvHy04jr7ieOscBYULRdWJ7YuHbuYbRrSfXYRU=";
+        }
+    )
+  );
 
   configureFlags = [
     # Features
diff --git a/pkgs/by-name/et/ethercat/package.nix b/pkgs/by-name/et/ethercat/package.nix
index af2027f71a89..31f4aed1bfb5 100644
--- a/pkgs/by-name/et/ethercat/package.nix
+++ b/pkgs/by-name/et/ethercat/package.nix
@@ -1,18 +1,23 @@
 {
   autoreconfHook,
   callPackage,
+  git,
+  lib,
+  systemdMinimal,
+
+  # For docs
   doxygen,
   fig2dev,
-  git,
   graphviz,
   inkscape,
-  lib,
   python3,
-  systemdMinimal,
   texlive,
+
+  # Options
+  withDocs ? false,
 }:
 let
-  common = callPackage ./common.nix { };
+  common = callPackage ./common.nix { inherit withDocs; };
 
   tex = texlive.combine {
     inherit (texlive)
@@ -32,22 +37,23 @@ common.overrideAttrs (
   finalAttrs: previousAttrs: {
     buildInputs = [ systemdMinimal ];
 
-    nativeBuildInputs = previousAttrs.nativeBuildInputs ++ [
-      doxygen
-      fig2dev
-      python3
-      inkscape
-      graphviz
-      tex
-      git
-    ];
+    nativeBuildInputs =
+      previousAttrs.nativeBuildInputs
+      ++ lib.optionals withDocs [
+        doxygen
+        fig2dev
+        python3
+        inkscape
+        graphviz
+        tex
+        git
+      ];
 
     outputs = [
       "bin"
       "dev"
-      "doc"
       "out"
-    ];
+    ] ++ lib.optionals withDocs [ "doc" ];
 
     configureFlags = previousAttrs.configureFlags ++ [
       "--enable-tool=yes"
@@ -57,28 +63,29 @@ common.overrideAttrs (
     ];
 
     # See: https://gitlab.com/etherlab.org/ethercat/-/blob/6e8119b95563ba955954a68e5e2f4f3f861ac72e/.gitlab-ci.yml#L117
-    postPatch = ''
+    postPatch = lib.optionalString withDocs ''
       git show -s --format="\def\revision{%h}\def\gitversion{%(describe)}\def\gittag{%(describe:abbrev=0)}\def\gitauthor{%an}\def\isodate#1-#2-#3x{\day=#3 \month=#2 \year=#1}\isodate %csx" HEAD > documentation/git.tex
     '';
 
-    postInstall = ''
-      mkdir -p $doc
-
+    postBuild = lib.optionalString withDocs ''
       echo "Build Doxygen docs"
       make doc
-      cp -r doxygen-output/html $doc/html
 
       echo "Build Doxygen LaTeX docs"
       make -C doxygen-output/latex
-      cp -r doxygen-output/latex/refman.pdf $doc/ethercat_ref.pdf
 
       echo "Build LateX manual"
       mkdir -p documentation/external
       make -C documentation
       make -C documentation index
       make -C documentation
+    '';
 
-      cp documentation/*.pdf $doc
+    postInstall = lib.optionalString withDocs ''
+      mkdir -p $doc/share/doc/
+      cp -r doxygen-output/html $doc/share/doc/html
+      cp -r doxygen-output/latex/refman.pdf $doc/share/doc/ethercat_ref.pdf
+      cp documentation/*.pdf $doc/share/doc/
     '';
 
     postFixup = ''
