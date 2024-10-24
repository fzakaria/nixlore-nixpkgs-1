From: "Simon Hollingshead" <me@simonhollingshead.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rtmpdump: unstable-2021-02-19 -> 2.6
Date: Thu, 24 Oct 2024 06:11:15 +0000
Message-ID: <350867.patch.17ce0ee12fb9@nixpkgs.nixlore.dev>
In-Reply-To: <350867@nixpkgs.nixlore.dev>
References: <350867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350867/commits/17ce0ee12fb90e9874f6edfc4c90b357f6066883
X-GitHub-Login: simonhollingshead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rt/rtmpdump/package.nix | 17 ++++-------------
 1 file changed, 4 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/rt/rtmpdump/package.nix b/pkgs/by-name/rt/rtmpdump/package.nix
index 4ecddd6b68af..3836c3462d26 100644
--- a/pkgs/by-name/rt/rtmpdump/package.nix
+++ b/pkgs/by-name/rt/rtmpdump/package.nix
@@ -1,7 +1,6 @@
 { lib
 , stdenv
 , fetchgit
-, fetchpatch
 , zlib
 , gnutlsSupport ? false
 , gnutls
@@ -14,23 +13,15 @@ assert (gnutlsSupport || opensslSupport);
 
 stdenv.mkDerivation {
   pname = "rtmpdump";
-  version = "unstable-2021-02-19";
+  version = "2.6";
 
   src = fetchgit {
     url = "git://git.ffmpeg.org/rtmpdump";
-    # Currently the latest commit is used (a release has not been made since 2011, i.e. '2.4')
-    rev = "f1b83c10d8beb43fcc70a6e88cf4325499f25857";
-    sha256 = "0vchr0f0d5fi0zaa16jywva5db3x9dyws7clqaq32gwh5drbkvs0";
+    # Releases are not tagged.
+    rev = "6f6bb1353fc84f4cc37138baa99f586750028a01";
+    hash = "sha256-rwMA9eougKnkpG+fe6vZIwOBt2CC1d9qI9a079EbE5o=";
   };
 
-  patches = [
-    # Fix build with OpenSSL 1.1
-    (fetchpatch {
-      url = "https://gitweb.gentoo.org/repo/gentoo.git/plain/media-video/rtmpdump/files/rtmpdump-openssl-1.1.patch?id=1e7bef484f96e7647f5f0911d3c8caa48131c33b";
-      sha256 = "1wds98pk8qr7shkfl8k49iirxiwd972h18w84bamiqln29wv6ql1";
-    })
-  ];
-
   preBuild = ''
     makeFlagsArray+=(CC="$CC")
   '';
