From: "phaer" <hello@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] age-plugin-se: build on linux as well
Date: Wed, 23 Apr 2025 23:44:00 +0000
Message-ID: <401265.patch.9cb693202e8d@nixpkgs.nixlore.dev>
In-Reply-To: <401265@nixpkgs.nixlore.dev>
References: <401265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401265/commits/9cb693202e8d03f823d5ce5aa5b6d8d1cf36e43c
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ag/age-plugin-se/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ag/age-plugin-se/package.nix b/pkgs/by-name/ag/age-plugin-se/package.nix
index 1be525dfd59d..49f485ee2b64 100644
--- a/pkgs/by-name/ag/age-plugin-se/package.nix
+++ b/pkgs/by-name/ag/age-plugin-se/package.nix
@@ -25,6 +25,9 @@ stdenv.mkDerivation (finalAttrs: {
     swiftpm
   ];
 
+  # Can't find libdispatch without this on NixOS. (swift 5.8)
+  LD_LIBRARY_PATH = lib.optionalString stdenv.isLinux "${swiftPackages.Dispatch}/lib";
+
   postPatch =
     let
       swift-crypto = fetchFromGitHub {
@@ -58,6 +61,6 @@ stdenv.mkDerivation (finalAttrs: {
       remko
     ];
     mainProgram = "age-plugin-se";
-    platforms = lib.platforms.darwin;
+    platforms = lib.platforms.unix;
   };
 })
