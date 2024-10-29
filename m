From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/35] darwin.copyfile: remove code for macOS < 11
Date: Tue, 29 Oct 2024 15:25:55 +0000
Message-ID: <352129.patch.c57905878978@nixpkgs.nixlore.dev>
In-Reply-To: <352129@nixpkgs.nixlore.dev>
References: <352129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352129/commits/c579058789780f869e7377916a8688ceace8f2a2
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../darwin/apple-source-releases/copyfile/package.nix  | 10 +---------
 1 file changed, 1 insertion(+), 9 deletions(-)

diff --git a/pkgs/os-specific/darwin/apple-source-releases/copyfile/package.nix b/pkgs/os-specific/darwin/apple-source-releases/copyfile/package.nix
index 3382128b0e91..1edde5a1d8c6 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/copyfile/package.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/copyfile/package.nix
@@ -1,16 +1,12 @@
 {
   lib,
   apple-sdk,
-  apple-sdk_10_13,
-  apple-sdk_11,
   mkAppleDerivation,
   stdenvNoCC,
 }:
 
 let
-  # The 10.12 SDK doesn’t have the files needed in the same places or possibly at all.
-  # Just use the 11.x SDK to make things easier.
-  xnu = apple-sdk_11.sourceRelease "xnu";
+  xnu = apple-sdk.sourceRelease "xnu";
 
   privateHeaders = stdenvNoCC.mkDerivation {
     name = "copyfile-deps-private-headers";
@@ -90,9 +86,5 @@ mkAppleDerivation {
 
   env.NIX_CFLAGS_COMPILE = "-I${privateHeaders}/include";
 
-  buildInputs = lib.optionals (lib.versionOlder (lib.getVersion apple-sdk) "10.13") [
-    (apple-sdk_10_13.override { enableBootstrap = true; })
-  ];
-
   meta.description = "Darwin file copying library";
 }
