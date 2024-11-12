From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] taterclient-ddnet: fix x86 darwin
Date: Tue, 12 Nov 2024 23:35:19 +0000
Message-ID: <355552.patch.442f066a3f4e@nixpkgs.nixlore.dev>
In-Reply-To: <355552@nixpkgs.nixlore.dev>
References: <355552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355552/commits/442f066a3f4e01dee04cb585f82e2ad262c68b25
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/taterclient-ddnet/package.nix | 14 ++++----------
 1 file changed, 4 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ta/taterclient-ddnet/package.nix b/pkgs/by-name/ta/taterclient-ddnet/package.nix
index 9c912e0799e1..0b46b3614771 100644
--- a/pkgs/by-name/ta/taterclient-ddnet/package.nix
+++ b/pkgs/by-name/ta/taterclient-ddnet/package.nix
@@ -27,7 +27,7 @@
   glslang,
   spirv-tools,
   gtest,
-  darwin,
+  apple-sdk_11,
 }:
 let
   clientExecutable = "TaterClient-DDNet";
@@ -80,15 +80,9 @@ stdenv.mkDerivation (finalAttrs: {
       spirv-tools
     ]
     ++ lib.optionals stdenv.hostPlatform.isLinux [ libX11 ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin (
-      with darwin.apple_sdk.frameworks;
-      [
-        Carbon
-        Cocoa
-        OpenGL
-        Security
-      ]
-    );
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      apple-sdk_11
+    ];
 
   postPatch = ''
     substituteInPlace src/engine/shared/storage.cpp \
