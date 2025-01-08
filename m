From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnu-cim: unbreak
Date: Wed, 08 Jan 2025 01:58:29 +0000
Message-ID: <372000.patch.a1b9b3568df4@nixpkgs.nixlore.dev>
In-Reply-To: <372000@nixpkgs.nixlore.dev>
References: <372000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372000/commits/a1b9b3568df4afdc011f203d9298ae274cd4d513
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes https://hydra.nixos.org/build/282658902
---
 pkgs/by-name/gn/gnu-cim/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gn/gnu-cim/package.nix b/pkgs/by-name/gn/gnu-cim/package.nix
index bf2835959ff1..b2c339d45a39 100644
--- a/pkgs/by-name/gn/gnu-cim/package.nix
+++ b/pkgs/by-name/gn/gnu-cim/package.nix
@@ -29,7 +29,13 @@ stdenv.mkDerivation rec {
     done
   '';
 
-  env.CFLAGS = lib.optionalString stdenv.cc.isClang "-Wno-return-type -Wno-error=implicit-function-declaration -Wno-error=implicit-int";
+  # lib.escapeShellArgs does not work
+  env.CFLAGS = lib.concatStringsSep " " [
+    "-Wno-error=implicit-function-declaration"
+    "-Wno-error=implicit-int"
+    "-Wno-error=return-mismatch"
+    "-Wno-error=incompatible-pointer-types"
+  ];
 
   doCheck = true;
 
