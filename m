From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <git@viraptor.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gaucheBootstrap: fix darwin build
Date: Wed, 16 Oct 2024 08:23:21 +0000
Message-ID: <348978.patch.b1f1ea0ed4a2@nixpkgs.nixlore.dev>
In-Reply-To: <348978@nixpkgs.nixlore.dev>
References: <348978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348978/commits/b1f1ea0ed4a2ffe35b89419ec085f173606c9365
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add the required framework.
---
 pkgs/development/interpreters/gauche/boot.nix | 21 ++++++++++++-------
 1 file changed, 13 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/interpreters/gauche/boot.nix b/pkgs/development/interpreters/gauche/boot.nix
index 497ebba15557..04b69b524067 100644
--- a/pkgs/development/interpreters/gauche/boot.nix
+++ b/pkgs/development/interpreters/gauche/boot.nix
@@ -10,6 +10,7 @@
   zlib,
   mbedtls,
   cacert,
+  darwin,
 }:
 
 stdenv.mkDerivation rec {
@@ -28,14 +29,18 @@ stdenv.mkDerivation rec {
     texinfo
   ];
 
-  buildInputs = [
-    libiconv
-    gdbm
-    openssl
-    zlib
-    mbedtls
-    cacert
-  ];
+  buildInputs =
+    [
+      libiconv
+      gdbm
+      openssl
+      zlib
+      mbedtls
+      cacert
+    ]
+    ++ lib.optionals (stdenv.isDarwin) [
+      darwin.apple_sdk_11_0.frameworks.CoreServices
+    ];
 
   postPatch = ''
     patchShebangs .
