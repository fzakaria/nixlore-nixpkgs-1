From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] samply: remove readme patch
Date: Wed, 12 Feb 2025 23:32:09 +0000
Message-ID: <381595.patch.d0af2e5fe402@nixpkgs.nixlore.dev>
In-Reply-To: <381595@nixpkgs.nixlore.dev>
References: <381595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381595/commits/d0af2e5fe402b1632899fe587cb9fa7aa4b655ba
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem has been fixed upstream in linux-perf-data 0.9.0 and
linux-perf-event-reader 0.10.0
---
 pkgs/by-name/sa/samply/package.nix | 25 -------------------------
 1 file changed, 25 deletions(-)

diff --git a/pkgs/by-name/sa/samply/package.nix b/pkgs/by-name/sa/samply/package.nix
index c8e4c86e66f8..0a85af8003b5 100644
--- a/pkgs/by-name/sa/samply/package.nix
+++ b/pkgs/by-name/sa/samply/package.nix
@@ -2,8 +2,6 @@
   lib,
   rustPlatform,
   fetchCrate,
-  jq,
-  moreutils,
   stdenv,
   darwin,
 }:
@@ -21,29 +19,6 @@ rustPlatform.buildRustPackage rec {
   # https://github.com/NixOS/nixpkgs/issues/377986
   cargoLock.lockFile = ./Cargo.lock;
 
-  # the dependencies linux-perf-data and linux-perf-event-reader contains both README.md and Readme.md,
-  # which causes a hash mismatch on systems with a case-insensitive filesystem
-  # this removes the readme files and updates cargo's checksum file accordingly
-  depsExtraArgs = {
-    nativeBuildInputs = [
-      jq
-      moreutils
-    ];
-
-    postBuild = ''
-      for crate in linux-perf-data linux-perf-event-reader; do
-        pushd $name/$crate
-
-        rm -f README.md Readme.md
-        jq 'del(.files."README.md") | del(.files."Readme.md")' \
-          .cargo-checksum.json -c \
-          | sponge .cargo-checksum.json
-
-        popd
-      done
-    '';
-  };
-
   buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
     darwin.apple_sdk.frameworks.CoreServices
   ];
