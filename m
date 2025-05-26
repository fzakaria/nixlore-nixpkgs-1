From: "re:fi.64" <hello@refi64.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oha: Use system jemalloc
Date: Mon, 26 May 2025 09:43:56 +0000
Message-ID: <411068.patch.7194aa5f4c1d@nixpkgs.nixlore.dev>
In-Reply-To: <411068@nixpkgs.nixlore.dev>
References: <411068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411068/commits/7194aa5f4c1d2332e80287d95023a9a98aa3ec40
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

jemalloc-sys hardcodes the build system's pagesize (#202863), making it
incompatible with systems that don't have the standard 4k page size
(such as Asahi Linux).

(cherry picked from commit 77c45ea139cdc330f1dd651beee948060d33fcea)
---
 pkgs/by-name/oh/oha/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/oh/oha/package.nix b/pkgs/by-name/oh/oha/package.nix
index 20cadb0eff29..e0443aa161ab 100644
--- a/pkgs/by-name/oh/oha/package.nix
+++ b/pkgs/by-name/oh/oha/package.nix
@@ -5,6 +5,7 @@
   stdenv,
   pkg-config,
   openssl,
+  rust-jemalloc-sys,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -27,6 +28,7 @@ rustPlatform.buildRustPackage rec {
 
   buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
     openssl
+    rust-jemalloc-sys
   ];
 
   # tests don't work inside the sandbox
