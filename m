From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] openjump: add missing phase hooks
Date: Sun, 19 May 2024 08:15:48 +0000
Message-ID: <312832.patch.1c82c619e6de@nixpkgs.nixlore.dev>
In-Reply-To: <312832@nixpkgs.nixlore.dev>
References: <312832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312832/commits/1c82c619e6def18f456a31892d24cdf027c26790
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openjump/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/op/openjump/package.nix b/pkgs/by-name/op/openjump/package.nix
index 76faf889df3f..08fc4c8c6678 100644
--- a/pkgs/by-name/op/openjump/package.nix
+++ b/pkgs/by-name/op/openjump/package.nix
@@ -24,8 +24,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   # TODO: build from source
   unpackPhase = ''
+    runHook preUnpack
     mkdir -p $out/opt
     unzip $src -d $out/opt
+    runHook postUnpack
   '';
 
   nativeBuildInputs = [
@@ -34,6 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   installPhase = ''
+    runHook preInstall
     dir=$(echo $out/opt/OpenJUMP-*)
 
     chmod +x "$dir/bin/oj_linux.sh"
@@ -48,6 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
           findutils
         ]
       }
+    runHook postInstall
   '';
 
   meta = {
