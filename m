From: "Azat Bahawi" <azat@bahawi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] autoPatchelfHook: fix tests
Date: Fri, 23 Aug 2024 10:09:50 +0000
Message-ID: <336741.patch.c5e8f89f3aac@nixpkgs.nixlore.dev>
In-Reply-To: <336741@nixpkgs.nixlore.dev>
References: <336741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336741/commits/c5e8f89f3aacae0fd763fdcab1de71b387c96e19
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/test/auto-patchelf-hook/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/test/auto-patchelf-hook/package.nix b/pkgs/test/auto-patchelf-hook/package.nix
index be03ee68c039..7b8fb5fdfc9e 100644
--- a/pkgs/test/auto-patchelf-hook/package.nix
+++ b/pkgs/test/auto-patchelf-hook/package.nix
@@ -59,7 +59,10 @@ stdenv.mkDerivation {
 
   # Additional phase performing the actual test.
   installCheckPhase =
-    let allDeps = runtimeDependencies ++ [ (lib.getLib freetype) ];
+    let allDeps = runtimeDependencies ++ [
+        (lib.getLib stdenv.cc.libc)
+        (lib.getLib freetype)
+      ];
     in
     ''
       local binary="$out/bin/ToneLib-Jam"
