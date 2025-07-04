From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pkgsStatic.toybox: fix macOS build
Date: Fri, 04 Jul 2025 08:09:02 +0000
Message-ID: <422330.patch.49e1508df2a7@nixpkgs.nixlore.dev>
In-Reply-To: <422330@nixpkgs.nixlore.dev>
References: <422330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422330/commits/49e1508df2a73c06c37e89797c00d86dd076136d
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

--static is not a thing, we will still depend on libSystem but nothing
else.
---
 pkgs/by-name/to/toybox/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/to/toybox/package.nix b/pkgs/by-name/to/toybox/package.nix
index 4301f58926c1..f7ba1ff78cb2 100644
--- a/pkgs/by-name/to/toybox/package.nix
+++ b/pkgs/by-name/to/toybox/package.nix
@@ -64,7 +64,11 @@ stdenv.mkDerivation rec {
     make oldconfig
   '';
 
-  makeFlags = [ "PREFIX=$(out)/bin" ] ++ optionals enableStatic [ "LDFLAGS=--static" ];
+  makeFlags =
+    [ "PREFIX=$(out)/bin" ]
+    ++ optionals (enableStatic && !stdenv.hostPlatform.isDarwin) [
+      "LDFLAGS=--static"
+    ];
 
   installTargets = [ "install_flat" ];
 
