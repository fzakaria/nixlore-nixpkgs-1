From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] influxdb2: 2.7.6 -> 2.7.12
Date: Sun, 25 May 2025 22:33:54 +0000
Message-ID: <410939.patch.c3b557c78a95@nixpkgs.nixlore.dev>
In-Reply-To: <410939@nixpkgs.nixlore.dev>
References: <410939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410939/commits/c3b557c78a95fbc6c96c30d7a33b70c83e249129
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nosql/influxdb2/default.nix      | 28 ++++++-------------
 .../nosql/influxdb2/rust_lifetime.patch       | 26 -----------------
 2 files changed, 9 insertions(+), 45 deletions(-)
 delete mode 100644 pkgs/servers/nosql/influxdb2/rust_lifetime.patch

diff --git a/pkgs/servers/nosql/influxdb2/default.nix b/pkgs/servers/nosql/influxdb2/default.nix
index c90a77f4af36..6cbb09ccdc2c 100644
--- a/pkgs/servers/nosql/influxdb2/default.nix
+++ b/pkgs/servers/nosql/influxdb2/default.nix
@@ -14,20 +14,20 @@
 }:
 
 let
-  version = "2.7.6";
-  ui_version = "OSS-v2.7.1";
-  libflux_version = "0.194.5";
+  version = "2.7.12";
+  ui_version = "OSS-v2.7.12";
+  libflux_version = "0.196.1";
 
   src = fetchFromGitHub {
     owner = "influxdata";
     repo = "influxdb";
     rev = "v${version}";
-    hash = "sha256-0gqFUIV0ETdVuVmC+SwoKsO6OkoT/s+qKO1f8fkaZj4=";
+    hash = "sha256-FwvcKxCozMqJulDDCFDgp7MYJwMq/9XZ6g2q2lIgFc0=";
   };
 
   ui = fetchurl {
     url = "https://github.com/influxdata/ui/releases/download/${ui_version}/build.tar.gz";
-    hash = "sha256-0k59SKvt9pFt3WSd5PRUThbfbctt2RYtaxaxoyLICm8=";
+    hash = "sha256-aC+GYMaxYKkY9GMaeRx22hQ3xi3kfWpaTLC9ajqOaAA=";
   };
 
   flux = rustPlatform.buildRustPackage {
@@ -37,21 +37,11 @@ let
       owner = "influxdata";
       repo = "flux";
       rev = "v${libflux_version}";
-      hash = "sha256-XHT/+JMu5q1cPjZT2x/OKEPgxFJcnjrQKqn8w9/Mb3s=";
+      hash = "sha256-935aN2SxfNZvpG90rXuqZ2OTpSGLgiBDbZsBoG0WUvU=";
     };
     patches = [
-      # Fix build on Rust 1.78 (included after v0.195.0)
-      (fetchpatch {
-        name = "fix-build-on-rust-1.78.patch";
-        url = "https://github.com/influxdata/flux/commit/68c831c40b396f0274f6a9f97d77707c39970b02.patch";
-        stripLen = 2;
-        extraPrefix = "";
-        excludes = [ ];
-        hash = "sha256-6LOTgbOCfETNTmshyXgtDZf9y4t/2iqRuVPkz9dYPHc=";
-      })
+      # https://github.com/influxdata/flux/pull/5542
       ./fix-unsigned-char.patch
-      # https://github.com/influxdata/flux/pull/5516
-      ./rust_lifetime.patch
     ];
     # Don't fail on missing code documentation
     postPatch = ''
@@ -60,7 +50,7 @@ let
     '';
     sourceRoot = "${src.name}/libflux";
     useFetchCargoVendor = true;
-    cargoHash = "sha256-wJVvpjaBUae3FK3lQaQov4t0UEsH86tB8B8bsSFGGBU=";
+    cargoHash = "sha256-A6j/lb47Ob+Po8r1yvqBXDVP0Hf7cNz8WFZqiVUJj+Y=";
     nativeBuildInputs = [ rustPlatform.bindgenHook ];
     buildInputs = lib.optional stdenv.hostPlatform.isDarwin libiconv;
     pkgcfg = ''
@@ -94,7 +84,7 @@ buildGoModule {
     perl
   ];
 
-  vendorHash = "sha256-3Vf8BCrOwliXrH+gmZ4RJ1YBEbqL0Szx2prW3ie9CNg=";
+  vendorHash = "sha256-B4w8+UaewujKVr98MFhRh2c6UMOdB+TE/mOT+cy2pHk=";
   subPackages = [
     "cmd/influxd"
     "cmd/telemetryd"
diff --git a/pkgs/servers/nosql/influxdb2/rust_lifetime.patch b/pkgs/servers/nosql/influxdb2/rust_lifetime.patch
deleted file mode 100644
index 7680f287e217..000000000000
--- a/pkgs/servers/nosql/influxdb2/rust_lifetime.patch
+++ /dev/null
@@ -1,26 +0,0 @@
-diff --git a/flux-core/src/ast/walk/mod.rs b/flux-core/src/ast/walk/mod.rs
-index 90f70ba6f7..a6966827e8 100644
---- a/flux-core/src/ast/walk/mod.rs
-+++ b/flux-core/src/ast/walk/mod.rs
-@@ -180,7 +180,7 @@ impl<'a> Node<'a> {
- 
- impl<'a> Node<'a> {
-     #[allow(missing_docs)]
--    pub fn from_expr(expr: &'a Expression) -> Node {
-+    pub fn from_expr(expr: &'a Expression) -> Node<'a> {
-         match expr {
-             Expression::Identifier(e) => Node::Identifier(e),
-             Expression::Array(e) => Node::ArrayExpr(e),
-diff --git a/flux-core/src/parser/mod.rs b/flux-core/src/parser/mod.rs
-index ac7d4b9a72..561c3a0ff6 100644
---- a/flux-core/src/parser/mod.rs
-+++ b/flux-core/src/parser/mod.rs
-@@ -41,7 +41,7 @@ pub struct Parser<'input> {
- 
- impl<'input> Parser<'input> {
-     /// Instantiates a new parser with the given string as input.
--    pub fn new(src: &'input str) -> Parser {
-+    pub fn new(src: &'input str) -> Parser<'input> {
-         let s = Scanner::new(src);
-         Parser {
-             s,
