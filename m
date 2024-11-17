From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] lact: add libvulkan.so as NEEDED too
Date: Sun, 17 Nov 2024 03:07:53 +0000
Message-ID: <356625.patch.6e1ec4b79b54@nixpkgs.nixlore.dev>
In-Reply-To: <356625@nixpkgs.nixlore.dev>
References: <356625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356625/commits/6e1ec4b79b541beb26bfdadb9192e07e9b840e05
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This isn't strictly necessary but does make sense to do for transparency.
---
 pkgs/by-name/la/lact/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/la/lact/package.nix b/pkgs/by-name/la/lact/package.nix
index e9b60d743e1c..0ead394440d4 100644
--- a/pkgs/by-name/la/lact/package.nix
+++ b/pkgs/by-name/la/lact/package.nix
@@ -1,5 +1,6 @@
 { lib
 , rustPlatform
+, stdenv
 , fetchFromGitHub
 , blueprint-compiler
 , pkg-config
@@ -60,9 +61,8 @@ rustPlatform.buildRustPackage rec {
     install -Dm444 res/io.github.lact-linux.png -t $out/share/pixmaps
   '';
 
-  postFixup = ''
-    patchelf $out/bin/.lact-wrapped \
-      --add-rpath ${lib.makeLibraryPath [ vulkan-loader ]}
+  postFixup = lib.optionalString stdenv.targetPlatform.isElf ''
+    patchelf $out/bin/.lact-wrapped --add-needed libvulkan.so --add-rpath ${lib.makeLibraryPath [ vulkan-loader ]}
   '';
 
   meta = {
