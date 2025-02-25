From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libvisual: don't build lv-tool and examples
Date: Tue, 25 Feb 2025 00:43:53 +0000
Message-ID: <384912.patch.253451bdf498@nixpkgs.nixlore.dev>
In-Reply-To: <384912@nixpkgs.nixlore.dev>
References: <384912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384912/commits/253451bdf4986aec12c1062a0b3f129f8ab451e7
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The full package provides lv-tool and examples which are currently
not used by anything in nixpkgs: the tool does not work without
libvisual-plugins which are not packaged, and examples themselves
are not even installed. Avoiding building these allows us to drop the
SDL dependency.
---
 pkgs/by-name/li/libvisual/package.nix | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/li/libvisual/package.nix b/pkgs/by-name/li/libvisual/package.nix
index a2a559deccf2..1830e7ef040c 100644
--- a/pkgs/by-name/li/libvisual/package.nix
+++ b/pkgs/by-name/li/libvisual/package.nix
@@ -2,8 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
-  SDL,
   autoreconfHook,
   autoconf-archive,
   glib,
@@ -34,15 +32,12 @@ stdenv.mkDerivation rec {
     autoconf-archive
     pkg-config
   ];
-  buildInputs = [
-    SDL
-    glib
-  ];
+  buildInputs = [ glib ];
 
   configureFlags =
-    lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
-      # Remove when 0.5.x is published.
-      "--disable-lv-tool"
+    [
+      (lib.enableFeature false "lv-tool")
+      (lib.enableFeature false "examples")
     ]
     ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
       "ac_cv_func_malloc_0_nonnull=yes"
