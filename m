From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] stacks: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 20:33:04 +0000
Message-ID: <601015.patch.2d82173973a0@nixpkgs.nixlore.dev>
In-Reply-To: <601015@nixpkgs.nixlore.dev>
References: <601015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601015/commits/2d82173973a0c250ffe1535d37405b070fa5e6ad
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stacks/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/st/stacks/package.nix b/pkgs/by-name/st/stacks/package.nix
index 46bed3ec1250..0329aacdea58 100644
--- a/pkgs/by-name/st/stacks/package.nix
+++ b/pkgs/by-name/st/stacks/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  bashNonInteractive,
   zlib,
 }:
 
@@ -13,7 +14,13 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-ncUeo1bWDrRVewstGohUqvrkkq7Yf5dOAknMCapedlA=";
   };
 
-  buildInputs = [ zlib ];
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  buildInputs = [
+    bashNonInteractive # Shebangs of the stacks-* bash scripts
+    zlib
+  ];
 
   meta = {
     description = "Software pipeline for building loci from short-read sequences";
