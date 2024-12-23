From: "jiriks74" <jiri@stefka.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 004/100] asciinema-agg: refactor Original commit: 2ff58b3
Date: Mon, 23 Dec 2024 22:52:41 +0000
Message-ID: <367765.patch.b51e089db6b2@nixpkgs.nixlore.dev>
In-Reply-To: <367765@nixpkgs.nixlore.dev>
References: <367765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367765/commits/b51e089db6b27e8b23c4bd32122e8d75f0dd7ded
X-GitHub-Login: Bakan0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: AndersonTorres <torres.anderson.85@protonmail.com>
(cherry picked from commit 4722e2b5e9c2469bdf490e94cc8443f0d9353485)
---
 pkgs/by-name/as/asciinema-agg/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/as/asciinema-agg/package.nix b/pkgs/by-name/as/asciinema-agg/package.nix
index a053b7c191ed..e5290b3f0592 100644
--- a/pkgs/by-name/as/asciinema-agg/package.nix
+++ b/pkgs/by-name/as/asciinema-agg/package.nix
@@ -3,9 +3,12 @@
   rustPlatform,
   fetchFromGitHub,
   stdenv,
-  Security,
+  darwin,
 }:
 
+let
+  inherit (darwin.apple_sdk.frameworks) Security;
+in
 rustPlatform.buildRustPackage rec {
   pname = "agg";
   version = "1.4.3";
@@ -14,9 +17,11 @@ rustPlatform.buildRustPackage rec {
     owner = "asciinema";
     repo = "agg";
     rev = "v${version}";
-    sha256 = "sha256-WCUYnveTWWQOzhIViMkSnyQ6vgLs5HDLWa/xvfZMh3A=";
+    hash = "sha256-WCUYnveTWWQOzhIViMkSnyQ6vgLs5HDLWa/xvfZMh3A=";
   };
 
+  strictDeps = true;
+
   cargoLock = {
     lockFile = ./Cargo.lock;
     outputHashes = {
