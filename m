From: "7c6f434c" <7c6f434c@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] botan3: fix Darwin build by passing Libsystem
Date: Thu, 08 Aug 2024 20:24:14 +0000
Message-ID: <333292.patch.1c4700b47193@nixpkgs.nixlore.dev>
In-Reply-To: <333292@nixpkgs.nixlore.dev>
References: <333292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333292/commits/1c4700b4719339225f182b8794bdd3e43d06b159
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also try to make sure libcxx still gets priority for stdint.h etc.
---
 pkgs/development/libraries/botan/generic.nix | 10 ++++++++--
 pkgs/top-level/all-packages.nix              |  1 +
 2 files changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/botan/generic.nix b/pkgs/development/libraries/botan/generic.nix
index a2acb8183283..163a2ef84fff 100644
--- a/pkgs/development/libraries/botan/generic.nix
+++ b/pkgs/development/libraries/botan/generic.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, python3, bzip2, zlib, gmp, boost
+{ lib, stdenv, fetchurl, python3, bzip2, zlib, gmp, boost, libcxx
 # Passed by version specific builders
 , baseVersion, revision, hash
 , sourceExtension ? "tar.xz"
@@ -9,6 +9,7 @@
 , knownVulnerabilities ? [ ]
 , CoreServices ? null
 , Security ? null
+, Libsystem ? null
 , ...
 }:
 
@@ -31,7 +32,12 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ python3 ];
   buildInputs = [ bzip2 zlib gmp boost ]
-    ++ lib.optionals stdenv.isDarwin [ CoreServices Security ];
+  ++ lib.optionals stdenv.isDarwin [
+    # Trying to do something about libcxx losing priority for stdint.h
+    libcxx
+    CoreServices Security Libsystem
+    libcxx
+  ];
 
   configurePhase = ''
     runHook preConfigure
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 905378f73d23..b7dd3078abef 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19642,6 +19642,7 @@ with pkgs;
 
   botan3 = callPackage ../development/libraries/botan/3.0.nix {
     inherit (darwin.apple_sdk.frameworks) CoreServices Security;
+    inherit (darwin.apple_sdk) Libsystem;
   };
 
   box2d = callPackage ../development/libraries/box2d {
