From: "Avimitin" <dev@avimit.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] circt: link circt-llvm headers and libs to circt install dir
Date: Sat, 16 Dec 2023 16:17:13 +0000
Message-ID: <274755.patch.45c9efed5454@nixpkgs.nixlore.dev>
In-Reply-To: <274755@nixpkgs.nixlore.dev>
References: <274755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274755/commits/45c9efed54541d302c31ed50e899fbafe6b5b005
X-GitHub-Login: Avimitin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Avimitin <dev@avimit.in>
---
 pkgs/development/compilers/circt/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/compilers/circt/default.nix b/pkgs/development/compilers/circt/default.nix
index 6fb609699bad..b97f5ce87f84 100644
--- a/pkgs/development/compilers/circt/default.nix
+++ b/pkgs/development/compilers/circt/default.nix
@@ -67,6 +67,13 @@ stdenv.mkDerivation rec {
   outputs = [ "out" "lib" "dev" ];
 
   postInstall = ''
+    ln -s ${circt-llvm.dev}/include/* $out/include/
+
+    ln -s ${circt-llvm.lib}/lib/objects-Release $out/lib/llvm-objects-Release
+    shopt -s extglob
+    ln -s ${circt-llvm.lib}/lib/!(objects-Release) $out/lib/
+    shopt -u extglob
+
     moveToOutput lib "$lib"
   '';
 
