From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/14] libqalculate: remove doxygen hack
Date: Sun, 06 Jul 2025 09:22:18 +0000
Message-ID: <422890.patch.0e49a8d5a6eb@nixpkgs.nixlore.dev>
In-Reply-To: <422890@nixpkgs.nixlore.dev>
References: <422890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422890/commits/0e49a8d5a6ebd6d1e3c27c32b42b8979dd2684cf
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't actually work, the build system calls it correctly
---
 pkgs/by-name/li/libqalculate/package.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/by-name/li/libqalculate/package.nix b/pkgs/by-name/li/libqalculate/package.nix
index c665e4bce2bb..28220adbc9a4 100644
--- a/pkgs/by-name/li/libqalculate/package.nix
+++ b/pkgs/by-name/li/libqalculate/package.nix
@@ -75,12 +75,6 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail '"gnuplot - ' '"${gnuplotBinary} - '
   '';
 
-  preBuild = ''
-    pushd docs/reference
-    doxygen Doxyfile
-    popd
-  '';
-
   meta = {
     description = "Advanced calculator library";
     homepage = "http://qalculate.github.io";
