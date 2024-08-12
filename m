From: "Edwin Mackenzie-Owen" <edwin.mowen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] irrlichtmt: remove at 1.9.0mt13
Date: Mon, 12 Aug 2024 18:55:00 +0000
Message-ID: <334206.patch.873934134d0a@nixpkgs.nixlore.dev>
In-Reply-To: <334206@nixpkgs.nixlore.dev>
References: <334206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334206/commits/873934134d0a0b237aa39a3ed31521d7a2df8326
X-GitHub-Login: sysedwinistrator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Minetest's irrlicht fork has been moved into the minetest repo.
---
 .../libraries/irrlichtmt/default.nix          | 52 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  4 --
 3 files changed, 1 insertion(+), 56 deletions(-)
 delete mode 100644 pkgs/development/libraries/irrlichtmt/default.nix

diff --git a/pkgs/development/libraries/irrlichtmt/default.nix b/pkgs/development/libraries/irrlichtmt/default.nix
deleted file mode 100644
index 538858904291..000000000000
--- a/pkgs/development/libraries/irrlichtmt/default.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, cmake
-, zlib
-, libpng
-, libjpeg
-, libGL
-, libX11
-, libXi
-, libXext
-, Cocoa
-, Kernel
-}:
-stdenv.mkDerivation (finalAttrs: {
-  pname = "irrlichtmt";
-  version = "1.9.0mt13";
-
-  src = fetchFromGitHub {
-    owner = "minetest";
-    repo = "irrlicht";
-    rev = finalAttrs.version;
-    hash = "sha256-BlQd7zbpvQnxqLv3IaHWrXzJ1pJFbQQ3DNWDAj14/YY=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-  ];
-
-  buildInputs = [
-    zlib
-    libpng
-    libjpeg
-    libGL
-  ] ++ (if stdenv.hostPlatform.isDarwin then [
-    Cocoa
-    Kernel
-  ] else [
-    libX11
-    libXi
-    libXext
-  ]);
-
-  outputs = [ "out" "dev" ];
-
-  meta = {
-    homepage = "https://github.com/minetest/irrlicht";
-    license = lib.licenses.zlib;
-    maintainers = with lib.maintainers; [ DeeUnderscore ];
-    description = "Minetest project's fork of Irrlicht, a realtime 3D engine written in C++";
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 83d087c0ff59..9c57df4f68d6 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -680,6 +680,7 @@ mapAliases ({
   ipfs-migrator-unwrapped = kubo-migrator-unwrapped; # Added 2022-09-27
   ipfs-migrator = kubo-migrator; # Added 2022-09-27
   iproute = iproute2; # moved from top-level 2021-03-14
+  irrlichtmt = throw "irrlichtmt has been removed because it was moved into the Minetest repo"; # Added 2024-08-12
   iso-flags-png-320x420 = lib.warn "iso-flags-png-320x420 has been renamed to iso-flags-png-320x240" iso-flags-png-320x240; # Added 2024-07-17
 
   ### J ###
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e89a26f00ac7..5abbc65131f9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20960,10 +20960,6 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Cocoa OpenGL IOKit;
   };
 
-  irrlichtmt = callPackage ../development/libraries/irrlichtmt {
-    inherit  (darwin.apple_sdk.frameworks) Cocoa Kernel;
-  };
-
   isocodes = callPackage ../development/libraries/iso-codes { };
 
   iso-flags = callPackage ../data/icons/iso-flags { };
