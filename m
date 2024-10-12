From: "Shogo Takata" <peshogo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] circt: fix build failure on darwin platforms
Date: Sat, 12 Oct 2024 00:19:36 +0000
Message-ID: <348019.patch.d24b911161ee@nixpkgs.nixlore.dev>
In-Reply-To: <348019@nixpkgs.nixlore.dev>
References: <348019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348019/commits/d24b911161eee648457643546beaa1e1cbf74e0a
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/circt/circt-llvm.nix | 2 +-
 pkgs/by-name/ci/circt/package.nix    | 6 ++++++
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ci/circt/circt-llvm.nix b/pkgs/by-name/ci/circt/circt-llvm.nix
index f5f7a685e2f4..6c9ec00564dd 100644
--- a/pkgs/by-name/ci/circt/circt-llvm.nix
+++ b/pkgs/by-name/ci/circt/circt-llvm.nix
@@ -80,7 +80,7 @@ stdenv.mkDerivation {
   #
   # Inspired by fixDarwinDylibNames.
   postFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    local flags=(-delete_rpath @loader_path/../lib)
+    local flags
     for file in "$lib"/lib/*.dylib; do
       flags+=(-change @rpath/"$(basename "$file")" "$file")
     done
diff --git a/pkgs/by-name/ci/circt/package.nix b/pkgs/by-name/ci/circt/package.nix
index 7a3f6f989962..180fc1d2fbe4 100644
--- a/pkgs/by-name/ci/circt/package.nix
+++ b/pkgs/by-name/ci/circt/package.nix
@@ -72,6 +72,12 @@ stdenv.mkDerivation rec {
   doCheck = true;
   checkTarget = "check-circt check-circt-integration";
 
+  preCheck = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    echo moving libarc-jit-env.dylib to '$lib' before check because archilator links to the output path
+    mkdir -pv $lib/lib
+    cp -v ./lib/libarc-jit-env.dylib $lib/lib
+  '';
+
   outputs = [
     "out"
     "lib"
