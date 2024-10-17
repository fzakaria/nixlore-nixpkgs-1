From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] coz: 0.2.1 -> 0.2.2
Date: Thu, 17 Oct 2024 04:44:07 +0000
Message-ID: <349202.patch.32bfb8144402@nixpkgs.nixlore.dev>
In-Reply-To: <349202@nixpkgs.nixlore.dev>
References: <349202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349202/commits/32bfb8144402363b4d18813c72724f2f3db0e222
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coz/package.nix | 52 +++++++++++++++------------------
 1 file changed, 24 insertions(+), 28 deletions(-)

diff --git a/pkgs/by-name/co/coz/package.nix b/pkgs/by-name/co/coz/package.nix
index 3bf4826b4dad..b6febad074cb 100644
--- a/pkgs/by-name/co/coz/package.nix
+++ b/pkgs/by-name/co/coz/package.nix
@@ -1,50 +1,46 @@
-{ lib, stdenv
-, fetchFromGitHub
-, libelfin
-, ncurses
-, python3
-, python3Packages
-, makeWrapper
+{
+  lib,
+  docutils,
+  fetchFromGitHub,
+  libelfin,
+  ncurses,
+  pkg-config,
+  python3Packages,
+  makeWrapper,
 }:
-stdenv.mkDerivation rec {
+
+python3Packages.buildPythonApplication rec {
   pname = "coz";
-  version = "0.2.1";
+  version = "0.2.2";
+  pyproject = false; # Built with make
 
   src = fetchFromGitHub {
     owner = "plasma-umass";
     repo = "coz";
     rev = version;
-    hash = "sha256-DHpXKyqaDflD2olAXnyaxXvwsB3Tx4hKCeugxL0ZVG0=";
+    hash = "sha256-tvFXInxjodB0jEgEKgnOGapiVPomBG1hvrhYtG2X5jI=";
   };
 
-  postPatch = ''
-    sed -i -e '/pid_t gettid/,+2d' libcoz/ccutil/thread.h
-  '';
-
-  postConfigure = ''
-    # This is currently hard-coded. Will be fixed in the next release.
-    sed -e "s|/usr/lib/|$out/lib/|" -i ./coz
-  '';
-
   nativeBuildInputs = [
+    pkg-config
     ncurses
-    makeWrapper
-    python3Packages.wrapPython
+    docutils
   ];
 
   buildInputs = [
+    ncurses
     libelfin
-    (python3.withPackages (p: [ p.docutils ]))
   ];
 
-  installPhase = ''
-    mkdir -p $out/share/man/man1
-    make install prefix=$out
+  dependencies = [ python3Packages.docutils ];
 
-    # fix executable includes
-    chmod -x $out/include/coz.h
+  makeFlags = [ "prefix=${placeholder "out"}" ];
 
-    wrapPythonPrograms
+  strictDeps = true;
+
+  # fix executable includes
+  postInstall = ''
+    chmod -x $out/include/coz.h
   '';
 
   meta = {
