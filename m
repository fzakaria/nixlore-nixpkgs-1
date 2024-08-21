From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/17] untrunc-anthowlock: 0-unstable-2021-11-21 -> 0-unstable-2024-08-14
Date: Wed, 21 Aug 2024 20:48:56 +0000
Message-ID: <336401.patch.f7d69fbac6e2@nixpkgs.nixlore.dev>
In-Reply-To: <336401@nixpkgs.nixlore.dev>
References: <336401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336401/commits/f7d69fbac6e23a46a0799285b7fcad87007706be
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Includes fixes for FFmpeg 7.
---
 pkgs/tools/video/untrunc-anthwlock/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/video/untrunc-anthwlock/default.nix b/pkgs/tools/video/untrunc-anthwlock/default.nix
index db98232c01bc..0bdbe29d3ee9 100644
--- a/pkgs/tools/video/untrunc-anthwlock/default.nix
+++ b/pkgs/tools/video/untrunc-anthwlock/default.nix
@@ -1,19 +1,19 @@
-{ lib, stdenv, fetchFromGitHub, ffmpeg_4, libui, unstableGitUpdater, wrapGAppsHook3 }:
+{ lib, stdenv, fetchFromGitHub, ffmpeg_7, libui, unstableGitUpdater, wrapGAppsHook3 }:
 
 stdenv.mkDerivation {
   pname = "untrunc-anthwlock";
-  version = "0-unstable-2021-11-21";
+  version = "0-unstable-2024-08-14";
 
   src = fetchFromGitHub {
     owner = "anthwlock";
     repo = "untrunc";
-    rev = "d72ec324fbc29eb00b53c7dafeef09f92308962b";
-    hash = "sha256-h+aFPhlbEM6EfCKbsJPelBY5ys7kv5K4rbK/HTHeEcw=";
+    rev = "13cafedf59369db478af537fb909f0d7fd0eb85f";
+    hash = "sha256-4GIPj8so7POEwxKZzFBoJTu76XKbGHYmXC/ILeo0dVE=";
   };
 
   nativeBuildInputs = [ wrapGAppsHook3 ];
 
-  buildInputs = [ ffmpeg_4 libui ];
+  buildInputs = [ ffmpeg_7 libui ];
 
   buildPhase = ''
     runHook preBuild
