From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] darwin.copyfile: use a bootstrap SDK
Date: Thu, 07 Nov 2024 07:29:18 +0000
Message-ID: <354162.patch.2a61b919d2d3@nixpkgs.nixlore.dev>
In-Reply-To: <354162@nixpkgs.nixlore.dev>
References: <354162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354162/commits/2a61b919d2d3f397f6878eee8091a2459757cc1d
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is required to avoid an infinite recursion via `darwin.libutil`
on `x86_64-darwin`.
---
 .../darwin/apple-source-releases/copyfile/package.nix           | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/darwin/apple-source-releases/copyfile/package.nix b/pkgs/os-specific/darwin/apple-source-releases/copyfile/package.nix
index 29b41f60b054..3382128b0e91 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/copyfile/package.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/copyfile/package.nix
@@ -91,7 +91,7 @@ mkAppleDerivation {
   env.NIX_CFLAGS_COMPILE = "-I${privateHeaders}/include";
 
   buildInputs = lib.optionals (lib.versionOlder (lib.getVersion apple-sdk) "10.13") [
-    apple-sdk_10_13
+    (apple-sdk_10_13.override { enableBootstrap = true; })
   ];
 
   meta.description = "Darwin file copying library";
