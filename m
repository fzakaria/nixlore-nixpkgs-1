From: "multiplealiases" <conflictvegetable@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] the-powder-toy: only install .desktop on Linux
Date: Tue, 14 Nov 2023 23:19:40 +0000
Message-ID: <267552.patch.d608797dd310@nixpkgs.nixlore.dev>
In-Reply-To: <267552@nixpkgs.nixlore.dev>
References: <267552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267552/commits/d608797dd3105fdcb97cc6020cd9e2a28996226e
X-GitHub-Login: multiplealiases
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/the-powder-toy/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/games/the-powder-toy/default.nix b/pkgs/games/the-powder-toy/default.nix
index df8158bf30f4..c1c9415b90df 100644
--- a/pkgs/games/the-powder-toy/default.nix
+++ b/pkgs/games/the-powder-toy/default.nix
@@ -38,8 +38,9 @@ stdenv.mkDerivation rec {
     install -Dm 755 powder $out/bin/powder
 
     mkdir -p $out/share/applications
-    mv ./resources/powder.desktop $out/share/applications
     mv ../resources $out/share
+  '' + lib.optionalString stdenv.isLinux ''
+    mv ./resources/powder.desktop $out/share/applications
   '';
 
   meta = with lib; {
