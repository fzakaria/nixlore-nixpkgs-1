From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] keyscope: 1.3.0 -> 1.4.0
Date: Sun, 05 Jan 2025 21:24:41 +0000
Message-ID: <371261.patch.85c6ec2fe316@nixpkgs.nixlore.dev>
In-Reply-To: <371261@nixpkgs.nixlore.dev>
References: <371261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371261/commits/85c6ec2fe3163678134d22c8d77dacd9e7608782
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/spectralops/keyscope/compare/refs/tags/v1.3.0...v1.4.0

Changelog: https://github.com/spectralops/keyscope/blob/v1.4.0/CHANGELOG.md
---
 pkgs/tools/security/keyscope/default.nix | 25 +++++++++++++-----------
 1 file changed, 14 insertions(+), 11 deletions(-)

diff --git a/pkgs/tools/security/keyscope/default.nix b/pkgs/tools/security/keyscope/default.nix
index 06b343a5064e..c1f037199e5b 100644
--- a/pkgs/tools/security/keyscope/default.nix
+++ b/pkgs/tools/security/keyscope/default.nix
@@ -1,28 +1,28 @@
 {
   lib,
-  rustPlatform,
-  fetchFromGitHub,
-  pkg-config,
-  openssl,
-  stdenv,
   DiskArbitration,
+  fetchFromGitHub,
   Foundation,
   IOKit,
+  openssl,
+  pkg-config,
+  rustPlatform,
   Security,
+  stdenv,
 }:
 
 rustPlatform.buildRustPackage rec {
   pname = "keyscope";
-  version = "1.3.0";
+  version = "1.4.0";
 
   src = fetchFromGitHub {
     owner = "spectralops";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-SrBtgirg52q7gM3GZsJsV8ASACvb4sYv5HDbyItpjbk=";
+    repo = "keyscope";
+    tag = "v${version}";
+    hash = "sha256-2DhKiQixhTCQD/SYIQa+o1kzEsslu6wAReuWr0rTrH8=";
   };
 
-  cargoHash = "sha256-MFP3AqlfaclmZxRwaWFw6hsZwCQMRKJEyFEyUN+QLqo=";
+  cargoHash = "sha256-01Q5qCH0VIdO9dpcZxp8wbSjeON9N2C+0qa/2CvMHrc=";
 
   nativeBuildInputs = [ pkg-config ];
 
@@ -42,12 +42,15 @@ rustPlatform.buildRustPackage rec {
 
   VERGEN_GIT_SEMVER = "v${version}";
 
+  # Test require network access
+  doCheck = false;
+
   meta = with lib; {
     description = "Key and secret workflow (validation, invalidation, etc.) tool";
-    mainProgram = "keyscope";
     homepage = "https://github.com/spectralops/keyscope";
     changelog = "https://github.com/spectralops/keyscope/blob/v${version}/CHANGELOG.md";
     license = licenses.asl20;
     maintainers = with maintainers; [ figsoda ];
+    mainProgram = "keyscope";
   };
 }
