From: "sodiboo" <git@sodi.boo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flutterPackages-source.*.engine: don't remove `gen`
Date: Mon, 25 Nov 2024 21:36:55 +0000
Message-ID: <359123.patch.edbb4903fa48@nixpkgs.nixlore.dev>
In-Reply-To: <359123@nixpkgs.nixlore.dev>
References: <359123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359123/commits/edbb4903fa48ac99c5af22b8bc3fb6c43f961394
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/flutter/engine/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/flutter/engine/package.nix b/pkgs/development/compilers/flutter/engine/package.nix
index 5c0e732f524f..fa11bfe01341 100644
--- a/pkgs/development/compilers/flutter/engine/package.nix
+++ b/pkgs/development/compilers/flutter/engine/package.nix
@@ -312,7 +312,7 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
-    rm -rf $out/out/$outName/{obj,gen,exe.unstripped,lib.unstripped,zip_archives}
+    rm -rf $out/out/$outName/{obj,exe.unstripped,lib.unstripped,zip_archives}
     rm $out/out/$outName/{args.gn,build.ninja,build.ninja.d,compile_commands.json,toolchain.ninja}
     find $out/out/$outName -name '*_unittests' -delete
     find $out/out/$outName -name '*_benchmarks' -delete
