From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] sile: reorder callPackage arguments like in expression
Date: Mon, 04 Nov 2024 09:01:59 +0000
Message-ID: <353607.patch.e37658c6f144@nixpkgs.nixlore.dev>
In-Reply-To: <353607@nixpkgs.nixlore.dev>
References: <353607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353607/commits/e37658c6f144b627231cce1be5b12918bb728a01
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sile/package.nix | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/si/sile/package.nix b/pkgs/by-name/si/sile/package.nix
index 392f8b5cd542..a3c951466b10 100644
--- a/pkgs/by-name/si/sile/package.nix
+++ b/pkgs/by-name/si/sile/package.nix
@@ -1,20 +1,27 @@
 {
   lib,
   stdenv,
-  darwin,
   fetchurl,
-  makeWrapper,
-  pkg-config,
-  poppler_utils,
+
+  # nativeBuildInputs
   gitMinimal,
+  pkg-config,
+  makeWrapper,
+
+  # buildInputs
+  lua,
   harfbuzz,
   icu,
   fontconfig,
-  lua,
   libiconv,
+  darwin,
+  # FONTCONFIG_FILE
   makeFontsConf,
   gentium,
+
+  # passthru.tests
   runCommand,
+  poppler_utils,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
