From: "rein" <manavrj.07@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] watchman: family's executable scripts
Date: Sun, 22 Dec 2024 12:24:21 +0000
Message-ID: <367358.patch.b3c70a9b62ee@nixpkgs.nixlore.dev>
In-Reply-To: <367358@nixpkgs.nixlore.dev>
References: <367358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367358/commits/b3c70a9b62ee8bdd64e0b760c22d89a64f97c44e
X-GitHub-Login: qxrein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. Added python3 to both nativeBuildInputs and buildInputs to ensure Python is available during build and runtime.

2. Added a postInstall phase that:
- Creates the necessary bin directory
- Installs all Python scripts from watchman/python/bin/
- Updates the shebangs to use the correct Python path from Nix
---
 pkgs/by-name/wa/watchman/package.nix | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/wa/watchman/package.nix b/pkgs/by-name/wa/watchman/package.nix
index 8ee1aaf2c3b4..d1565ed50899 100644
--- a/pkgs/by-name/wa/watchman/package.nix
+++ b/pkgs/by-name/wa/watchman/package.nix
@@ -32,6 +32,7 @@
   gtest,
 
   nix-update-script,
+  python3,
 
   stateDir ? "",
 }:
@@ -56,6 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
     rustPlatform.cargoSetupHook
     ensureNewerSourcesForZipFilesHook
     removeReferencesTo
+    python3
   ];
 
   buildInputs =
@@ -72,6 +74,7 @@ stdenv.mkDerivation (finalAttrs: {
       fbthrift
       fb303
       cpptoml
+      python3
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       apple-sdk_11
@@ -102,11 +105,24 @@ stdenv.mkDerivation (finalAttrs: {
     cp ${./Cargo.lock} ${finalAttrs.cargoRoot}/Cargo.lock
   '';
 
+  postInstall = ''
+    # Install Python scripts
+    mkdir -p $out/bin
+    for script in watchman/python/bin/*; do
+      if [ -f "$script" ]; then
+        install -Dm755 "$script" "$out/bin/$(basename "$script")"
+        # Update shebang to use the correct Python
+        substituteInPlace "$out/bin/$(basename "$script")" \
+          --replace "/usr/bin/env python3" "${python3}/bin/python3"
+      fi
+    done
+  '';
+  
   postFixup = ''
     # TODO: Do this in `fmt` rather than downstream.
     remove-references-to -t ${folly.fmt.dev} $out/bin/*
   '';
-
+  
   passthru.updateScript = nix-update-script { };
 
   meta = {
