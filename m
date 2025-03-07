From: "Jost Alemann" <jost_alemann@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] typst: 0.13.0 -> 0.13.1
Date: Fri, 07 Mar 2025 11:18:23 +0000
Message-ID: <387877.patch.f72cd87737b9@nixpkgs.nixlore.dev>
In-Reply-To: <387877@nixpkgs.nixlore.dev>
References: <387877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387877/commits/f72cd87737b9c467344d551b1e6506206fd153d2
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/typst/typst/compare/v0.13.0...v0.13.1
Changelog:
https://github.com/typst/typst/blob/main/docs/changelog/0.13.1.md
---
 pkgs/by-name/ty/typst/package.nix | 17 +++--------------
 1 file changed, 3 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/ty/typst/package.nix b/pkgs/by-name/ty/typst/package.nix
index f124c0e4c86c..6bfc6f431c9d 100644
--- a/pkgs/by-name/ty/typst/package.nix
+++ b/pkgs/by-name/ty/typst/package.nix
@@ -2,7 +2,6 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
-  fetchpatch,
   installShellFiles,
   pkg-config,
   openssl,
@@ -13,27 +12,17 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "typst";
-  version = "0.13.0";
+  version = "0.13.1";
 
   src = fetchFromGitHub {
     owner = "typst";
     repo = "typst";
     tag = "v${version}";
-    hash = "sha256-3YLdHwDgQDQyW4R3BpZAEL49BBpgigev/5lbnhDIFgI=";
+    hash = "sha256-vbBwIQt4xWZaKpXgFwDsRQIQ0mmsQPRR39m8iZnnuj0=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-ey5pFGLgj17+RZGjpLOeN7Weh29jJyvuRrJ8wsIlC58=";
-
-  patches = [
-    (fetchpatch {
-      # typst 0.13.0 has a regression regarding usage of inotify when running `typst watch`
-      # also affects NixOS: https://github.com/typst/typst/issues/5903#issuecomment-2680985045
-      name = "fix-high-cpu-in-watch-mode.patch";
-      url = "https://patch-diff.githubusercontent.com/raw/typst/typst/pull/5905.patch";
-      hash = "sha256-qq5Dj5kKSjdlHp8FOH+gQtzZGqzBscvG8ufSrL94tsY=";
-    })
-  ];
+  cargoHash = "sha256-4kVj2BODEFjLcrh5sxfcgsdLF2Zd3K1GnhA4DEz1Nl4=";
 
   nativeBuildInputs = [
     installShellFiles
