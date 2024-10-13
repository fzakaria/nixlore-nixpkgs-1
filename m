From: =?utf-8?q?David_S=C3=A1nchez?= <davidslt+git@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] binsider: 0.1.0 -> 0.2.0
Date: Sun, 13 Oct 2024 06:05:44 +0000
Message-ID: <348196.patch.f72464305ffd@nixpkgs.nixlore.dev>
In-Reply-To: <348196@nixpkgs.nixlore.dev>
References: <348196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348196/commits/f72464305ffd9a5cf7f7502a53bf7b79e984923e
X-GitHub-Login: DavSanchez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This disables `binsider`'s default features when building for macOS, granting support for that platform. I have tested it builds and runs for `x86_64-linux`, `aarch64-linux` and `aarch64-darwin`.

It also generally disables a pair of tests that fail on these platforms, the same approach followed by `binsider` itself on its own flake (before it moved to `naersk`. See: https://github.com/orhun/binsider/commit/ffb35ea96683e0f324eeb25906d086e709cf1768) instead of just running a `cargo build` for the `preCheck`.
---
 pkgs/by-name/bi/binsider/package.nix | 27 +++++++++++++++++++--------
 1 file changed, 19 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/bi/binsider/package.nix b/pkgs/by-name/bi/binsider/package.nix
index b5a1b5503666..b4cf8848b3f7 100644
--- a/pkgs/by-name/bi/binsider/package.nix
+++ b/pkgs/by-name/bi/binsider/package.nix
@@ -1,26 +1,38 @@
 {
   lib,
+  darwin,
   rustPlatform,
   fetchFromGitHub,
   stdenv,
 }:
 rustPlatform.buildRustPackage rec {
   pname = "binsider";
-  version = "0.1.0";
+  version = "0.2.0";
 
   src = fetchFromGitHub {
     owner = "orhun";
     repo = "binsider";
     rev = "v${version}";
-    hash = "sha256-+QgbSpiDKPTVdSm0teEab1O6OJZKEDpC2ZIZ728e69Y=";
+    hash = "sha256-VnWLslelEAXuSy7XnxrdgSkXqTrd+Ni7lQFsB2P+ILs=";
   };
 
-  cargoHash = "sha256-lXYTZ3nvLrfEgo7AY/qSQYpXsyrdJuQQw43xREezNn0=";
+  cargoHash = "sha256-eBZ7zUOucarzdxTjHecUxGqUsKTQPaaotOfs/v0MxHk=";
 
-  # Tests need the executable in target/debug/
-  preCheck = ''
-    cargo build
-  '';
+  buildNoDefaultFeatures = stdenv.isDarwin;
+
+  buildInputs = lib.optionals stdenv.isDarwin (
+    with darwin.apple_sdk.frameworks;
+    [
+      AppKit
+      CoreServices
+    ]
+  );
+
+  checkType = "debug";
+  checkFlags = [
+    "--skip=test_extract_strings"
+    "--skip=test_init"
+  ];
 
   meta = with lib; {
     description = "Analyzer of executables using a terminal user interface";
@@ -31,6 +43,5 @@ rustPlatform.buildRustPackage rec {
     ];
     maintainers = with maintainers; [ samueltardieu ];
     mainProgram = "binsider";
-    broken = stdenv.hostPlatform.isDarwin || stdenv.hostPlatform.isAarch64;
   };
 }
