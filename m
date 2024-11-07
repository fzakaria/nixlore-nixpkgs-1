From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ox: add passthru.tests.version
Date: Thu, 07 Nov 2024 18:01:26 +0000
Message-ID: <354285.patch.79757ed4fce0@nixpkgs.nixlore.dev>
In-Reply-To: <354285@nixpkgs.nixlore.dev>
References: <354285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354285/commits/79757ed4fce034453324a54d197c94e173b6c3b6
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ox/ox/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ox/ox/package.nix b/pkgs/by-name/ox/ox/package.nix
index a9b15a7380e5..5890b1af9cd4 100644
--- a/pkgs/by-name/ox/ox/package.nix
+++ b/pkgs/by-name/ox/ox/package.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, rustPlatform }:
+{ lib, stdenv, fetchFromGitHub, rustPlatform, testers, ox }:
 
 rustPlatform.buildRustPackage rec {
   pname = "ox";
@@ -13,6 +13,12 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-2Jk8uDiTGUQqLOOQVlYm5R7qQXIqP0PkFvv5E5qTzT0=";
 
+  passthru = {
+    tests.version = testers.testVersion {
+      package = ox;
+    };
+  };
+
   meta = with lib; {
     description = "Independent Rust text editor that runs in your terminal";
     homepage = "https://github.com/curlpipe/ox";
