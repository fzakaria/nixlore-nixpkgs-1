From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] fixup! use tarball
Date: Thu, 03 Jul 2025 15:38:25 +0000
Message-ID: <422127.patch.0617395d55d7@nixpkgs.nixlore.dev>
In-Reply-To: <422127@nixpkgs.nixlore.dev>
References: <422127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422127/commits/0617395d55d718ab738df0b20f6fc00954144c5a
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/copyparty/package.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/co/copyparty/package.nix b/pkgs/by-name/co/copyparty/package.nix
index b08c8f2c618b..c8ba8a73fb4b 100644
--- a/pkgs/by-name/co/copyparty/package.nix
+++ b/pkgs/by-name/co/copyparty/package.nix
@@ -2,7 +2,7 @@
   lib,
   python3Packages,
   edition ? "ac",
-  fetchFromGitHub,
+  fetchurl,
 }:
 
 let
@@ -42,11 +42,9 @@ python3Packages.buildPythonApplication rec {
   version = "1.18.0";
   pyproject = true;
 
-  src = fetchFromGitHub {
-    owner = "9001";
-    repo = "copyparty";
-    rev = "v1.18.0";
-    hash = "sha256-uxhSQR+QjzmtagWLTeVcGgv2l1R5/y3juUr1aftHwL8=";
+  src = fetchurl {
+    url = "https://github.com/9001/copyparty/releases/download/v${version}/copyparty-${version}.tar.gz";
+    hash = "sha256-accMlrmsSgnEfMxR95MKboL1LtcnAwN0hCaBUzr8Eow=";    
   };
 
   build-system = with python3Packages; [
