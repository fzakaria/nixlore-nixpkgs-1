From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 084/100] cctools: drop darwin.objc4 from build inputs
Date: Thu, 10 Oct 2024 22:38:34 +0000
Message-ID: <347814.patch.9d376e2c537e@nixpkgs.nixlore.dev>
In-Reply-To: <347814@nixpkgs.nixlore.dev>
References: <347814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347814/commits/9d376e2c537e30ddc40522e27bbbdd0300a73eb8
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It’s not necessary with the new SDK.
---
 pkgs/by-name/cc/cctools/package.nix | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/cc/cctools/package.nix b/pkgs/by-name/cc/cctools/package.nix
index c56f79b69e47..8ffc6fbd44d5 100644
--- a/pkgs/by-name/cc/cctools/package.nix
+++ b/pkgs/by-name/cc/cctools/package.nix
@@ -3,7 +3,6 @@
   stdenv,
   fetchFromGitHub,
   buildPackages,
-  darwin,
   ld64,
   llvm,
   memstreamHook,
@@ -127,13 +126,10 @@ stdenv.mkDerivation (finalAttrs: {
     openssl
   ];
 
-  buildInputs =
-    [
-      ld64
-      llvm
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [ darwin.objc4 ]
-    ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [ memstreamHook ];
+  buildInputs = [
+    ld64
+    llvm
+  ] ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [ memstreamHook ];
 
   mesonBuildType = "release";
 
