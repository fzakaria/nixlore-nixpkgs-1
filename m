From: "Simon Hollingshead" <me@simonhollingshead.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libvisual: 0.4.1 -> 0.4.2
Date: Thu, 24 Oct 2024 05:02:43 +0000
Message-ID: <350851.patch.92fc176ba64f@nixpkgs.nixlore.dev>
In-Reply-To: <350851@nixpkgs.nixlore.dev>
References: <350851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350851/commits/92fc176ba64f7057e1b349e5824281737b557d40
X-GitHub-Login: simonhollingshead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libvisual/package.nix | 40 ++++++++-------------------
 1 file changed, 12 insertions(+), 28 deletions(-)

diff --git a/pkgs/by-name/li/libvisual/package.nix b/pkgs/by-name/li/libvisual/package.nix
index 12fae974312b..407d10fb3f7a 100644
--- a/pkgs/by-name/li/libvisual/package.nix
+++ b/pkgs/by-name/li/libvisual/package.nix
@@ -1,51 +1,35 @@
 { lib
 , stdenv
-, fetchurl
+, fetchFromGitHub
 , fetchpatch
 , SDL
 , autoreconfHook
+, autoconf-archive
 , glib
 , pkg-config
 }:
 
 stdenv.mkDerivation rec {
   pname = "libvisual";
-  version = "0.4.1";
+  version = "0.4.2";
 
-  src = fetchurl {
-    url = "mirror://sourceforge/libvisual/${pname}-${version}.tar.gz";
-    hash = "sha256-qhKHdBf3bTZC2fTHIzAjgNgzF1Y51jpVZB0Bkopd230=";
+  src = fetchFromGitHub {
+    owner = "Libvisual";
+    repo = "libvisual";
+    rev = "libvisual-${version}";
+    hash = "sha256-bDnpQODXB2Z6hezVoh7c6cklp6qpyDzVBAnwZD8Gros=";
   };
 
-  outputs = [ "out" "dev" ];
+  sourceRoot = "${src.name}/libvisual";
 
-  patches = [
-    # pull upstream fix for SDL1 cross-compilation.
-    #   https://github.com/Libvisual/libvisual/pull/238
-    (fetchpatch {
-      name = "sdl-cross-prereq.patch";
-      url = "https://github.com/Libvisual/libvisual/commit/7902d24aa1a552619a5738339b3823e90dd3b865.patch";
-      hash = "sha256-84u8klHDAw/q4d+9L4ROAr7XsbXItHrhaEKkTEMSPcc=";
-      # remove extra libvisual prefix
-      stripLen = 1;
-      # pull in only useful configure.ac changes.
-      excludes = [ "Makefile.am" ];
-    })
-    (fetchpatch {
-      name = "sdl-cross-pc.patch";
-      url = "https://github.com/Libvisual/libvisual/commit/f79a2e8d21ad1d7fe26e2aa83cea4c9f48f9e392.patch";
-      hash = "sha256-8c7SdLxXC8K9BAwj7DzozsZAcbs5l1xuBqky9LJ1MfM=";
-      # remove extra libvisual prefix
-      stripLen = 1;
-    })
-  ];
+  outputs = [ "out" "dev" ];
 
   strictDeps = true;
-  nativeBuildInputs = [ autoreconfHook pkg-config ];
+  nativeBuildInputs = [ autoreconfHook autoconf-archive pkg-config ];
   buildInputs = [ SDL glib ];
 
   configureFlags = lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
-    # Remove once "sdl-cross-prereq.patch" patch above is removed.
+    # Remove when 0.5.x is published.
     "--disable-lv-tool"
   ] ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
     "ac_cv_func_malloc_0_nonnull=yes"
