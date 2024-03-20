From: "Tsunami Noai" <spam@falseblue.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Update taskopen to version v2.0.1 using nim
Date: Wed, 20 Mar 2024 14:52:41 +0000
Message-ID: <297473.patch.45983b35460a@nixpkgs.nixlore.dev>
In-Reply-To: <297473@nixpkgs.nixlore.dev>
References: <297473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297473/commits/45983b35460a016ccc01dfdef55f99b41e8105f6
X-GitHub-Login: tsunaminoai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/taskopen/default.nix | 45 ++++++++++++---------
 1 file changed, 25 insertions(+), 20 deletions(-)

diff --git a/pkgs/applications/misc/taskopen/default.nix b/pkgs/applications/misc/taskopen/default.nix
index ee40e19261a9..540003c88e59 100644
--- a/pkgs/applications/misc/taskopen/default.nix
+++ b/pkgs/applications/misc/taskopen/default.nix
@@ -1,42 +1,47 @@
-{ lib, stdenv, fetchFromGitHub, makeWrapper, which, perl, perlPackages }:
-
-stdenv.mkDerivation rec {
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  makeWrapper,
+  darwin,
+}:
+stdenv.mkDerivation (finalAttrs: rec {
   pname = "taskopen";
-  version = "1.1.5";
+
+  version = "v2.0.1";
 
   src = fetchFromGitHub {
-    owner = "ValiValpas";
+    owner = "jschlatow";
     repo = "taskopen";
-    rev = "v${version}";
-    sha256 = "sha256-/xf7Ph2KKiZ5lgLKk95nCgw/z9wIBmuWf3QGaNebgHg=";
+    rev = "refs/tags/${version}";
+    hash = "sha256-Gy0QS+FCpg5NGSctVspw+tNiBnBufw28PLqKxnaEV7I=";
   };
 
+  sourceRoot = "${finalAttrs.src.name}/";
+
   postPatch = ''
     # We don't need a DESTDIR and an empty string results in an absolute path
     # (due to the trailing slash) which breaks the build.
     sed 's|$(DESTDIR)/||' -i Makefile
   '';
 
-  nativeBuildInputs = [ makeWrapper ];
-  buildInputs = [ which ]
-    ++ (with perlPackages; [ JSON perl ]);
+  nativeBuildInputs = [makeWrapper];
+  buildInputs = [nim git];
 
-  installPhase = ''
-    make PREFIX=$out
-    make PREFIX=$out install
+  buildPhase = ''
+    export HOME=$(pwd)
   '';
 
-  postFixup = ''
-    wrapProgram $out/bin/taskopen \
-         --set PERL5LIB "$PERL5LIB"
+  installPhase = ''
+    make PREFIX=$out install
   '';
 
   meta = with lib; {
     description = "Script for taking notes and open urls with taskwarrior";
     mainProgram = "taskopen";
-    homepage = "https://github.com/ValiValpas/taskopen";
-    platforms = platforms.linux;
+    homepage = "https://github.com/jschlatow/taskopen";
+    platforms = platforms.linux ++ platforms.darwin;
     license = licenses.gpl2Plus;
-    maintainers = [ maintainers.winpat ];
+    maintainers = [maintainers.winpat];
   };
-}
+})
