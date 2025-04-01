From: "Hyphastorm" <luke@hyphastorm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] wfs-tools: fix nixfmt formatting (line breaks and indentation)
Date: Tue, 01 Apr 2025 13:09:16 +0000
Message-ID: <395173.patch.306b5421142c@nixpkgs.nixlore.dev>
In-Reply-To: <395173@nixpkgs.nixlore.dev>
References: <395173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395173/commits/306b5421142c4bf9b1d202ec1cd6e89fe589069c
X-GitHub-Login: Hyphastorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/wfs-tools/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/filesystems/wfs-tools/default.nix b/pkgs/tools/filesystems/wfs-tools/default.nix
index 58644cfa2bee..814c070ebe1a 100644
--- a/pkgs/tools/filesystems/wfs-tools/default.nix
+++ b/pkgs/tools/filesystems/wfs-tools/default.nix
@@ -4,7 +4,8 @@ stdenv.mkDerivation rec {
   version = "1.2.3";
 
   src = fetchurl {
-    url = "https://github.com/koolkdev/wfs-tools/releases/download/v${version}/wfs-tools-v${version}-linux-x86-64.zip";
+    url =
+      "https://github.com/koolkdev/wfs-tools/releases/download/v${version}/wfs-tools-v${version}-linux-x86-64.zip";
     hash = "sha256-lISRaVl39tr7ZD2yLyFaQ/2iyr1WJsWiXsqfOSe1lBU=";
   };
 
@@ -23,7 +24,9 @@ stdenv.mkDerivation rec {
     for binary in $out/bin/wfs-*; do
       mv "$binary" "$binary.unwrapped"
       makeWrapper "$binary.unwrapped" "$binary" \
-        --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ fuse stdenv.cc.cc.lib ]}"
+        --prefix LD_LIBRARY_PATH : "${
+          lib.makeLibraryPath [ fuse stdenv.cc.cc.lib ]
+        }"
     done
   '';
 
