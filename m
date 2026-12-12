From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] redo-sh: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 11:53:09 +0000
Message-ID: <601286.patch.1adc4fdf1768@nixpkgs.nixlore.dev>
In-Reply-To: <601286@nixpkgs.nixlore.dev>
References: <601286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601286/commits/1adc4fdf176821b6138c97c54839abbecd05f7e1
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/redo-sh/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/re/redo-sh/package.nix b/pkgs/by-name/re/redo-sh/package.nix
index 0ee857ea57e5..3cf10ac21120 100644
--- a/pkgs/by-name/re/redo-sh/package.nix
+++ b/pkgs/by-name/re/redo-sh/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   makeWrapper,
+  bashNonInteractive,
   coreutils,
 }:
 
@@ -15,8 +16,14 @@ stdenv.mkDerivation {
     hash = "sha256-h9C/8ti8TBRM66OLYOk+TotwmDCIZBRvJ0tJKdYAwaQ=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ makeWrapper ];
 
+  # Shebangs of the wrapped redo scripts
+  buildInputs = [ bashNonInteractive ];
+
   sourceRoot = ".";
 
   installPhase = ''
