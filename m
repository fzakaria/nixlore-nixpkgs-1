From: "Hamed Benazha" <90040880+hbenazha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] yazi-unwrapped: Also use rust-jemalloc-sys on darwin
Date: Mon, 22 Apr 2024 12:55:23 +0000
Message-ID: <305996.patch.ee9b29d17f33@nixpkgs.nixlore.dev>
In-Reply-To: <305996@nixpkgs.nixlore.dev>
References: <305996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305996/commits/ee9b29d17f33308c21ac60d64dd3e6d8c8595ae4
X-GitHub-Login: hbenazha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: XYenon <register@xyenon.bid>
---
 pkgs/by-name/ya/yazi-unwrapped/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/ya/yazi-unwrapped/package.nix b/pkgs/by-name/ya/yazi-unwrapped/package.nix
index 8f0a3c8c7103..12350c612341 100644
--- a/pkgs/by-name/ya/yazi-unwrapped/package.nix
+++ b/pkgs/by-name/ya/yazi-unwrapped/package.nix
@@ -26,8 +26,7 @@ rustPlatform.buildRustPackage rec {
   env.YAZI_GEN_COMPLETIONS = true;
 
   nativeBuildInputs = [ installShellFiles ];
-  buildInputs = lib.optionals stdenv.isDarwin [Foundation]
-                ++ lib.optionals (!stdenv.isDarwin) [rust-jemalloc-sys];
+  buildInputs = [ rust-jemalloc-sys ] ++ lib.optionals stdenv.isDarwin [ Foundation ];
 
   postInstall = ''
     installShellCompletion --cmd yazi \
