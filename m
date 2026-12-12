From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] findent: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 09:08:21 +0000
Message-ID: <601206.patch.6938f1352e41@nixpkgs.nixlore.dev>
In-Reply-To: <601206@nixpkgs.nixlore.dev>
References: <601206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601206/commits/6938f1352e41d61e392f1a270b3a8606c99073e0
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/findent/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/fi/findent/package.nix b/pkgs/by-name/fi/findent/package.nix
index 694bc9c2acd5..32d59e55dc6d 100644
--- a/pkgs/by-name/fi/findent/package.nix
+++ b/pkgs/by-name/fi/findent/package.nix
@@ -3,6 +3,7 @@
   lib,
   fetchurl,
   buildPackages,
+  bashNonInteractive,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -14,8 +15,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-N9ht5oJUO6VlXAOQfCiIwtZvKaBpndDZUffTJ7RnjSg=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   depsBuildBuild = [ buildPackages.stdenv.cc ];
 
+  # Shebang of wfindent
+  buildInputs = [ bashNonInteractive ];
+
   enableParallelBuilding = true;
 
   doCheck = true;
