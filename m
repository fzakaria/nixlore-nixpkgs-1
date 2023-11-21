From: "Demine0" <demine0@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kew: 1.5.2 -> 1.8.1
Date: Tue, 21 Nov 2023 17:05:24 +0000
Message-ID: <269001.patch.7251522752e2@nixpkgs.nixlore.dev>
In-Reply-To: <269001@nixpkgs.nixlore.dev>
References: <269001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269001/commits/7251522752e2007a18deb3ad98e6c2856f964db2
X-GitHub-Login: Demine0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/kew/package.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ke/kew/package.nix b/pkgs/by-name/ke/kew/package.nix
index 54f3f6717bd3..0cfc4058676b 100644
--- a/pkgs/by-name/ke/kew/package.nix
+++ b/pkgs/by-name/ke/kew/package.nix
@@ -1,27 +1,31 @@
 { lib
 , stdenv
 , fetchFromGitHub
+, pkg-config
 , ffmpeg
 , fftwFloat
 , chafa
 , freeimage
 , glib
-, pkg-config
+, opusfile
+, libopus
+, libvorbis
 }:
 
 stdenv.mkDerivation rec {
   pname = "kew";
-  version = "1.5.2";
+  version = "1.8.1";
 
   src = fetchFromGitHub {
     owner = "ravachol";
     repo = "kew";
     rev = "v${version}";
-    hash = "sha256-Om7v8eTlYxXQYf1MG+L0I5ICQ2LS7onouhPGosuK8NM=";
+    hash = "sha256-WdWeC9Bx7gI55pDtpORVAeld8QWo6BMzxQ/bliSAFII=";
   };
 
   nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ ffmpeg freeimage fftwFloat chafa glib ];
+  buildInputs = [ ffmpeg freeimage libvorbis opusfile libopus fftwFloat chafa glib ];
+  buildFlags = "-I${opusfile.dev}/include/opus";
 
   installFlags = [
     "MAN_DIR=${placeholder "out"}/share/man"
@@ -33,7 +37,7 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/ravachol/kew";
     platforms = platforms.linux;
     license = licenses.gpl2Only;
-    maintainers = with maintainers; [ demine ];
     mainProgram = "kew";
+    maintainers = with maintainers; [ demine ];
   };
 }
