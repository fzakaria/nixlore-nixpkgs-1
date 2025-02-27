From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] chromaprint: use ffmpeg-headless
Date: Thu, 27 Feb 2025 22:05:12 +0000
Message-ID: <385652.patch.135b8b44104d@nixpkgs.nixlore.dev>
In-Reply-To: <385652@nixpkgs.nixlore.dev>
References: <385652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385652/commits/135b8b44104d83d8fefdec2bc9e68d5647fca78c
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chromaprint/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ch/chromaprint/package.nix b/pkgs/by-name/ch/chromaprint/package.nix
index cb06f24c4dbe..136da146b03f 100644
--- a/pkgs/by-name/ch/chromaprint/package.nix
+++ b/pkgs/by-name/ch/chromaprint/package.nix
@@ -6,7 +6,7 @@
   fetchpatch2,
   cmake,
   ninja,
-  ffmpeg,
+  ffmpeg-headless,
   darwin,
   zlib,
 }:
@@ -47,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs =
-    [ ffmpeg ]
+    [ ffmpeg-headless ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin (
       with darwin.apple_sdk.frameworks;
       [
