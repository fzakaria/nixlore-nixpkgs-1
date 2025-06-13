From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vobsub2srt: unstable-2014-08-17 -> 0-unstable-2017-12-18
Date: Fri, 13 Jun 2025 20:16:14 +0000
Message-ID: <416536.patch.3e8ab7f14169@nixpkgs.nixlore.dev>
In-Reply-To: <416536@nixpkgs.nixlore.dev>
References: <416536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416536/commits/3e8ab7f141698cc07472e60da0ec1177154eebbd
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vo/vobsub2srt/package.nix | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/vo/vobsub2srt/package.nix b/pkgs/by-name/vo/vobsub2srt/package.nix
index 71ec2ceb2d68..1bc9386b2a91 100644
--- a/pkgs/by-name/vo/vobsub2srt/package.nix
+++ b/pkgs/by-name/vo/vobsub2srt/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  stdenv,
+  gccStdenv,
   fetchFromGitHub,
   cmake,
   libtiff,
@@ -8,26 +8,28 @@
   tesseract3,
 }:
 
-stdenv.mkDerivation {
+gccStdenv.mkDerivation {
   pname = "vobsub2srt";
-  version = "unstable-2014-08-17";
+  version = "0-unstable-2017-12-18";
 
   src = fetchFromGitHub {
     owner = "ruediger";
     repo = "VobSub2SRT";
-    rev = "a6abbd61127a6392d420bbbebdf7612608c943c2";
-    sha256 = "sha256-i6V2Owb8GcTcWowgb/BmdupOSFsYiCF2SbC9hXa26uY=";
+    rev = "0ba6e25e078a040195d7295e860cc9064bef7c2c";
+    hash = "sha256-ePqvPSgI9PGE9bymRBGmaa+WcLvJihNLP0N/SU8gQIM=";
   };
 
-  env.NIX_CFLAGS_COMPILE = toString (lib.optionals stdenv.cc.isGNU [ "-std=c++11" ]);
-
   nativeBuildInputs = [
     cmake
     pkg-config
   ];
+
   buildInputs = [ libtiff ];
+
   propagatedBuildInputs = [ tesseract3 ];
 
+  env.NIX_CFLAGS_COMPILE = toString [ "-std=c++11" ];
+
   meta = {
     homepage = "https://github.com/ruediger/VobSub2SRT";
     description = "Converts VobSub subtitles into SRT subtitles";
