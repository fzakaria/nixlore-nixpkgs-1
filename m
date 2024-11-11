From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Revert "p11-kit: fix check flag conditionalization"
Date: Mon, 11 Nov 2024 16:25:03 +0000
Message-ID: <355229.patch.919630aa4cca@nixpkgs.nixlore.dev>
In-Reply-To: <355229@nixpkgs.nixlore.dev>
References: <355229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355229/commits/919630aa4ccad5267c37bbde82340bdb920c8968
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No longer required to avoid rebuilds.

This reverts commit 2cb56f387af6364695f4d5b2dd779bcd3849d89b.
---
 pkgs/by-name/p1/p11-kit/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/p1/p11-kit/package.nix b/pkgs/by-name/p1/p11-kit/package.nix
index 316265e07bef..cd041289a6a2 100644
--- a/pkgs/by-name/p1/p11-kit/package.nix
+++ b/pkgs/by-name/p1/p11-kit/package.nix
@@ -60,7 +60,7 @@ stdenv.mkDerivation rec {
     ]))
   ];
 
-  ${if stdenv.buildPlatform.isDarwin && stdenv.buildPlatform.isx86_64 then "mesonCheckFlags" else null} = [
+  mesonCheckFlags = lib.optionals (stdenv.buildPlatform.isDarwin && stdenv.buildPlatform.isx86_64) [
     # Tests regularly exceed the default timeout on `x86_64-darwin`.
     "--timeout-multiplier=0"
   ];
