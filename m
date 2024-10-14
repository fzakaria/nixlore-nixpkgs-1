From: =?utf-8?q?David_S=C3=A1nchez?= <davidslt+git@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] kontroll: 1.0.1 -> 1.0.3
Date: Mon, 14 Oct 2024 11:48:26 +0000
Message-ID: <348518.patch.a4ec74ec41ab@nixpkgs.nixlore.dev>
In-Reply-To: <348518@nixpkgs.nixlore.dev>
References: <348518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348518/commits/a4ec74ec41ab00c334271c9ffa760e6f3f223bfb
X-GitHub-Login: DavSanchez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/kontroll/package.nix | 28 +++++++++++++++++++++++++---
 1 file changed, 25 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ko/kontroll/package.nix b/pkgs/by-name/ko/kontroll/package.nix
index ff169a1c86a0..b6abf744ae18 100644
--- a/pkgs/by-name/ko/kontroll/package.nix
+++ b/pkgs/by-name/ko/kontroll/package.nix
@@ -1,25 +1,47 @@
 {
   lib,
+  stdenv,
   rustPlatform,
   fetchFromGitHub,
   protobuf,
+  darwin
 }:
 
 rustPlatform.buildRustPackage rec {
   pname = "kontroll";
-  version = "1.0.1";
+  version = "1.0.3";
 
   src = fetchFromGitHub {
     owner = "zsa";
     repo = "kontroll";
     rev = version;
-    hash = "sha256-k7Twbjl8umk3PeIv3ivCLdhZFgTTV8WdfIAoGAD/pEk=";
+    hash = "sha256-SSKAueJbDhziEwM6VcMKgvgdNdZWCXVJUj0P4EQtiKs=";
   };
 
-  cargoHash = "sha256-931PmSvcXTjxdIQUCSxLwFnaHgRrFzA/v6yYTvkjNoQ=";
+  cargoHash = "sha256-D0lpbJdA8IcDebU7KWG/Kw/rjuJZ6ZVxxhlDHVS1Hfg=";
 
   nativeBuildInputs = [ protobuf ];
 
+  # Integration tests ($src/tests) are not complete (trait impls are `todo!()`)
+  # so we just run the rest
+  cargoTestFlags = [
+    "--lib"
+    "--bins"
+    "--examples"
+  ];
+
+  # Needed for compiling the examples
+  checkInputs = lib.optionals stdenv.isDarwin (
+    with darwin.apple_sdk.frameworks;
+    [
+      Foundation
+      AppKit
+      Vision
+      AVFoundation
+      MetalKit
+    ]
+  );
+
   meta = {
     description = "Kontroll demonstates how to control the Keymapp API, making it easy to control your ZSA keyboard from the command line and scripts";
     homepage = "https://github.com/zsa/kontroll";
