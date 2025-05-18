From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] botan3: include static build in passthru.tests
Date: Sun, 18 May 2025 13:38:43 +0000
Message-ID: <408391.patch.788f8b1acabd@nixpkgs.nixlore.dev>
In-Reply-To: <408391@nixpkgs.nixlore.dev>
References: <408391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408391/commits/788f8b1acabd5e0a521d1c1d5cc201d862460bcb
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This way its automatically built by ofborg in a PR.
---
 pkgs/development/libraries/botan/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/libraries/botan/default.nix b/pkgs/development/libraries/botan/default.nix
index 3a380d01e3b1..43d5096558c6 100644
--- a/pkgs/development/libraries/botan/default.nix
+++ b/pkgs/development/libraries/botan/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  pkgsStatic,
   python3,
   docutils,
   bzip2,
@@ -133,6 +134,10 @@ let
 
       doCheck = true;
 
+      passthru.tests = lib.optionalAttrs (lib.versionAtLeast version "3") {
+        static = pkgsStatic.botan3;
+      };
+
       meta = with lib; {
         description = "Cryptographic algorithms library";
         homepage = "https://botan.randombit.net";
