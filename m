From: "miyu" <miyu@allthingslinux.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] Replace rec with finalAtters
Date: Sun, 13 Oct 2024 10:21:27 +0000
Message-ID: <348231.patch.05717c0284a0@nixpkgs.nixlore.dev>
In-Reply-To: <348231@nixpkgs.nixlore.dev>
References: <348231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348231/commits/05717c0284a08c3861996eab17537cb60170cdf5
X-GitHub-Login: fndov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/nix/nixedit/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/nix/nixedit/default.nix b/pkgs/tools/nix/nixedit/default.nix
index a737019c5c3d..b7d93680be51 100644
--- a/pkgs/tools/nix/nixedit/default.nix
+++ b/pkgs/tools/nix/nixedit/default.nix
@@ -13,7 +13,7 @@
   dialog,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "nixedit";
   version = "1.0.0";
 
@@ -50,7 +50,7 @@ stdenv.mkDerivation rec {
 
     # Wrap nixedit to include the necessary dependencies in PATH
     wrapProgram $out/bin/nixedit --prefix PATH : \
-      "${lib.makeBinPath buildInputs}"
+      "${lib.makeBinPath finalAttrs.buildInputs}"
   '';
 
   doInstallCheck = true;
@@ -70,4 +70,4 @@ stdenv.mkDerivation rec {
     mainProgram = "nixedit";
     maintainers = [ maintainers.miyu ];
   };
-}
+})
