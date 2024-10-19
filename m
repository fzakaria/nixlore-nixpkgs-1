From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gbenchmark: fix cross compilation
Date: Sat, 19 Oct 2024 14:19:33 +0000
Message-ID: <349788.patch.56f3a51846e0@nixpkgs.nixlore.dev>
In-Reply-To: <349788@nixpkgs.nixlore.dev>
References: <349788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349788/commits/56f3a51846e0cca0baea2755267770c59b743f53
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gtest is actually checked at build time not only at check time.
When cross compiling checkInputs are also ignored, because 'doCheck =
false;'. By adding it to buildInputs we can fix cross compilation.
---
 pkgs/development/libraries/gbenchmark/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/gbenchmark/default.nix b/pkgs/development/libraries/gbenchmark/default.nix
index 180ff455342e..0d3a8cc360ea 100644
--- a/pkgs/development/libraries/gbenchmark/default.nix
+++ b/pkgs/development/libraries/gbenchmark/default.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ cmake ninja ];
 
-  checkInputs = [ gtest ];
+  buildInputs = [ gtest ];
 
   cmakeFlags = [
     (lib.cmakeBool "BENCHMARK_USE_BUNDLED_GTEST" false)
