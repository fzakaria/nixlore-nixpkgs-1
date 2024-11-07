From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Revert "python{27,39,310,311,312,313,314}: use a bootstrap SDK on Darwin"
Date: Thu, 07 Nov 2024 19:10:54 +0000
Message-ID: <354296.patch.a061b02a6fc1@nixpkgs.nixlore.dev>
In-Reply-To: <354296@nixpkgs.nixlore.dev>
References: <354296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354296/commits/a061b02a6fc13985524e3fb5bf1da25b950d42ef
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No longer necessary to mask an unwanted Python rebuild.

This reverts commit c455166b5f3e62357fd0c40be2721dd78c36cfca.
---
 pkgs/development/interpreters/python/cpython/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
index a7b34e3329d1..20c7c0c145ef 100644
--- a/pkgs/development/interpreters/python/cpython/default.nix
+++ b/pkgs/development/interpreters/python/cpython/default.nix
@@ -180,7 +180,7 @@ let
     darwin.apple_sdk.frameworks.Cocoa
   ] ++ optionals stdenv.hostPlatform.isDarwin [
     # Work around for ld64 crashes on x86_64-darwin. Remove once 11.0 becomes the default.
-    (apple-sdk_11.override { enableBootstrap = true; })
+    apple-sdk_11
   ] ++ optionals stdenv.hostPlatform.isMinGW [
     windows.dlfcn
     windows.mingw_w64_pthreads
