From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bfs: add missing attr dependency
Date: Thu, 05 Sep 2024 16:13:27 +0000
Message-ID: <339835.patch.ac39cbde938c@nixpkgs.nixlore.dev>
In-Reply-To: <339835@nixpkgs.nixlore.dev>
References: <339835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339835/commits/ac39cbde938cf8921ee11d30bc260d67cbeb4ba8
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is currently propagated from libcap, but libcap doesn't depend on
attr, so this propagation will be removed.
---
 pkgs/tools/system/bfs/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/system/bfs/default.nix b/pkgs/tools/system/bfs/default.nix
index 2b714b56def5..9ff3f7ec3287 100644
--- a/pkgs/tools/system/bfs/default.nix
+++ b/pkgs/tools/system/bfs/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, libcap, acl, oniguruma, liburing }:
+{ lib, stdenv, fetchFromGitHub, attr, acl, libcap, liburing, oniguruma }:
 
 stdenv.mkDerivation rec {
   pname = "bfs";
@@ -11,7 +11,8 @@ stdenv.mkDerivation rec {
     hash = "sha256-/thPPueNrYzbxxZYAqlxZ2GEsceCzd+LkI84S8AS1mo=";
   };
 
-  buildInputs = [ oniguruma ] ++ lib.optionals stdenv.isLinux [ libcap acl liburing ];
+  buildInputs = [ oniguruma ] ++
+    lib.optionals stdenv.isLinux [ acl attr libcap liburing ];
 
   makeFlags = [ "PREFIX=$(out)" ];
   buildFlags = [ "release" ]; # "release" enables compiler optimizations
