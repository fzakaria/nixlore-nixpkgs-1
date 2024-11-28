From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] cargo-audit: remove openssl dependency on Darwin
Date: Thu, 28 Nov 2024 06:01:38 +0000
Message-ID: <359737.patch.c97ecc393fee@nixpkgs.nixlore.dev>
In-Reply-To: <359737@nixpkgs.nixlore.dev>
References: <359737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359737/commits/c97ecc393fee5338b2a5931d2a08d80dd86207b7
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-audit/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-audit/package.nix b/pkgs/by-name/ca/cargo-audit/package.nix
index 278182395abf..d9f46fc66af2 100644
--- a/pkgs/by-name/ca/cargo-audit/package.nix
+++ b/pkgs/by-name/ca/cargo-audit/package.nix
@@ -5,6 +5,7 @@
   pkg-config,
   openssl,
   zlib,
+  stdenv,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -23,10 +24,13 @@ rustPlatform.buildRustPackage rec {
     pkg-config
   ];
 
-  buildInputs = [
-    openssl
-    zlib
-  ];
+  buildInputs =
+    [
+      zlib
+    ]
+    ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
+      openssl
+    ];
 
   buildFeatures = [ "fix" ];
 
