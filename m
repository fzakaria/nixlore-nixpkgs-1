From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/27] eludris: use new Darwin SDK pattern
Date: Mon, 11 Nov 2024 08:12:50 +0000
Message-ID: <355156.patch.7d98bd5b523e@nixpkgs.nixlore.dev>
In-Reply-To: <355156@nixpkgs.nixlore.dev>
References: <355156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355156/commits/7d98bd5b523e59bffc5029d6c1f6bbb7a9e612dc
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/eludris/default.nix | 4 +---
 pkgs/top-level/all-packages.nix     | 4 +---
 2 files changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/misc/eludris/default.nix b/pkgs/tools/misc/eludris/default.nix
index 756324c1a8b2..a2dfd52d18cf 100644
--- a/pkgs/tools/misc/eludris/default.nix
+++ b/pkgs/tools/misc/eludris/default.nix
@@ -3,8 +3,6 @@
 , rustPlatform
 , openssl
 , pkg-config
-, stdenv
-, Security
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -22,7 +20,7 @@ rustPlatform.buildRustPackage rec {
 
   cargoBuildFlags = [ "-p eludris" ];
   cargoTestFlags = [ "-p eludris" ];
-  buildInputs = [ openssl ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ Security ];
+  buildInputs = [ openssl ];
   nativeBuildInputs = [ pkg-config ];
 
   meta = with lib; {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a4c3c7db22a5..aa2cd1b06a55 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -339,9 +339,7 @@ with pkgs;
 
   edgedb = callPackage ../tools/networking/edgedb { };
 
-  eludris = callPackage ../tools/misc/eludris {
-    inherit (darwin.apple_sdk.frameworks) Security;
-  };
+  eludris = callPackage ../tools/misc/eludris { };
 
   enochecker-test = with python3Packages; callPackage ../development/tools/enochecker-test { };
 
