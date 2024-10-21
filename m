From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] isa-l: add package tests for igzip
Date: Mon, 21 Oct 2024 07:22:49 +0000
Message-ID: <350167.patch.137e9abd990f@nixpkgs.nixlore.dev>
In-Reply-To: <350167@nixpkgs.nixlore.dev>
References: <350167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350167/commits/137e9abd990f91096f5dc16e9022970539f077b6
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test the compression and decompression functionality of igzip.
---
 pkgs/development/libraries/isa-l/default.nix | 38 +++++++++++++++++++-
 1 file changed, 37 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/isa-l/default.nix b/pkgs/development/libraries/isa-l/default.nix
index 8e7c04621917..6a53990b7823 100644
--- a/pkgs/development/libraries/isa-l/default.nix
+++ b/pkgs/development/libraries/isa-l/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, autoreconfHook, nasm }:
+{ lib, stdenv, fetchFromGitHub, runCommand, autoreconfHook, nix, nasm }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "isa-l";
@@ -17,6 +17,42 @@ stdenv.mkDerivation (finalAttrs: {
     export AS=nasm
   '';
 
+  passthru = {
+    tests = {
+      igzip = runCommand "test-isa-l-igzip" {
+        nativeBuildInputs = [
+          finalAttrs.finalPackage
+        ];
+        sample = runCommand "nixpkgs-lib.nar" {
+          nativeBuildInputs = [ nix ];
+        } ''
+          nix nar --extra-experimental-features nix-command pack ${../../../../lib} > "$out"
+        '';
+        meta = {
+          description = "Cross validation of igzip provided by isa-l with gzip";
+        };
+      } ''
+        HASH_ORIGINAL="$(cat "$sample" | sha256sum | cut -d" " -f1)"
+        HASH_COMPRESSION_TEST="$(igzip -c "$sample" | gzip -d -c | sha256sum | cut -d" " -f1)"
+        HASH_DECOMPRESSION_TEST="$(gzip -c "$sample" | igzip -d -c | sha256sum | cut -d" " -f1)"
+        if [[ "$HASH_COMPRESSION_TEST" != "$HASH_ORIGINAL" ]] || [[ "$HASH_DECOMPRESSION_TEST" != "$HASH_ORIGINAL" ]]; then
+          if [[ "HASH_COMPRESSION_TEST" != "$HASH_ORIGINAL" ]]; then
+            echo "The igzip-compressed file does not decompress to the original file." 1>&2
+          fi
+          if [[ "HASH_DECOMPRESSION_TEST" != "$HASH_ORIGINAL" ]]; then
+            echo "igzip does not decompress the gzip-compressed archive to the original file." 1>&2
+          fi
+          echo "SHA256 checksums:" 1>&2
+          printf '  original file:\t%s\n' "$HASH_ORIGINAL" 1>&2
+          printf '  compression test:\t%s\n' "$HASH_COMPRESSION_TEST" 1>&2
+          printf '  decompression test:\t%s\n' "$HASH_DECOMPRESSION_TEST" 1>&2
+          exit 1
+        fi
+        touch "$out"
+      '';
+    };
+  };
+
   meta = {
     description = "Collection of optimised low-level functions targeting storage applications";
     mainProgram = "igzip";
