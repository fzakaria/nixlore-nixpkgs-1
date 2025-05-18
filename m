From: "Fiona Behrens" <me@kloenk.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-bazel: add libz as buildInput for darwin
Date: Sun, 18 May 2025 13:54:55 +0000
Message-ID: <408397.patch.a952bd4a004f@nixpkgs.nixlore.dev>
In-Reply-To: <408397@nixpkgs.nixlore.dev>
References: <408397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408397/commits/a952bd4a004fe1b7442d82e256f17f13806afc46
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add libz as build input to allow building cargo-bazel on darwin.
---
 pkgs/by-name/ca/cargo-bazel/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ca/cargo-bazel/package.nix b/pkgs/by-name/ca/cargo-bazel/package.nix
index a92331c607d5..9816cd19f6fc 100644
--- a/pkgs/by-name/ca/cargo-bazel/package.nix
+++ b/pkgs/by-name/ca/cargo-bazel/package.nix
@@ -1,7 +1,9 @@
 {
   lib,
+  stdenv,
   fetchCrate,
   rustPlatform,
+  libz,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -13,6 +15,8 @@ rustPlatform.buildRustPackage rec {
     hash = "sha256-FS1WFlK0YNq1QCi3S3f5tMN+Bdcfx2dxhDKRLXLcios=";
   };
 
+  buildInputs = lib.optional stdenv.isDarwin libz;
+
   useFetchCargoVendor = true;
   cargoHash = "sha256-E/yF42Vx9tv8Ik1j23El3+fI19ZGzq6nikVMATY7m3E=";
 
