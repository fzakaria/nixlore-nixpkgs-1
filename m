From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libndp: 1.8 -> 1.9
Date: Thu, 25 Jul 2024 20:59:08 +0000
Message-ID: <330002.patch.895c222ef4e2@nixpkgs.nixlore.dev>
In-Reply-To: <330002@nixpkgs.nixlore.dev>
References: <330002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330002/commits/895c222ef4e2c2bdae3c68e1a4495f3ae9f9dc89
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While at it added a trivial updater.

Changes: https://github.com/jpirko/libndp/compare/v1.8...v1.9
---
 pkgs/development/libraries/libndp/default.nix | 20 ++++++++-----------
 1 file changed, 8 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/libraries/libndp/default.nix b/pkgs/development/libraries/libndp/default.nix
index 953b1101e709..17831d646cbc 100644
--- a/pkgs/development/libraries/libndp/default.nix
+++ b/pkgs/development/libraries/libndp/default.nix
@@ -1,29 +1,25 @@
-{ lib, stdenv, fetchurl, fetchpatch, autoreconfHook }:
+{ lib, stdenv, fetchurl, autoreconfHook, gitUpdater }:
 
 stdenv.mkDerivation rec {
   pname = "libndp";
-  version = "1.8";
+  version = "1.9";
 
   src = fetchurl {
     url = "http://libndp.org/files/libndp-${version}.tar.gz";
-    sha256 = "sha256-iP+2buLrUn8Ub1wC9cy8OLqX0rDVfrRr+6SIghqwwCs=";
+    hash = "sha256-qKshTgHcOpthUnaQU5VjfzkSmMhNd2UfDL8LEILdLdQ=";
   };
 
-  patches = [
-    (fetchpatch {
-      # https://github.com/jpirko/libndp/issues/26
-      name = "CVE-2024-5564.patch";
-      url = "https://github.com/jpirko/libndp/commit/05e4ba7b0d126eea4c04387dcf40596059ee24af.patch";
-      hash = "sha256-O7AHjCqic7iUfMbKYLGgBAU+wdR9/MDWxBWJw+CFn/c=";
-    })
-  ];
-
   nativeBuildInputs = [ autoreconfHook ];
 
   configureFlags = lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
     "ac_cv_func_malloc_0_nonnull=yes"
   ];
 
+  passthru.updateScript = gitUpdater {
+    url = "https://github.com/jpirko/libndp.git";
+    rev-prefix = "v";
+  };
+
   meta = with lib; {
     homepage = "http://libndp.org/";
     description = "Library for Neighbor Discovery Protocol";
