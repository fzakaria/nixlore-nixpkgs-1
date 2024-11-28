From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] cargo-clone: migrate to new apple-sdk pattern
Date: Thu, 28 Nov 2024 06:01:43 +0000
Message-ID: <359737.patch.7011e8b19550@nixpkgs.nixlore.dev>
In-Reply-To: <359737@nixpkgs.nixlore.dev>
References: <359737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359737/commits/7011e8b19550bcad1a94dc8274bdc402a0bbf453
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rust/cargo-clone/default.nix | 6 ------
 pkgs/top-level/all-packages.nix                     | 4 +---
 2 files changed, 1 insertion(+), 9 deletions(-)

diff --git a/pkgs/development/tools/rust/cargo-clone/default.nix b/pkgs/development/tools/rust/cargo-clone/default.nix
index f1d0819e5ac8..942d550fb912 100644
--- a/pkgs/development/tools/rust/cargo-clone/default.nix
+++ b/pkgs/development/tools/rust/cargo-clone/default.nix
@@ -5,9 +5,6 @@
   pkg-config,
   openssl,
   stdenv,
-  CoreServices,
-  Security,
-  SystemConfiguration,
   zlib,
 }:
 
@@ -30,9 +27,6 @@ rustPlatform.buildRustPackage rec {
   buildInputs =
     [ openssl ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      CoreServices
-      Security
-      SystemConfiguration
       zlib
     ];
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bc9810833ab2..6459798b629d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6562,9 +6562,7 @@ with pkgs;
 
   defaultCrateOverrides = callPackage ../build-support/rust/default-crate-overrides.nix { };
 
-  cargo-clone = callPackage ../development/tools/rust/cargo-clone {
-    inherit (darwin.apple_sdk.frameworks) CoreServices Security SystemConfiguration;
-  };
+  cargo-clone = callPackage ../development/tools/rust/cargo-clone { };
   cargo-codspeed = callPackage ../development/tools/rust/cargo-codspeed {
     rustPlatform = makeRustPlatform {
       stdenv = if stdenv.hostPlatform.isDarwin then overrideSDK stdenv "11.0" else stdenv;
