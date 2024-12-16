From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] findup: 1.1.1 -> 1.1.2
Date: Mon, 16 Dec 2024 23:03:55 +0000
Message-ID: <365722.patch.4e107e804669@nixpkgs.nixlore.dev>
In-Reply-To: <365722@nixpkgs.nixlore.dev>
References: <365722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365722/commits/4e107e804669aec2ceba11ce96776cad97d4f161
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8726cf8a7811218c89fa1d9c1a5e43f285b63d0e)
---
 pkgs/by-name/fi/findup/package.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/fi/findup/package.nix b/pkgs/by-name/fi/findup/package.nix
index 77db64a887cd..645e7731b498 100644
--- a/pkgs/by-name/fi/findup/package.nix
+++ b/pkgs/by-name/fi/findup/package.nix
@@ -3,21 +3,26 @@
   stdenv,
   fetchFromGitHub,
   testers,
-  zig_0_10,
+  zig_0_11,
+  apple-sdk_11,
 }:
-
+let
+  zig = zig_0_11;
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "findup";
-  version = "1.1.1";
+  version = "1.1.2";
 
   src = fetchFromGitHub {
     owner = "booniepepper";
     repo = "findup";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-Tpyiy5oJQ04lqVEOFshFC0+90VoNILQ+N6Dd7lbuH/Q=";
+    hash = "sha256-EjfKNIYJBXjlKFNV4dJpOaXCfB5PUdeMjl4k1jFRfG0=";
   };
 
-  nativeBuildInputs = [ zig_0_10.hook ];
+  nativeBuildInputs = [ zig.hook ];
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ apple-sdk_11 ];
 
   passthru.tests.version = testers.testVersion { package = finalAttrs.finalPackage; };
 
