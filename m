From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <git@viraptor.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flac123: 0.0.12 -> 2.1.1
Date: Thu, 18 Apr 2024 23:40:02 +0000
Message-ID: <305169.patch.6cf4fdb6fea8@nixpkgs.nixlore.dev>
In-Reply-To: <305169@nixpkgs.nixlore.dev>
References: <305169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305169/commits/6cf4fdb6fea8dd32c0460a3437ec8fbb6ddc32c6
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/flac123/default.nix | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/audio/flac123/default.nix b/pkgs/applications/audio/flac123/default.nix
index 646e361524d4..7b292f649151 100644
--- a/pkgs/applications/audio/flac123/default.nix
+++ b/pkgs/applications/audio/flac123/default.nix
@@ -1,12 +1,14 @@
-{ lib, stdenv, fetchurl, autoreconfHook, flac, libao, libogg, popt }:
+{ lib, stdenv, fetchFromGitHub, autoreconfHook, flac, libao, libogg, popt }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "flac123";
-  version = "0.0.12";
+  version = "2.1.1";
 
-  src = fetchurl {
-    url = "mirror://sourceforge/flac-tools/${pname}-${version}-release.tar.gz";
-    sha256 = "0zg4ahkg7v81za518x32wldf42g0rrvlrcqhrg9sv3li9bayyxhr";
+  src = fetchFromGitHub {
+    owner = "flac123";
+    repo = "flac123";
+    rev = "refs/tags/v${finalAttrs.version}";
+    hash = "sha256-LtL69t2r9TlIkpQWZLge8ib7NZ5rvLW6JllG2UM16Kw=";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
@@ -19,4 +21,4 @@ stdenv.mkDerivation rec {
     platforms = platforms.all;
     mainProgram = "flac123";
   };
-}
+})
