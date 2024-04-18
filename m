From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coz: 0.2.1 -> 0.2.2
Date: Thu, 18 Apr 2024 03:27:29 +0000
Message-ID: <304964.patch.418df51a864e@nixpkgs.nixlore.dev>
In-Reply-To: <304964@nixpkgs.nixlore.dev>
References: <304964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304964/commits/418df51a864ea7c56814e6a903e95a22b7b8409c
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/plasma-umass/coz/compare/0.2.1...0.2.2
---
 .../tools/analysis/coz/default.nix            | 36 +++++++------------
 1 file changed, 12 insertions(+), 24 deletions(-)

diff --git a/pkgs/development/tools/analysis/coz/default.nix b/pkgs/development/tools/analysis/coz/default.nix
index 2938a60b46de..b6fd201c3653 100644
--- a/pkgs/development/tools/analysis/coz/default.nix
+++ b/pkgs/development/tools/analysis/coz/default.nix
@@ -1,51 +1,39 @@
-{ lib, stdenv
+{ lib
+, stdenv
+, docutils
 , fetchFromGitHub
 , libelfin
 , ncurses
+, pkg-config
 , python3
-, python3Packages
-, makeWrapper
 }:
 stdenv.mkDerivation rec {
   pname = "coz";
-  version = "0.2.1";
+  version = "0.2.2";
 
   src = fetchFromGitHub {
     owner = "plasma-umass";
     repo = "coz";
     rev = version;
-    sha256 = "0val36yw987b1558iiyk3nqg0yy5k9y5wh49v91zj3cs58mmfyhc";
+    hash = "sha256-tvFXInxjodB0jEgEKgnOGapiVPomBG1hvrhYtG2X5jI=";
   };
 
   postPatch = ''
-    sed -i -e '/pid_t gettid/,+2d' libcoz/ccutil/thread.h
-  '';
-
-  postConfigure = ''
-    # This is currently hard-coded. Will be fixed in the next release.
-    sed -e "s|/usr/lib/|$out/lib/|" -i ./coz
+    substituteInPlace coz --replace-warn "python2.7" "python3"
   '';
 
   nativeBuildInputs = [
-    ncurses
-    makeWrapper
-    python3Packages.wrapPython
+    docutils
+    ncurses # tput
+    pkg-config
   ];
 
   buildInputs = [
     libelfin
-    (python3.withPackages (p: [ p.docutils ]))
+    python3
   ];
 
-  installPhase = ''
-    mkdir -p $out/share/man/man1
-    make install prefix=$out
-
-    # fix executable includes
-    chmod -x $out/include/coz.h
-
-    wrapPythonPrograms
-  '';
+  makeFlags = [ "prefix=${placeholder "out"}" ];
 
   meta = {
     homepage = "https://github.com/plasma-umass/coz";
