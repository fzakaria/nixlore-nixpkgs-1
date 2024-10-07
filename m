From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] bisoncpp: refactor
Date: Mon, 07 Oct 2024 15:16:55 +0000
Message-ID: <347109.patch.712a2bfb5ec2@nixpkgs.nixlore.dev>
In-Reply-To: <347109@nixpkgs.nixlore.dev>
References: <347109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347109/commits/712a2bfb5ec2ec3c35e7af7910b1115d37d4b5d3
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- factor gpl license reference
- nixfmt-rfc-style
- hammer
- finalAttrs
- strictDeps
- runHooks
- no nested with
---
 pkgs/by-name/bi/bisoncpp/package.nix | 69 ++++++++++++++++++----------
 1 file changed, 46 insertions(+), 23 deletions(-)

diff --git a/pkgs/by-name/bi/bisoncpp/package.nix b/pkgs/by-name/bi/bisoncpp/package.nix
index 16d8e13cdfda..9ec7a35fb373 100644
--- a/pkgs/by-name/bi/bisoncpp/package.nix
+++ b/pkgs/by-name/bi/bisoncpp/package.nix
@@ -1,56 +1,79 @@
-{lib, stdenv, fetchurl, fetchFromGitLab
-, yodl, icmake, flexcpp, bobcat
+{
+  lib,
+  bobcat,
+  fetchFromGitLab,
+  fetchurl,
+  flexcpp,
+  icmake,
+  stdenv,
+  yodl,
 }:
-stdenv.mkDerivation rec {
-  pname = "bisonc++";
+
+let
+  gpl = fetchurl {
+    url = "https://www.gnu.org/licenses/old-licenses/gpl-2.0.txt";
+    hash = "sha256-7a72Msu2Q+TnoiFxemxEGkwafJGObk1W3rw9hzmyM/Y=";
+  };
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "bisoncpp";
   version = "6.04.00";
 
   src = fetchFromGitLab {
+    name = "bisoncpp-sources-${finalAttrs.version}";
     domain = "gitlab.com";
     owner = "fbb-git";
     repo = "bisoncpp";
-    rev = "6.04.00";
-    hash = "sha256:0aa9bij4g08ilsk6cgrbgi03vyhqr9fn6j2164sjin93m63212wl";
+    rev = finalAttrs.version;
+    hash = "sha256-lIsghqkj2Sg1MUFIY13KGPo9QHwrP2amphGBR2RcSSk=";
   };
 
   buildInputs = [ bobcat ];
 
-  nativeBuildInputs = [ yodl icmake flexcpp ];
+  nativeBuildInputs = [
+    flexcpp
+    icmake
+    yodl
+  ];
 
-  setSourceRoot = ''
-    sourceRoot="$(echo */bisonc++)"
-  '';
+  sourceRoot = "${finalAttrs.src.name}/bisonc++";
 
-  gpl = fetchurl {
-    url = "https://www.gnu.org/licenses/old-licenses/gpl-2.0.txt";
-    sha256 = "sha256:0hq6i0dm4420825fdm0lnnppbil6z67ls67n5kgjcd912dszjxw1";
-  };
+  strictDeps = true;
 
   postPatch = ''
-    substituteInPlace INSTALL.im --replace /usr $out
+    substituteInPlace INSTALL.im --replace-fail /usr $out
     patchShebangs .
+    substituteInPlace documentation/manual/conditions/gpl.yo \
+      --replace /usr/share/common-licenses/GPL ${gpl}    
     for file in $(find documentation -type f); do
-      substituteInPlace "$file" --replace /usr/share/common-licenses/GPL ${gpl}
-      substituteInPlace "$file" --replace /usr $out
+      substituteInPlace "$file" --replace-warn /usr $out
     done
   '';
 
   buildPhase = ''
+    runHook preBuild
+
     ./build program
     ./build man
     ./build manual
+
+    runHook postBuild
   '';
 
   installPhase = ''
+    runHook preInstall
+
     ./build install x
+
+    runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
+    homepage = "https://fbb-git.gitlab.io/bisoncpp/";
     description = "Parser generator like bison, but it generates C++ code";
+    license = lib.licenses.gpl2Plus;
     mainProgram = "bisonc++";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ raskin ];
-    platforms = platforms.linux;
-    homepage = "https://fbb-git.gitlab.io/bisoncpp/";
+    maintainers = with lib.maintainers; [ raskin AndersonTorres ];
+    platforms = lib.platforms.all;
   };
-}
+})
