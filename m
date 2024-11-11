From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Revert "p11-kit: conditionalize check flags for now"
Date: Mon, 11 Nov 2024 16:25:04 +0000
Message-ID: <355229.patch.dc821668af86@nixpkgs.nixlore.dev>
In-Reply-To: <355229@nixpkgs.nixlore.dev>
References: <355229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355229/commits/dc821668af86b0e6619edd899f854fd688eb6eb7
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No longer required to avoid rebuilds.

This reverts commit 34f5abab7a2e7b02d4ca67bf4ea1b0979f061dcf.
---
 pkgs/by-name/p1/p11-kit/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/p1/p11-kit/package.nix b/pkgs/by-name/p1/p11-kit/package.nix
index cd041289a6a2..83db51f8f3e2 100644
--- a/pkgs/by-name/p1/p11-kit/package.nix
+++ b/pkgs/by-name/p1/p11-kit/package.nix
@@ -60,7 +60,7 @@ stdenv.mkDerivation rec {
     ]))
   ];
 
-  mesonCheckFlags = lib.optionals (stdenv.buildPlatform.isDarwin && stdenv.buildPlatform.isx86_64) [
+  mesonCheckFlags = [
     # Tests regularly exceed the default timeout on `x86_64-darwin`.
     "--timeout-multiplier=0"
   ];
