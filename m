From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pianobar: 2022.04.01 -> 2022.04.01-unstable-2024-08-16
Date: Sun, 01 Sep 2024 00:56:54 +0000
Message-ID: <338702.patch.4bbb84280b5f@nixpkgs.nixlore.dev>
In-Reply-To: <338702@nixpkgs.nixlore.dev>
References: <338702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338702/commits/4bbb84280b5f69e2e364726cb741cdbe30ee153e
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Includes fixes for FFmpeg 7.
---
 pkgs/applications/audio/pianobar/default.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/audio/pianobar/default.nix b/pkgs/applications/audio/pianobar/default.nix
index 7854203d8939..11116c7ffa5f 100644
--- a/pkgs/applications/audio/pianobar/default.nix
+++ b/pkgs/applications/audio/pianobar/default.nix
@@ -1,17 +1,19 @@
-{ fetchurl, lib, stdenv, pkg-config, libao, json_c, libgcrypt, ffmpeg, curl }:
+{ fetchFromGitHub, lib, stdenv, pkg-config, libao, json_c, libgcrypt, ffmpeg_7, curl }:
 
 stdenv.mkDerivation rec {
   pname = "pianobar";
-  version = "2022.04.01";
+  version = "2022.04.01-unstable-2024-08-16";
 
-  src = fetchurl {
-    url = "https://6xq.net/projects/pianobar/${pname}-${version}.tar.bz2";
-    sha256 = "sha256-FnCyiGWouCpXu23+p/FuL6QUXS81SRC7FzgLMsm5R2M=";
+  src = fetchFromGitHub {
+    owner = "PromyLOPh";
+    repo = "pianobar";
+    rev = "41ac06c8585dc535c4b1737b4c2943bb3fe7beb0";
+    hash = "sha256-5LTZ6J9bvfsnpD/bGuojekutFVdH9feWLF+nLFvkeOA=";
   };
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
-    libao json_c libgcrypt ffmpeg curl
+    libao json_c libgcrypt ffmpeg_7 curl
   ];
 
   makeFlags = [ "PREFIX=$(out)" ];
