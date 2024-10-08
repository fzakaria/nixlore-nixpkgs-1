From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] julia_111: 1.11.0 -> 1.11.1
Date: Tue, 08 Oct 2024 22:33:58 +0000
Message-ID: <347361.patch.bc84d24ec913@nixpkgs.nixlore.dev>
In-Reply-To: <347361@nixpkgs.nixlore.dev>
References: <347361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347361/commits/bc84d24ec913af5f32236cedb25f6adfa2b61115
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/julia/default.nix | 12 +++---------
 1 file changed, 3 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/compilers/julia/default.nix b/pkgs/development/compilers/julia/default.nix
index 6b37255f3893..6a805b5ccb83 100644
--- a/pkgs/development/compilers/julia/default.nix
+++ b/pkgs/development/compilers/julia/default.nix
@@ -1,4 +1,4 @@
-{ callPackage, fetchpatch }:
+{ callPackage }:
 
 let
   juliaWithPackages = callPackage ../../julia-modules { };
@@ -69,16 +69,10 @@ in
     { });
   julia_111 = wrapJulia (callPackage
     (import ./generic.nix {
-      version = "1.11.0";
-      hash = "sha256-jXd4DNBEhOIfnDgFvmsb1WppvL5srt8kheiZIF2FyHQ=";
+      version = "1.11.1";
+      hash = "sha256-pJuATeboagP+Jsc/WIUeruH/JD1yBPK1rk28XB3CdY0=";
       patches = [
         ./patches/1.11/0002-skip-failing-and-flaky-tests.patch
-        # [build] avoid libedit linkage and align libccalllazy* SONAMEs
-        # https://github.com/JuliaLang/julia/pull/55968
-        (fetchpatch {
-          url = "https://github.com/JuliaLang/julia/commit/77c5875b3cbe85e7fb0bb5a7e796809c901ede95.patch";
-          hash = "sha256-wDAB3VVI6JfOyyFbAktdAe2Im/HbAciq9yFI4HIpWvY=";
-        })
       ];
     })
     { });
