From: "Matteo Pacini" <m+github@matteopacini.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dura: fix build
Date: Thu, 09 Jan 2025 15:45:22 +0000
Message-ID: <372409.patch.612ea6490f4f@nixpkgs.nixlore.dev>
In-Reply-To: <372409@nixpkgs.nixlore.dev>
References: <372409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372409/commits/612ea6490f4fa6e39359b34ff4c080cc16222c8d
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/dura/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tools/misc/dura/default.nix b/pkgs/development/tools/misc/dura/default.nix
index b6a76b78d6a1..2b1e38d295aa 100644
--- a/pkgs/development/tools/misc/dura/default.nix
+++ b/pkgs/development/tools/misc/dura/default.nix
@@ -6,6 +6,7 @@
   openssl,
   pkg-config,
   Security,
+  zlib,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -30,6 +31,7 @@ rustPlatform.buildRustPackage rec {
   buildInputs =
     [
       openssl
+      zlib
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       Security
