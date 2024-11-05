From: "Marc Plano-Lesay" <kernald@enoent.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trunk: fix darwin build
Date: Tue, 05 Nov 2024 06:48:11 +0000
Message-ID: <353764.patch.c71cc4be1e55@nixpkgs.nixlore.dev>
In-Reply-To: <353764@nixpkgs.nixlore.dev>
References: <353764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353764/commits/c71cc4be1e55ca6953a0770f08d062334886819c
X-GitHub-Login: Kernald
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fails to build without openssl.
---
 pkgs/development/tools/trunk/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/tools/trunk/default.nix b/pkgs/development/tools/trunk/default.nix
index 0acd5fc66141..52e3d8e03741 100644
--- a/pkgs/development/tools/trunk/default.nix
+++ b/pkgs/development/tools/trunk/default.nix
@@ -20,9 +20,7 @@ rustPlatform.buildRustPackage rec {
   };
 
   nativeBuildInputs = [ pkg-config ];
-  buildInputs = if stdenv.hostPlatform.isDarwin
-    then [ CoreServices SystemConfiguration ]
-    else [ openssl ];
+  buildInputs = [ openssl ];
   # requires network
   checkFlags = [ "--skip=tools::tests::download_and_install_binaries" ];
 
