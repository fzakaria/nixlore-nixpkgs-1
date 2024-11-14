From: "Mrmaxmeier" <Mrmaxmeier@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] imhex: set XDG_DATA_DIRS properly
Date: Thu, 14 Nov 2024 13:35:12 +0000
Message-ID: <355911.patch.13d07d35aea4@nixpkgs.nixlore.dev>
In-Reply-To: <355911@nixpkgs.nixlore.dev>
References: <355911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355911/commits/13d07d35aea4f2e9d7d84630b3986eb4c7b97276
X-GitHub-Login: Mrmaxmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows imhex to find pre-defined patterns for example.
---
 pkgs/by-name/im/imhex/package.nix | 22 +++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/im/imhex/package.nix b/pkgs/by-name/im/imhex/package.nix
index e8d0a11330f8..2c9986cc566a 100644
--- a/pkgs/by-name/im/imhex/package.nix
+++ b/pkgs/by-name/im/imhex/package.nix
@@ -80,17 +80,15 @@ stdenv'.mkDerivation (finalAttrs: {
       --replace-fail "fixup_bundle" "#fixup_bundle"
   '';
 
-  nativeBuildInputs =
-    [
-      cmake
-      llvmPackages.llvm
-      python3
-      perl
-      pkg-config
-      rsync
-    ]
-    ++ lib.optionals stdenv.isLinux [ autoPatchelfHook ]
-    ++ lib.optionals stdenv.isDarwin [ makeWrapper ];
+  nativeBuildInputs = [
+    cmake
+    llvmPackages.llvm
+    python3
+    perl
+    pkg-config
+    rsync
+    makeWrapper
+  ] ++ lib.optionals stdenv.isLinux [ autoPatchelfHook ];
 
   buildInputs = [
     capstone
@@ -133,6 +131,8 @@ stdenv'.mkDerivation (finalAttrs: {
       ''
         mkdir -p $out/share/imhex
         rsync -av --exclude="*_schema.json" ${patterns_src}/{constants,encodings,includes,magic,nodes,patterns} $out/share/imhex
+        wrapProgram $out/bin/imhex \
+          --prefix XDG_DATA_DIRS : "$out/share"
       ''
     else if stdenv.isDarwin then
       ''
