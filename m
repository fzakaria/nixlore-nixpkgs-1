From: "Tochi4h4" <74688871+Tochiaha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/18] ophcrack: init at 3.8.0
Date: Thu, 15 Feb 2024 07:29:32 +0000
Message-ID: <288975.patch.452afaa7c862@nixpkgs.nixlore.dev>
In-Reply-To: <288975@nixpkgs.nixlore.dev>
References: <288975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288975/commits/452afaa7c86282cadcfda58d518bce03f7766027
X-GitHub-Login: Tochiaha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/ophcrack/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/ophcrack/package.nix b/pkgs/by-name/op/ophcrack/package.nix
index 50bd1adb5533..65406681e132 100644
--- a/pkgs/by-name/op/ophcrack/package.nix
+++ b/pkgs/by-name/op/ophcrack/package.nix
@@ -12,7 +12,6 @@
 , makeWrapper
 , pkg-config
 , expat
-, qtcharts
 , wrapQtAppsHook
 , cmake
 }:
@@ -31,11 +30,11 @@ stdenv.mkDerivation rec {
 
  nativeBuildInputs = [ autoreconfHook libtool wrapQtAppsHook ];
 
- buildInputs = [ pkg-config zlib openssl freetype fontconfig libpthreadstubs gcc expat qtcharts ];
+ buildInputs = [ pkg-config zlib openssl freetype fontconfig libpthreadstubs gcc expat ];
 
  configPhase = ''
    CFLAGS="-I/usr/include/libxml2/libxml/"
-    ./config
+    ./configure
  '';
 
  buildPhase = ''
