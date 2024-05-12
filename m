From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rcp: fix build on darwin
Date: Sun, 12 May 2024 19:11:40 +0000
Message-ID: <311143.patch.f7119c6727b3@nixpkgs.nixlore.dev>
In-Reply-To: <311143@nixpkgs.nixlore.dev>
References: <311143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311143/commits/f7119c6727b3830c1d4e54c8cc0ca2633921b46f
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rc/rcp/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/rc/rcp/package.nix b/pkgs/by-name/rc/rcp/package.nix
index b5b64741ac0a..4b377a159945 100644
--- a/pkgs/by-name/rc/rcp/package.nix
+++ b/pkgs/by-name/rc/rcp/package.nix
@@ -1,8 +1,13 @@
 { lib
+, stdenv
 , fetchFromGitHub
 , rustPlatform
+, darwin
 }:
 
+let
+  inherit (darwin.apple_sdk_11_0.frameworks) CoreFoundation IOKit;
+in
 rustPlatform.buildRustPackage rec {
   pname = "rcp";
   version = "0.7.0";
@@ -18,6 +23,11 @@ rustPlatform.buildRustPackage rec {
 
   RUSTFLAGS = "--cfg tokio_unstable";
 
+  buildInputs = lib.optionals stdenv.isDarwin [
+    CoreFoundation
+    IOKit
+  ];
+
   checkFlags = [
     # this test also sets setuid permissions on a test file (3oXXX) which doesn't work in a sandbox
     "--skip=copy::copy_tests::check_default_mode"
