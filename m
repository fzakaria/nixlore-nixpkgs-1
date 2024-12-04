From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] python312Packages.cryptg: use new darwin sdk pattern
Date: Wed, 04 Dec 2024 15:02:37 +0000
Message-ID: <361784.patch.6e4463e042cd@nixpkgs.nixlore.dev>
In-Reply-To: <361784@nixpkgs.nixlore.dev>
References: <361784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361784/commits/6e4463e042cde22cec5f6b1487b8fb8860c72fd2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit bbdbf9c935b4286fc6ce7a4a0fc534d0d043d168)
---
 pkgs/development/python-modules/cryptg/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/python-modules/cryptg/default.nix b/pkgs/development/python-modules/cryptg/default.nix
index 73d5258efbe3..517e66eb565d 100644
--- a/pkgs/development/python-modules/cryptg/default.nix
+++ b/pkgs/development/python-modules/cryptg/default.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
   pythonOlder,
@@ -9,7 +8,6 @@
   rustc,
   setuptools,
   setuptools-rust,
-  libiconv,
 }:
 
 buildPythonPackage rec {
@@ -42,8 +40,6 @@ buildPythonPackage rec {
     cargo
   ];
 
-  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ];
-
   # has no tests
   doCheck = false;
 
