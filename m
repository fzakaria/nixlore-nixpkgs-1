From: "Daniel Nagy" <danielnagy@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lttoolbox: use autoreconfHook and nativeCheckInputs
Date: Sun, 23 Mar 2025 18:46:57 +0000
Message-ID: <392475.patch.aec259338602@nixpkgs.nixlore.dev>
In-Reply-To: <392475@nixpkgs.nixlore.dev>
References: <392475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392475/commits/aec25933860268b294c010b76a418afcca72ca40
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lt/lttoolbox/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/lt/lttoolbox/package.nix b/pkgs/by-name/lt/lttoolbox/package.nix
index af8547404769..48db7dcea516 100644
--- a/pkgs/by-name/lt/lttoolbox/package.nix
+++ b/pkgs/by-name/lt/lttoolbox/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   fetchpatch,
+  autoreconfHook,
   autoconf,
   automake,
   pkg-config,
@@ -25,6 +26,7 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [
+    autoreconfHook
     autoconf
     automake
     pkg-config
@@ -38,12 +40,11 @@ stdenv.mkDerivation rec {
   buildFlags = [
     "CPPFLAGS=-I${utf8cpp}/include/utf8cpp"
   ];
-  configurePhase = ''
-    ./autogen.sh --prefix $out
-  '';
+
+  nativeCheckInputs = [ python3 ];
   doCheck = true;
   checkPhase = ''
-    ${python3}/bin/python3 tests/run_tests.py
+    python3 tests/run_tests.py
   '';
 
   meta = with lib; {
