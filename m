From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] mp3fs: misc cleanup
Date: Thu, 06 Mar 2025 18:09:41 +0000
Message-ID: <387670.patch.73afd256562b@nixpkgs.nixlore.dev>
In-Reply-To: <387670@nixpkgs.nixlore.dev>
References: <387670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387670/commits/73afd256562be260e38c51058902d43dc0f6eb25
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mp3fs/package.nix | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/mp/mp3fs/package.nix b/pkgs/by-name/mp/mp3fs/package.nix
index 6a98b78348b8..05785669fada 100644
--- a/pkgs/by-name/mp/mp3fs/package.nix
+++ b/pkgs/by-name/mp/mp3fs/package.nix
@@ -25,10 +25,16 @@ stdenv.mkDerivation rec {
 
   postPatch = ''
     substituteInPlace src/mp3fs.cc \
-      --replace "#include <fuse_darwin.h>" "" \
-      --replace "osxfuse_version()" "fuse_version()"
+      --replace-fail "#include <fuse_darwin.h>" "" \
+      --replace-fail "osxfuse_version()" "fuse_version()"
   '';
 
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+    pandoc
+  ];
+
   buildInputs = [
     flac
     fuse
@@ -36,11 +42,6 @@ stdenv.mkDerivation rec {
     libid3tag
     libvorbis
   ];
-  nativeBuildInputs = [
-    autoreconfHook
-    pkg-config
-    pandoc
-  ];
 
   enableParallelBuilding = true;
 
