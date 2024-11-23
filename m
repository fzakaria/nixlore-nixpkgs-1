From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] flutter_volume_controller: remove unused input
Date: Sat, 23 Nov 2024 03:21:53 +0000
Message-ID: <358300.patch.950205b1cd50@nixpkgs.nixlore.dev>
In-Reply-To: <358300@nixpkgs.nixlore.dev>
References: <358300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358300/commits/950205b1cd504d1400837aedd0ed0de623a87f55
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../flutter_volume_controller/default.nix                    | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/dart/package-source-builders/flutter_volume_controller/default.nix b/pkgs/development/compilers/dart/package-source-builders/flutter_volume_controller/default.nix
index b582ac0448c0..cfb883473bcd 100644
--- a/pkgs/development/compilers/dart/package-source-builders/flutter_volume_controller/default.nix
+++ b/pkgs/development/compilers/dart/package-source-builders/flutter_volume_controller/default.nix
@@ -1,11 +1,10 @@
 {
   stdenv,
-  mdk-sdk,
 }:
 
 { version, src, ... }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "flutter_volume_controller";
   inherit version src;
   inherit (src) passthru;
@@ -18,8 +17,10 @@ stdenv.mkDerivation rec {
 
   installPhase = ''
     runHook preInstall
+
     mkdir $out
     cp -r ./* $out/
+
     runHook postInstall
   '';
 }
