From: "AlisterH" <alister.hood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gwc: fix build with gcc14
Date: Fri, 06 Jun 2025 04:43:23 +0000
Message-ID: <414423.patch.a6beac4efd6a@nixpkgs.nixlore.dev>
In-Reply-To: <414423@nixpkgs.nixlore.dev>
References: <414423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414423/commits/a6beac4efd6a088affd88fa2bbad647144dd0185
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 66f488758519366e5a8de3f13e31ca271e52ca88)
---
 pkgs/by-name/gw/gwc/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/gw/gwc/package.nix b/pkgs/by-name/gw/gwc/package.nix
index ee0c97523fcd..1fa2a34e019c 100644
--- a/pkgs/by-name/gw/gwc/package.nix
+++ b/pkgs/by-name/gw/gwc/package.nix
@@ -37,6 +37,12 @@ stdenv.mkDerivation rec {
     fftw
   ];
 
+  env.NIX_CFLAGS_COMPILE = toString [
+    "-Wno-error=implicit-function-declaration"
+    "-Wno-error=int-conversion"
+    "-Wno-error=incompatible-pointer-types"
+  ];
+
   enableParallelBuilding = false; # Fails to generate machine.h in time.
 
   meta = with lib; {
