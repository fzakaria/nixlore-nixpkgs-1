From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dotnet: use dwarfdump from cctools-llvm
Date: Sat, 13 Jul 2024 03:14:49 +0000
Message-ID: <326703.patch.77bc2008a82f@nixpkgs.nixlore.dev>
In-Reply-To: <326703@nixpkgs.nixlore.dev>
References: <326703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326703/commits/77bc2008a82f0d84d76e11a4f87f51e371ed48ad
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At some point cctools changed from cctools-llvm to cctools-port, and
this broke dotnet.
---
 pkgs/development/compilers/dotnet/vmr.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/dotnet/vmr.nix b/pkgs/development/compilers/dotnet/vmr.nix
index 32e10419d0b8..78f56ca2ead8 100644
--- a/pkgs/development/compilers/dotnet/vmr.nix
+++ b/pkgs/development/compilers/dotnet/vmr.nix
@@ -41,7 +41,7 @@ let
     isDarwin
     buildPlatform
     targetPlatform;
-  inherit (darwin) cctools;
+  inherit (darwin) cctools-llvm;
   inherit (swiftPackages) apple_sdk swift;
 
   releaseManifest = lib.importJSON releaseManifestFile;
@@ -59,7 +59,7 @@ let
     dontUnpack = true;
     installPhase = ''
       mkdir -p "$out/bin"
-      ln -s "${cctools}/bin/dwarfdump" "$out/bin"
+      ln -s "${cctools-llvm}/bin/dwarfdump" "$out/bin"
     '';
   };
 
