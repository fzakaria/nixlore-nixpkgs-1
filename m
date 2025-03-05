From: "3JlOy_PYCCKUI" <3jl0y_pycckui@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] umurmur: add patch that fixes the crash
Date: Wed, 05 Mar 2025 20:18:13 +0000
Message-ID: <387384.patch.45356cfc345c@nixpkgs.nixlore.dev>
In-Reply-To: <387384@nixpkgs.nixlore.dev>
References: <387384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387384/commits/45356cfc345c9f2c3ce41510580be6cf05070f50
X-GitHub-Login: 3JlOy-PYCCKUi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/um/umurmur/package.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/um/umurmur/package.nix b/pkgs/by-name/um/umurmur/package.nix
index 60f42bf77bdc..2e1cd0ceb61a 100644
--- a/pkgs/by-name/um/umurmur/package.nix
+++ b/pkgs/by-name/um/umurmur/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   autoreconfHook,
   openssl,
   protobufc,
@@ -26,10 +27,13 @@ stdenv.mkDerivation rec {
     libconfig
   ];
 
-  # https://github.com/umurmur/umurmur/issues/176
-  postPatch = ''
-    sed -i '/CRYPTO_mem_ctrl(CRYPTO_MEM_CHECK_ON);/d' src/ssli_openssl.c
-  '';
+  patches = [
+    # https://github.com/umurmur/umurmur/issues/175
+    (fetchpatch {
+      url = "https://github.com/umurmur/umurmur/commit/2c7353eaabb88544affc0b0d32d2611994169159.patch";
+      hash = "sha256-Ws4Eqb6yI5Vnwfeu869hDtisi8NcobEK6dC7RWnWSJA=";
+    })
+  ];
 
   configureFlags = [
     "--with-ssl=openssl"
@@ -43,6 +47,7 @@ stdenv.mkDerivation rec {
     platforms = platforms.all;
     # never built on aarch64-darwin since first introduction in nixpkgs
     broken = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64;
+    maintainers = with lib.maintainers; [ _3JlOy-PYCCKUi ];
     mainProgram = "umurmurd";
   };
 }
