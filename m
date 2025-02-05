From: "Sergei Zimmerman" <145775305+xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] castxml: fix cross
Date: Wed, 05 Feb 2025 20:47:27 +0000
Message-ID: <379697.patch.3d31db331e0d@nixpkgs.nixlore.dev>
In-Reply-To: <379697@nixpkgs.nixlore.dev>
References: <379697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379697/commits/3d31db331e0d976b1edc1739bc80e7c5bee537eb
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is due to the fact that python3.pkgs is not spliced [1].

[1]: https://github.com/NixOS/nixpkgs/issues/211340
---
 pkgs/by-name/ca/castxml/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/castxml/package.nix b/pkgs/by-name/ca/castxml/package.nix
index 8368a4aa2383..75b5e1825141 100644
--- a/pkgs/by-name/ca/castxml/package.nix
+++ b/pkgs/by-name/ca/castxml/package.nix
@@ -5,7 +5,7 @@
   libffi,
   libxml2,
   llvmPackages,
-  python3,
+  sphinx,
   stdenv,
   testers,
   zlib,
@@ -16,7 +16,6 @@
 
 let
   inherit (llvmPackages) libclang llvm;
-  inherit (python3.pkgs) sphinx;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "castxml";
