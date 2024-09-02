From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cairo-lang: use nixpkgs openssl
Date: Mon, 02 Sep 2024 15:23:24 +0000
Message-ID: <339032.patch.477e45e5e782@nixpkgs.nixlore.dev>
In-Reply-To: <339032@nixpkgs.nixlore.dev>
References: <339032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339032/commits/477e45e5e7826b6c5a054496beacf24f3a77370b
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

During the previous bump, OP switched to a vendored OpenSSL.
We fix by re-introducing the non-vendored version of OpenSSL as we do in
other parts of nixpkgs.

Change-Id: Ib7da71ed358c6c53fea143a0bf516571d4dc1970
Signed-off-by: Raito Bezarius <masterancpp@gmail.com>
---
 pkgs/development/compilers/cairo/default.nix | 16 +++++++++++++---
 pkgs/top-level/all-packages.nix              |  4 +++-
 2 files changed, 16 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/cairo/default.nix b/pkgs/development/compilers/cairo/default.nix
index 10dc215065ab..01a338ba7263 100644
--- a/pkgs/development/compilers/cairo/default.nix
+++ b/pkgs/development/compilers/cairo/default.nix
@@ -2,7 +2,10 @@
 , rustPlatform
 , fetchFromGitHub
 , rustfmt
-, perl
+, stdenv
+, pkg-config
+, openssl
+, Security
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -18,9 +21,16 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-3ah6cHyCppkLJ2e73aGhVemyMRBl9R5a6ufWHmrJHSk=";
 
-  # openssl crate requires perl during build process
+  env.OPENSSL_NO_VENDOR = 1;
+
   nativeBuildInputs = [
-    perl
+    pkg-config
+  ];
+
+  buildInputs = [
+    openssl
+  ] ++ lib.optionals stdenv.isDarwin [
+    Security
   ];
 
   nativeCheckInputs = [
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a48f25fe9072..704bbf7fd701 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20530,7 +20530,9 @@ with pkgs;
 
   cairo = callPackage ../development/libraries/cairo { };
 
-  cairo-lang = callPackage ../development/compilers/cairo { };
+  cairo-lang = callPackage ../development/compilers/cairo {
+    inherit (darwin.apple_sdk.frameworks) Security;
+  };
 
   cairomm = callPackage ../development/libraries/cairomm { };
 
