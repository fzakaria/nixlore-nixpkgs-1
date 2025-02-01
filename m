From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ffmpeg: fix cross clang
Date: Sat, 01 Feb 2025 05:52:32 +0000
Message-ID: <378455.patch.ae6a76dbd2b4@nixpkgs.nixlore.dev>
In-Reply-To: <378455@nixpkgs.nixlore.dev>
References: <378455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378455/commits/ae6a76dbd2b4ba5b59ffbe420ba39dbc1e8d8b08
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ffmpeg/generic.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
index eb8c60e3eb27..94e86bfa09ad 100644
--- a/pkgs/development/libraries/ffmpeg/generic.nix
+++ b/pkgs/development/libraries/ffmpeg/generic.nix
@@ -707,8 +707,8 @@ stdenv.mkDerivation (finalAttrs: {
     "--enable-cross-compile"
     "--host-cc=${buildPackages.stdenv.cc}/bin/cc"
   ] ++ optionals stdenv.cc.isClang [
-    "--cc=clang"
-    "--cxx=clang++"
+    "--cc=${stdenv.cc.targetPrefix}clang"
+    "--cxx=${stdenv.cc.targetPrefix}clang++"
   ] ++ optionals withMetal [
     "--metalcc=${xcode}/Contents/Developer/Toolchains/XcodeDefault.xctoolchain/usr/bin/metal"
     "--metallib=${xcode}/Contents/Developer/Toolchains/XcodeDefault.xctoolchain/usr/bin/metallib"
