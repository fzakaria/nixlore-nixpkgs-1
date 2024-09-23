From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] libremidi: refactor
Date: Mon, 23 Sep 2024 13:43:00 +0000
Message-ID: <343963.patch.3d121486fc5f@nixpkgs.nixlore.dev>
In-Reply-To: <343963@nixpkgs.nixlore.dev>
References: <343963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343963/commits/3d121486fc5fbb5ce41161a1a4a7e57dfa4388d4
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- finalAttrs
- nixfmt-rfc-style
- adopted by AndersonTorres
---
 pkgs/by-name/li/libremidi/package.nix | 45 ++++++++++++++++-----------
 1 file changed, 26 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/li/libremidi/package.nix b/pkgs/by-name/li/libremidi/package.nix
index c47ddf4beb9b..560ebc00b029 100644
--- a/pkgs/by-name/li/libremidi/package.nix
+++ b/pkgs/by-name/li/libremidi/package.nix
@@ -1,9 +1,10 @@
-{ alsa-lib
-, cmake
-, darwin
-, fetchFromGitHub
-, lib
-, stdenv
+{
+  lib,
+  alsa-lib,
+  cmake,
+  darwin,
+  fetchFromGitHub,
+  stdenv,
 }:
 
 let
@@ -11,38 +12,44 @@ let
     CoreAudio
     CoreFoundation
     CoreMIDI
-    CoreServices;
+    CoreServices
+    ;
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "libremidi";
   version = "4.4.0";
 
   src = fetchFromGitHub {
     owner = "jcelerier";
     repo = "libremidi";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-raVBJ75/UmM3P69s8VNUXRE/2jV4WqPIfI4eXaf6UEg=";
   };
 
-  nativeBuildInputs = [ cmake ];
+  nativeBuildInputs = [
+    cmake
+  ];
 
-  buildInputs = lib.optional stdenv.hostPlatform.isLinux alsa-lib
+  buildInputs =
+    lib.optionals stdenv.hostPlatform.isLinux [
+      alsa-lib
+    ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    CoreAudio
-    CoreFoundation
-    CoreMIDI
-    CoreServices
-  ];
+      CoreAudio
+      CoreFoundation
+      CoreMIDI
+      CoreServices
+    ];
 
   postInstall = ''
     cp -r $src/include $out
   '';
 
   meta = {
-    description = "Modern C++ MIDI real-time & file I/O library";
     homepage = "https://github.com/jcelerier/libremidi";
-    maintainers = [ ];
+    description = "Modern C++ MIDI real-time & file I/O library";
     license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ AndersonTorres ];
     platforms = lib.platforms.all;
   };
-}
+})
