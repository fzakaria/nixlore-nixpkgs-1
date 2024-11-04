From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] rio: fix darwin build by providing libutil
Date: Mon, 04 Nov 2024 07:59:17 +0000
Message-ID: <353597.patch.254bf2a34bc5@nixpkgs.nixlore.dev>
In-Reply-To: <353597@nixpkgs.nixlore.dev>
References: <353597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353597/commits/254bf2a34bc57849aefe0c438b6c00f30192368a
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/276908293
---
 pkgs/applications/terminal-emulators/rio/default.nix | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/terminal-emulators/rio/default.nix b/pkgs/applications/terminal-emulators/rio/default.nix
index a59ec5dcc6e9..1ab6a8bb2c15 100644
--- a/pkgs/applications/terminal-emulators/rio/default.nix
+++ b/pkgs/applications/terminal-emulators/rio/default.nix
@@ -31,13 +31,7 @@
 , rio
 }:
 let
-  rlinkLibs = if stdenv.hostPlatform.isDarwin then [
-    darwin.libobjc
-    darwin.apple_sdk_11_0.frameworks.AppKit
-    darwin.apple_sdk_11_0.frameworks.AVFoundation
-    darwin.apple_sdk_11_0.frameworks.MetalKit
-    darwin.apple_sdk_11_0.frameworks.Vision
-  ] else [
+  rlinkLibs = lib.optionals stdenv.hostPlatform.isLinux [
     (lib.getLib gcc-unwrapped)
     fontconfig
     libGL
@@ -76,7 +70,9 @@ rustPlatform.buildRustPackage rec {
 
   runtimeDependencies = rlinkLibs;
 
-  buildInputs = rlinkLibs;
+  buildInputs = rlinkLibs ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    darwin.libutil
+  ];
 
   outputs = [ "out" "terminfo" ];
 
