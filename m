From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] asciinema-agg: refactor
Date: Tue, 17 Sep 2024 00:47:25 +0000
Message-ID: <342425.patch.2ff58b336e70@nixpkgs.nixlore.dev>
In-Reply-To: <342425@nixpkgs.nixlore.dev>
References: <342425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342425/commits/2ff58b336e702f6536bc5c4bdfea04e016f242c7
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- strictDeps
- internalize Darwin deps
- get rid of nested with
---
 pkgs/tools/misc/asciinema-agg/default.nix | 17 +++++++++++------
 pkgs/top-level/all-packages.nix           |  4 +---
 2 files changed, 12 insertions(+), 9 deletions(-)

diff --git a/pkgs/tools/misc/asciinema-agg/default.nix b/pkgs/tools/misc/asciinema-agg/default.nix
index e7f7334de3e0..71a401e6758b 100644
--- a/pkgs/tools/misc/asciinema-agg/default.nix
+++ b/pkgs/tools/misc/asciinema-agg/default.nix
@@ -1,5 +1,8 @@
-{ lib, rustPlatform, fetchFromGitHub, stdenv, Security }:
+{ lib, rustPlatform, fetchFromGitHub, stdenv, darwin }:
 
+let
+  inherit (darwin.apple_sdk.frameworks) Security;
+in
 rustPlatform.buildRustPackage rec {
   pname = "agg";
   version = "1.4.3";
@@ -8,7 +11,7 @@ rustPlatform.buildRustPackage rec {
     owner = "asciinema";
     repo = "agg";
     rev = "v${version}";
-    sha256 = "sha256-WCUYnveTWWQOzhIViMkSnyQ6vgLs5HDLWa/xvfZMh3A=";
+    hash = "sha256-WCUYnveTWWQOzhIViMkSnyQ6vgLs5HDLWa/xvfZMh3A=";
   };
 
   cargoLock = {
@@ -22,12 +25,14 @@ rustPlatform.buildRustPackage rec {
     Security
   ];
 
-  meta = with lib; {
-    description = "Command-line tool for generating animated GIF files from asciicast v2 files produced by asciinema terminal recorder";
+  strictDeps = true;
+
+  meta = {
     homepage = "https://github.com/asciinema/agg";
+    description = "Command-line tool for generating animated GIF files from asciicast v2 files produced by asciinema terminal recorder";
     changelog = "https://github.com/asciinema/agg/releases/tag/${src.rev}";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ figsoda ];
+    license = lib.licenses.asl20;
     mainProgram = "agg";
+    maintainers = with lib.maintainers; [ figsoda ];
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0f13206e78cd..be08477f7869 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3082,9 +3082,7 @@ with pkgs;
 
   asciinema = callPackage ../tools/misc/asciinema { };
 
-  asciinema-agg = callPackage ../tools/misc/asciinema-agg {
-    inherit (darwin.apple_sdk.frameworks) Security;
-  };
+  asciinema-agg = callPackage ../tools/misc/asciinema-agg { };
 
   asciinema-scenario = callPackage ../tools/misc/asciinema-scenario { };
 
