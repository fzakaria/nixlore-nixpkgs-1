From: "Hyphastorm" <luke@hyphastorm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] wfs-tools: fix dynamic linking for NixOS
Date: Tue, 01 Apr 2025 13:09:14 +0000
Message-ID: <395173.patch.e2854f3ab185@nixpkgs.nixlore.dev>
In-Reply-To: <395173@nixpkgs.nixlore.dev>
References: <395173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395173/commits/e2854f3ab1858fbe670cec327ac7ff43001dca7f
X-GitHub-Login: Hyphastorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/wfs-tools/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/filesystems/wfs-tools/default.nix b/pkgs/tools/filesystems/wfs-tools/default.nix
index 4e50725dac14..d90918f12d28 100644
--- a/pkgs/tools/filesystems/wfs-tools/default.nix
+++ b/pkgs/tools/filesystems/wfs-tools/default.nix
@@ -5,6 +5,7 @@
   makeWrapper,
   fuse,
   unzip,
+  autoPatchelfHook,
 }:
 stdenv.mkDerivation rec {
   pname = "wfs-tools";
@@ -18,9 +19,13 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     makeWrapper
     unzip
+    autoPatchelfHook
   ];
 
-  buildInputs = [ fuse ];
+  buildInputs = [ 
+    fuse 
+    stdenv.cc.cc.lib  # Add the C runtime library
+  ];
 
   unpackPhase = ''
     mkdir -p $out/bin
@@ -33,8 +38,7 @@ stdenv.mkDerivation rec {
     for binary in $out/bin/wfs-*; do
       mv "$binary" "$binary.unwrapped"
       makeWrapper "$binary.unwrapped" "$binary" \
-        --set LD_LIBRARY_PATH "${lib.makeLibraryPath [ fuse ]}" \
-        --suffix PATH : "${lib.makeBinPath [ fuse ]}"
+        --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ fuse stdenv.cc.cc.lib ]}"
     done
   '';
 
