From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] root5: -fpermissive fix for new compiler, patch for python312
Date: Mon, 18 Nov 2024 13:25:54 +0000
Message-ID: <356953.patch.8aef47859347@nixpkgs.nixlore.dev>
In-Reply-To: <356953@nixpkgs.nixlore.dev>
References: <356953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356953/commits/8aef47859347fd92d815656739c21fd33e3bad93
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a32e0aa07ca206c9fd2fde021d4d6135b75211cc)
---
 pkgs/by-name/ro/root5/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ro/root5/package.nix b/pkgs/by-name/ro/root5/package.nix
index 0a03d44667d5..01fb35ee76d8 100644
--- a/pkgs/by-name/ro/root5/package.nix
+++ b/pkgs/by-name/ro/root5/package.nix
@@ -121,6 +121,11 @@ stdenv.mkDerivation rec {
       substituteInPlace misc/memstat/src/TMemStatHook.cxx \
         --replace "defined(R__GNU) && (defined(R__LINUX) || defined(__APPLE__))" \
                   "defined(R__GNU) && (defined(__APPLE__))"
+
+      # python 3.12
+      substituteInPlace bindings/pyroot/src/PyROOT.h \
+        --replace " PyUnicode_GET_SIZE" " PyUnicode_GetLength" \
+        --replace " PyUnicode_GetSize" " PyUnicode_GetLength"
     ''
     # Fix CINTSYSDIR for "build" version of rootcint
     # This is probably a bug that breaks out-of-source builds
@@ -169,6 +174,8 @@ stdenv.mkDerivation rec {
   ]
   ++ lib.optional ((!stdenv.hostPlatform.isDarwin) && (stdenv.cc.libc != null)) "-DC_INCLUDE_DIRS=${lib.getDev stdenv.cc.libc}/include";
 
+  env.NIX_CFLAGS_COMPILE = "-fpermissive";
+
   setupHook = ./setup-hook.sh;
 
   meta = with lib; {
