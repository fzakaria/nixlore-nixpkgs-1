From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.graph-tool: 2.78 -> 2.79
Date: Thu, 12 Dec 2024 07:37:27 +0000
Message-ID: <364502.patch.e5f896a1886e@nixpkgs.nixlore.dev>
In-Reply-To: <364502@nixpkgs.nixlore.dev>
References: <364502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364502/commits/e5f896a1886eec475258de5af4e05ddefec4fcb2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://git.skewed.de/count0/graph-tool/-/compare/refs/tags/release-2.78..refs/tags/release-2.79
(cherry picked from commit a60bf9d8bcebbf3fc39fcdf69748b8e3811f47f6)
---
 .../python-modules/graph-tool/default.nix     | 23 +++++--------------
 1 file changed, 6 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/graph-tool/default.nix b/pkgs/development/python-modules/graph-tool/default.nix
index ff0ab4f62787..923634117b28 100644
--- a/pkgs/development/python-modules/graph-tool/default.nix
+++ b/pkgs/development/python-modules/graph-tool/default.nix
@@ -4,7 +4,6 @@
   fetchurl,
   stdenv,
 
-  autoreconfHook,
   boost185,
   cairomm,
   cgal,
@@ -34,26 +33,19 @@ let
 in
 buildPythonPackage rec {
   pname = "graph-tool";
-  version = "2.78";
+  version = "2.79";
   format = "other";
 
   src = fetchurl {
     url = "https://downloads.skewed.de/graph-tool/graph-tool-${version}.tar.bz2";
-    hash = "sha256-gG9TWKRJISOowRIXI1/ROTIwrVwhxFtMOextXqN6KiU=";
+    hash = "sha256-UqJUlC517TBw3qcOaSrhAYd7vvEAnkPsYv4YBqjeAVQ=";
   };
 
-  # Remove error messages about tput during build process without adding ncurses,
-  # and replace unavailable git commit hash and date.
   postPatch = ''
-    substituteInPlace configure.ac \
+    # remove error messages about tput during build process without adding ncurses
+    substituteInPlace configure \
       --replace-fail 'tput setaf $1' : \
-      --replace-fail 'tput sgr0' : \
-      --replace-fail \
-        "\"esyscmd(git show | head -n 1 | sed 's/commit //' |  grep -o -e '.\{8\}' | head -n 1 |tr -d '\n')\"" \
-        '["(nixpkgs-${version})"]' \
-      --replace-fail \
-        "\"esyscmd(git log -1 | head -n 3 | grep 'Date:' | sed s/'Date:   '// | tr -d '\n')\"" \
-        '["(unavailable)"]'
+      --replace-fail 'tput sgr0' :
   '';
 
   configureFlags = [
@@ -64,10 +56,7 @@ buildPythonPackage rec {
 
   enableParallelBuilding = true;
 
-  build-system = [
-    autoreconfHook
-    pkg-config
-  ];
+  build-system = [ pkg-config ];
 
   # https://graph-tool.skewed.de/installation.html#manual-compilation
   dependencies = [
