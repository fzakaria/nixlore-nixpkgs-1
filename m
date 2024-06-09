From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pagefind: fix eval
Date: Sun, 09 Jun 2024 14:39:51 +0000
Message-ID: <318539.patch.1d2187cc5d21@nixpkgs.nixlore.dev>
In-Reply-To: <318539@nixpkgs.nixlore.dev>
References: <318539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318539/commits/1d2187cc5d21bdbb4c03aa33f2be7b9aa3fbd0ed
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: bf13eca852ac ("rustc: disable wasm32 if some gcc options are set")
---
 pkgs/applications/misc/pagefind/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/pagefind/default.nix b/pkgs/applications/misc/pagefind/default.nix
index f72d999fc896..aa0fb08984ed 100644
--- a/pkgs/applications/misc/pagefind/default.nix
+++ b/pkgs/applications/misc/pagefind/default.nix
@@ -8,6 +8,7 @@
 , gzip
 , nodejs
 , rustc
+, stdenv
 , wasm-bindgen-cli
 , wasm-pack
 }:
