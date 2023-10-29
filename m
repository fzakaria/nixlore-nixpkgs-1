From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/18] nodejs_14: use Python 3.10 to build
Date: Sun, 29 Oct 2023 03:54:23 +0000
Message-ID: <264091.patch.c41ddc40d8ab@nixpkgs.nixlore.dev>
In-Reply-To: <264091@nixpkgs.nixlore.dev>
References: <264091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264091/commits/c41ddc40d8abf7ee24b4cfebfd9649a119dfbd60
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/nodejs/v14.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/web/nodejs/v14.nix b/pkgs/development/web/nodejs/v14.nix
index 9954661a934d..5a6d8bfb05b2 100644
--- a/pkgs/development/web/nodejs/v14.nix
+++ b/pkgs/development/web/nodejs/v14.nix
@@ -1,4 +1,4 @@
-{ callPackage, lib, overrideCC, pkgs, buildPackages, openssl, python3, enableNpm ? true }:
+{ callPackage, lib, overrideCC, pkgs, buildPackages, openssl, python310, enableNpm ? true }:
 
 let
   # Clang 16+ cannot build Node v14 due to -Wenum-constexpr-conversion errors.
@@ -12,7 +12,7 @@ let
     inherit openssl;
     stdenv = ensureCompatibleCC pkgs;
     buildPackages = buildPackages // { stdenv = ensureCompatibleCC buildPackages; };
-    python = python3;
+    python = python310;
   };
 in
   buildNodejs {
