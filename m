From: "zeuner" <github@quidecco.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grpc: add missing whitespace in aarch64-darwin NIX_CFLAGS_COMPILE (#256057)
Date: Sun, 05 Nov 2023 15:34:34 +0000
Message-ID: <265674.patch.298479f1cd40@nixpkgs.nixlore.dev>
In-Reply-To: <265674@nixpkgs.nixlore.dev>
References: <265674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265674/commits/298479f1cd4098c76fece3d76c686062d0e7f443
X-GitHub-Login: notalltim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Isidor Zeuner <nix@quidecco.pl>
---
 pkgs/development/libraries/grpc/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/grpc/default.nix b/pkgs/development/libraries/grpc/default.nix
index 7ba6ec214cd0..3aeabcd18991 100644
--- a/pkgs/development/libraries/grpc/default.nix
+++ b/pkgs/development/libraries/grpc/default.nix
@@ -76,8 +76,13 @@ stdenv.mkDerivation rec {
     export LD_LIBRARY_PATH=$(pwd)''${LD_LIBRARY_PATH:+:}$LD_LIBRARY_PATH
   '';
 
-  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-error=unknown-warning-option"
-    + lib.optionalString stdenv.isAarch64 "-Wno-error=format-security";
+  env.NIX_CFLAGS_COMPILE = lib.concatStringsSep " " (
+    lib.optionals stdenv.cc.isClang [
+      "-Wno-error=unknown-warning-option"
+    ] ++ lib.optionals stdenv.isAarch64 [
+      "-Wno-error=format-security"
+    ]
+  );
 
   enableParallelBuilds = true;
 
