From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 070/100] wangle: set `__darwinAllowLocalNetworking`
Date: Tue, 19 Nov 2024 15:14:23 +0000
Message-ID: <357299.patch.ed047d1a767f@nixpkgs.nixlore.dev>
In-Reply-To: <357299@nixpkgs.nixlore.dev>
References: <357299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357299/commits/ed047d1a767fa99d2ae0ef240fe26d8be724db16
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ad8aa38bc71e64df8acfcf17d732e5a72bc2ad42)
---
 pkgs/by-name/wa/wangle/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/wa/wangle/package.nix b/pkgs/by-name/wa/wangle/package.nix
index 3f4eeb65dcfe..1c778c65aad1 100644
--- a/pkgs/by-name/wa/wangle/package.nix
+++ b/pkgs/by-name/wa/wangle/package.nix
@@ -61,6 +61,8 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "BUILD_TESTS" finalAttrs.finalPackage.doCheck)
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   doCheck = true;
 
   preCheck =
