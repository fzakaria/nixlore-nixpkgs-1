From: "Hyphastorm" <luke@hyphastorm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] Format default.nix with nixfmt
Date: Tue, 01 Apr 2025 13:09:13 +0000
Message-ID: <395173.patch.ff0dd7667c8c@nixpkgs.nixlore.dev>
In-Reply-To: <395173@nixpkgs.nixlore.dev>
References: <395173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395173/commits/ff0dd7667c8c9473cc7cdc28a431d55b36570734
X-GitHub-Login: Hyphastorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/wfs-tools/default.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/filesystems/wfs-tools/default.nix b/pkgs/tools/filesystems/wfs-tools/default.nix
index 55907ddf27c8..4e50725dac14 100644
--- a/pkgs/tools/filesystems/wfs-tools/default.nix
+++ b/pkgs/tools/filesystems/wfs-tools/default.nix
@@ -15,9 +15,12 @@ stdenv.mkDerivation rec {
     hash = "sha256-lISRaVl39tr7ZD2yLyFaQ/2iyr1WJsWiXsqfOSe1lBU=";
   };
 
-  nativeBuildInputs = [makeWrapper unzip];
+  nativeBuildInputs = [
+    makeWrapper
+    unzip
+  ];
 
-  buildInputs = [fuse];
+  buildInputs = [ fuse ];
 
   unpackPhase = ''
     mkdir -p $out/bin
@@ -30,8 +33,8 @@ stdenv.mkDerivation rec {
     for binary in $out/bin/wfs-*; do
       mv "$binary" "$binary.unwrapped"
       makeWrapper "$binary.unwrapped" "$binary" \
-        --set LD_LIBRARY_PATH "${lib.makeLibraryPath [fuse]}" \
-        --suffix PATH : "${lib.makeBinPath [fuse]}"
+        --set LD_LIBRARY_PATH "${lib.makeLibraryPath [ fuse ]}" \
+        --suffix PATH : "${lib.makeBinPath [ fuse ]}"
     done
   '';
 
@@ -39,7 +42,7 @@ stdenv.mkDerivation rec {
     description = "Tools for working with Wii U WFS filesystem";
     homepage = "https://github.com/koolkdev/wfs-tools";
     license = licenses.mit;
-    maintainers = with maintainers; [Hyphastorm];
+    maintainers = with maintainers; [ Hyphastorm ];
     platforms = platforms.linux;
   };
 }
