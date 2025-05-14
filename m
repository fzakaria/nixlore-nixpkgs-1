From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] ciscoPacketTracer8: add version parameter
Date: Wed, 14 May 2025 18:46:13 +0000
Message-ID: <407113.patch.3c375ce80753@nixpkgs.nixlore.dev>
In-Reply-To: <407113@nixpkgs.nixlore.dev>
References: <407113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407113/commits/3c375ce80753efc816772b3e98de9a8e3e1849a9
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 46041f4f37a762e533a70bb897c27f13c24edd59)
---
 pkgs/by-name/ci/ciscoPacketTracer8/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ci/ciscoPacketTracer8/package.nix b/pkgs/by-name/ci/ciscoPacketTracer8/package.nix
index fef17198f253..1c3f5f016a18 100644
--- a/pkgs/by-name/ci/ciscoPacketTracer8/package.nix
+++ b/pkgs/by-name/ci/ciscoPacketTracer8/package.nix
@@ -13,6 +13,7 @@
   makeWrapper,
   qt5,
   requireFile,
+  version ? "8.2.2",
 }:
 
 let
@@ -28,14 +29,14 @@ let
   };
 in
 
-stdenvNoCC.mkDerivation (args: {
+stdenvNoCC.mkDerivation {
   pname = "ciscoPacketTracer8";
 
-  version = "8.2.2";
+  inherit version;
 
   src = requireFile {
-    name = names.${args.version};
-    hash = hashes.${args.version};
+    name = names.${version};
+    hash = hashes.${version};
     url = "https://www.netacad.com";
   };
 
@@ -117,4 +118,4 @@ stdenvNoCC.mkDerivation (args: {
     platforms = [ "x86_64-linux" ];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
   };
-})
+}
