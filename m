From: "Kiara Grouwstra" <kiara.grouwstra@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nickel: enable `nix-experimental` feature flag
Date: Sat, 22 Feb 2025 11:17:09 +0000
Message-ID: <384215.patch.9918c46bd2c5@nixpkgs.nixlore.dev>
In-Reply-To: <384215@nixpkgs.nixlore.dev>
References: <384215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384215/commits/9918c46bd2c5ba1548b8de4a2acff36d9e127746
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nickel/package.nix | 21 ++++++++++++++++++---
 1 file changed, 18 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ni/nickel/package.nix b/pkgs/by-name/ni/nickel/package.nix
index 4ea0423a3df8..53ea84f976d5 100644
--- a/pkgs/by-name/ni/nickel/package.nix
+++ b/pkgs/by-name/ni/nickel/package.nix
@@ -1,10 +1,14 @@
 {
   lib,
+  boost,
   rustPlatform,
   fetchFromGitHub,
   python3,
   versionCheckHook,
+  pkg-config,
+  nix,
   nix-update-script,
+  enableNixImport ? true,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -26,16 +30,27 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "-p nickel-lang-lsp"
   ];
 
-  nativeBuildInputs = [
-    python3
+  nativeBuildInputs =
+    [
+      python3
+    ]
+    ++ lib.optionals enableNixImport [
+      pkg-config
+    ];
+
+  buildInputs = lib.optionals enableNixImport [
+    nix
+    boost
   ];
 
+  buildFeatures = lib.optionals enableNixImport [ "nix-experimental" ];
+
   outputs = [
     "out"
     "nls"
   ];
 
-  # This fixes the way comrak is defined as a dependency, without the sed the build fails:
+  # This fixes the way comrak is defined as a dependency, without it the build fails:
   #
   # cargo metadata failure: error: Package `nickel-lang-core v0.10.0
   # (/build/source/core)` does not have feature `comrak`. It has an optional
