From: "Odysee" <odyseecute@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kew: 1.5.2 -> 3.0.0
Date: Sun, 27 Oct 2024 12:23:19 +0000
Message-ID: <351641.patch.a45065b13c25@nixpkgs.nixlore.dev>
In-Reply-To: <351641@nixpkgs.nixlore.dev>
References: <351641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351641/commits/a45065b13c25b787cf0410e7472c4b9ed53cf762
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Arne Keller <2012gdwu+github@posteo.de>
---
 pkgs/by-name/ke/kew/package.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ke/kew/package.nix b/pkgs/by-name/ke/kew/package.nix
index 7cab080e0fe4..d50694acfe27 100644
--- a/pkgs/by-name/ke/kew/package.nix
+++ b/pkgs/by-name/ke/kew/package.nix
@@ -1,27 +1,30 @@
 { lib
 , stdenv
 , fetchFromGitHub
-, ffmpeg
 , fftwFloat
 , chafa
-, freeimage
 , glib
+, taglib
+, libogg
+, faad2
 , pkg-config
+, opusfile
+, libvorbis
 }:
 
 stdenv.mkDerivation rec {
   pname = "kew";
-  version = "1.5.2";
+  version = "3.0.0";
 
   src = fetchFromGitHub {
     owner = "ravachol";
     repo = "kew";
     rev = "v${version}";
-    hash = "sha256-Om7v8eTlYxXQYf1MG+L0I5ICQ2LS7onouhPGosuK8NM=";
+    hash = "sha256-w0EenAgAw/7tSmMuAFSaPOdboHj4ox6lqFnAuuprYxE=";
   };
 
   nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ ffmpeg freeimage fftwFloat chafa glib ];
+  buildInputs = [ libvorbis opusfile taglib libogg faad2 fftwFloat chafa glib ];
 
   installFlags = [
     "MAN_DIR=${placeholder "out"}/share/man"
