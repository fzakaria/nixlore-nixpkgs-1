From: "theverygaming" <theverygaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nng: build with BUILD_SHARED_LIBS
Date: Tue, 31 Dec 2024 01:17:58 +0000
Message-ID: <369540.patch.b21dd81c5a26@nixpkgs.nixlore.dev>
In-Reply-To: <369540@nixpkgs.nixlore.dev>
References: <369540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369540/commits/b21dd81c5a26d05fbbddd2a9d55e284e50d84a6c
X-GitHub-Login: theverygaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nn/nng/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/nn/nng/package.nix b/pkgs/by-name/nn/nng/package.nix
index a10611f3a89a..ec6f960b044f 100644
--- a/pkgs/by-name/nn/nng/package.nix
+++ b/pkgs/by-name/nn/nng/package.nix
@@ -27,7 +27,10 @@ stdenv.mkDerivation rec {
   buildInputs = lib.optionals mbedtlsSupport [ mbedtls ];
 
   cmakeFlags =
-    [ "-G Ninja" ]
+    [
+      "-G Ninja"
+      (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
+    ]
     ++ lib.optionals mbedtlsSupport [
       "-DMBEDTLS_ROOT_DIR=${mbedtls}"
       "-DNNG_ENABLE_TLS=ON"
