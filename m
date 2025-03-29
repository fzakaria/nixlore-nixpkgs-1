From: "Peter Retzlaff" <pe.retzlaff@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] parallel-disk-usage: 0.10.0 -> 0.11.0
Date: Sat, 29 Mar 2025 14:17:02 +0000
Message-ID: <394333.patch.ecfd27e15582@nixpkgs.nixlore.dev>
In-Reply-To: <394333@nixpkgs.nixlore.dev>
References: <394333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394333/commits/ecfd27e15582d03d3c5c8b12612a528a014cb7b0
X-GitHub-Login: peret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new version depends on the sysinfo crate, which requires Apple SDK 11
---
 pkgs/by-name/pa/parallel-disk-usage/package.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pa/parallel-disk-usage/package.nix b/pkgs/by-name/pa/parallel-disk-usage/package.nix
index 7f25a417866c..3b7b6f65dba2 100644
--- a/pkgs/by-name/pa/parallel-disk-usage/package.nix
+++ b/pkgs/by-name/pa/parallel-disk-usage/package.nix
@@ -1,20 +1,27 @@
 {
   lib,
+  stdenv,
+  darwin,
   fetchFromGitHub,
   rustPlatform,
 }:
 rustPlatform.buildRustPackage rec {
   pname = "parallel-disk-usage";
-  version = "0.10.0";
+  version = "0.11.0";
 
   src = fetchFromGitHub {
     owner = "KSXGitHub";
     repo = pname;
     rev = version;
-    hash = "sha256-BeTidzXcCSe2IEXHAPpG9ZZJV/l/g09gtlZ9JNOuvsw=";
+    hash = "sha256-0SK7v5xKMPuukyYKaGk13PE3WygHginjnyoatkA5xFQ=";
   };
 
-  cargoHash = "sha256-rATv8Bg9g2vVyTWCjGPaBtvVgtqQCSs/RurvKmafG/8=";
+  cargoHash = "sha256-T/TjiqBZJINgiuTLWD+JBCUDEQBs2b/hvZn9E2uxkYc=";
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
+    darwin.apple_sdk_11_0.frameworks.IOKit
+    darwin.apple_sdk_11_0.frameworks.CoreFoundation
+  ];
 
   meta = with lib; {
     description = "Highly parallelized, blazing fast directory tree analyzer";
