From: "Fiona Behrens" <me@kloenk.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-bazel: add libz as buildInput for darwin
Date: Thu, 22 May 2025 11:38:25 +0000
Message-ID: <409731.patch.5b841354b7ec@nixpkgs.nixlore.dev>
In-Reply-To: <409731@nixpkgs.nixlore.dev>
References: <409731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409731/commits/5b841354b7ecf93a4782d80fe561bd8eb711fba8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add libz as build input to allow building cargo-bazel on darwin.

(cherry picked from commit a952bd4a004fe1b7442d82e256f17f13806afc46)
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
 
