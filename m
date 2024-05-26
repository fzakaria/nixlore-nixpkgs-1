From: "Bas van Dijk" <bas@van.dijk.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wasmtime: disable checks on all aarch64 platforms
Date: Sun, 26 May 2024 07:56:04 +0000
Message-ID: <314788.patch.8df00c866a93@nixpkgs.nixlore.dev>
In-Reply-To: <314788@nixpkgs.nixlore.dev>
References: <314788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314788/commits/8df00c866a9309186f33ec343ec8b9d7918e713a
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cbb848547a29a483935ee3baff3813a988698756)
---
 pkgs/development/interpreters/wasmtime/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/wasmtime/default.nix b/pkgs/development/interpreters/wasmtime/default.nix
index 19875623a1d0..c210b7a29f4c 100644
--- a/pkgs/development/interpreters/wasmtime/default.nix
+++ b/pkgs/development/interpreters/wasmtime/default.nix
@@ -34,7 +34,7 @@ rustPlatform.buildRustPackage rec {
     (isx86_64 -> sse3Support && ssse3Support && sse4_1Support) &&
     # The dependency `wasi-preview1-component-adapter` fails to build because of:
     # error: linker `rust-lld` not found
-    !(isAarch64 && stdenv.isDarwin);
+    !isAarch64;
 
   postInstall = ''
     # move libs from out to dev
