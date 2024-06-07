From: "MilesCranmer" <miles.cranmer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/39] leave on warning
Date: Fri, 07 Jun 2024 04:06:48 +0000
Message-ID: <317900.patch.3996a2be67b5@nixpkgs.nixlore.dev>
In-Reply-To: <317900@nixpkgs.nixlore.dev>
References: <317900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317900/commits/3996a2be67b57fde121327dba3bcb802719f0147
X-GitHub-Login: MilesCranmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/julia/generic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/julia/generic.nix b/pkgs/development/compilers/julia/generic.nix
index 2312175aa4dd..f9a0224ca670 100644
--- a/pkgs/development/compilers/julia/generic.nix
+++ b/pkgs/development/compilers/julia/generic.nix
@@ -71,7 +71,7 @@ stdenv.mkDerivation rec {
 
   NIX_CFLAGS_COMPILE = [] ++ lib.optionals stdenv.isDarwin [
     "-Wno-error=implicit-function-declaration"
-    "-Wno-elaborated-enum-base"
+    "-Wno-error=elaborated-enum-base"
   ];
   # TODO: figure out how to re-enable these as errors?
 
