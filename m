From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/18] primus: remove spurious Mesa reference
Date: Wed, 19 Feb 2025 17:12:54 +0000
Message-ID: <383432.patch.d8b8fcb32363@nixpkgs.nixlore.dev>
In-Reply-To: <383432@nixpkgs.nixlore.dev>
References: <383432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383432/commits/d8b8fcb32363c0af74dacb7dbdd9b52a9a20e4b2
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That file doesn't even exist. I'm pretty sure the whole thing is irreparably broken. Oh well.
---
 pkgs/tools/X11/primus/lib.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/tools/X11/primus/lib.nix b/pkgs/tools/X11/primus/lib.nix
index 7e6572f66a9a..1beecf73015e 100644
--- a/pkgs/tools/X11/primus/lib.nix
+++ b/pkgs/tools/X11/primus/lib.nix
@@ -5,7 +5,6 @@
   fetchpatch,
   libX11,
   libGL,
-  mesa,
   nvidia_x11 ? null,
   libglvnd,
 }:
@@ -48,7 +47,6 @@ stdenv.mkDerivation {
     "LIBDIR=$(out)/lib"
     "PRIMUS_libGLa=${aPackage}/lib/libGL.so"
     "PRIMUS_libGLd=${libGL}/lib/libGL.so"
-    "PRIMUS_LOAD_GLOBAL=${mesa}/lib/libglapi.so"
   ];
 
   installPhase = ''
