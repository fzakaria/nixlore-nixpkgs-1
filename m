From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] typst: 0.12.0 -> 0.13.0
Date: Wed, 19 Feb 2025 17:17:20 +0000
Message-ID: <383433.patch.ad53fe242b30@nixpkgs.nixlore.dev>
In-Reply-To: <383433@nixpkgs.nixlore.dev>
References: <383433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383433/commits/ad53fe242b304b70f85ec168b62efde507755537
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/typst/typst/compare/refs/tags/v0.12.0...v0.13.0

Changelog: https://github.com/typst/typst/releases/tag/v0.13.0
---
 pkgs/by-name/ty/typst/package.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ty/typst/package.nix b/pkgs/by-name/ty/typst/package.nix
index 37abf902a5b6..854d4edf7e4b 100644
--- a/pkgs/by-name/ty/typst/package.nix
+++ b/pkgs/by-name/ty/typst/package.nix
@@ -12,19 +12,17 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "typst";
-  version = "0.12.0";
+  version = "0.13.0";
 
   src = fetchFromGitHub {
     owner = "typst";
     repo = "typst";
     tag = "v${version}";
-    hash = "sha256-OfTMJ7ylVOJjL295W3Flj2upTiUQXmfkyDFSE1v8+a4=";
+    hash = "sha256-3YLdHwDgQDQyW4R3BpZAEL49BBpgigev/5lbnhDIFgI=";
   };
 
-  cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit pname version src;
-    hash = "sha256-dphMJ1KkZARSntvyEayAtlYw8lL39K7Iw0X4n8nz3z8=";
-  };
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-ey5pFGLgj17+RZGjpLOeN7Weh29jJyvuRrJ8wsIlC58=";
 
   nativeBuildInputs = [
     installShellFiles
