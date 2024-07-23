From: "PopeRigby" <poperigby@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] vkquake: move installation steps to installPhase
Date: Tue, 23 Jul 2024 04:07:35 +0000
Message-ID: <329327.patch.10b32454ad5f@nixpkgs.nixlore.dev>
In-Reply-To: <329327@nixpkgs.nixlore.dev>
References: <329327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329327/commits/10b32454ad5f8c522c7a3a96435444191d7de28d
X-GitHub-Login: poperigby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/quakespasm/vulkan.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/games/quakespasm/vulkan.nix b/pkgs/games/quakespasm/vulkan.nix
index f9206dce5dfb..2df8f1b83710 100644
--- a/pkgs/games/quakespasm/vulkan.nix
+++ b/pkgs/games/quakespasm/vulkan.nix
@@ -50,23 +50,22 @@ stdenv.mkDerivation rec {
 
   buildFlags = [ "DO_USERDIRS=1" ];
 
-  preInstall = ''
-    mkdir -p "$out/bin"
-  '';
-
   env = lib.optionalAttrs stdenv.isDarwin {
     NIX_CFLAGS_COMPILE = "-Wno-error=unused-but-set-variable";
   };
 
-  postFixup = ''
+  installPhase = ''
+    mkdir -p "$out/bin"
     cp vkquake "$out/bin"
+  '';
+
+  postFixup = ''
     patchelf $out/bin/vkquake \
       --add-rpath ${lib.makeLibraryPath [ vulkan-loader ]}
   '';
 
   meta = with lib; {
     description = "Vulkan Quake port based on QuakeSpasm";
-    mainProgram = "vkquake";
     homepage = src.meta.homepage;
     longDescription = ''
       vkQuake is a Quake 1 port using Vulkan instead of OpenGL for rendering.
@@ -79,5 +78,6 @@ stdenv.mkDerivation rec {
 
     platforms = with platforms; linux ++ darwin;
     maintainers = with maintainers; [ PopeRigby ylh ];
+    mainProgram = "vkquake";
   };
 }
