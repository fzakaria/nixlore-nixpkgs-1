From: "Anthony Carrico" <acarrico@memebeam.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Builds abcde with patches for single track CDs and genre 255 issues
Date: Mon, 01 Jan 2024 21:38:03 +0000
Message-ID: <278150.patch.fcd690563f07@nixpkgs.nixlore.dev>
In-Reply-To: <278150@nixpkgs.nixlore.dev>
References: <278150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278150/commits/fcd690563f0772484200a090df3b1a6e1cd3d062
X-GitHub-Login: acarrico
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds the glanois fork of abcde upstream 2.9.4 dev (currently unreleased) with PR2 and PR4 (so version is called 2.9.4pr4). These fix "eyeD3 rejects genre 255", and "abcde 2.9.3 does not work on single track CDs". Closes nixpkgs #249422.
---
 pkgs/applications/audio/abcde/default.nix | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/audio/abcde/default.nix b/pkgs/applications/audio/abcde/default.nix
index e688e0edccdf..dc332d7d2fa1 100644
--- a/pkgs/applications/audio/abcde/default.nix
+++ b/pkgs/applications/audio/abcde/default.nix
@@ -1,16 +1,23 @@
 { lib, stdenv, fetchurl, libcdio-paranoia, cddiscid, wget, which, vorbis-tools, id3v2, eyeD3
 , lame, flac, glyr
 , perlPackages
+, fetchFromGitHub
 , makeWrapper }:
 
-let version = "2.9.3";
+let version = "2.9.4pr4";
 in
   stdenv.mkDerivation {
     pname = "abcde";
     inherit version;
-    src = fetchurl {
-      url = "https://abcde.einval.com/download/abcde-${version}.tar.gz";
-      sha256 = "091ip2iwb6b67bhjsj05l0sxyq2whqjycbzqpkfbpm4dlyxx0v04";
+    #src = fetchurl {
+    #  url = "https://abcde.einval.com/download/abcde-${version}.tar.gz";
+    #  sha256 = "091ip2iwb6b67bhjsj05l0sxyq2whqjycbzqpkfbpm4dlyxx0v04";
+    #};
+    src = fetchFromGitHub {
+      owner = "glanois";
+      repo = "abcde";
+      rev = "45d4389ffab26b9bff99d7b466c5e95d4e88fe13";
+      hash = "sha256-bbPmw4r+CgNQT/Txz3a7Sk+WNDft6wM8Z6KVNZqijGY=";
     };
 
     # FIXME: This package does not support `distmp3', `eject', etc.
