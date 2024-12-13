From: "Reno Dakota" <paparodeo@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libftdi1: apply patch for swig 4.3.0
Date: Fri, 13 Dec 2024 06:44:11 +0000
Message-ID: <364816.patch.b468804f63ee@nixpkgs.nixlore.dev>
In-Reply-To: <364816@nixpkgs.nixlore.dev>
References: <364816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364816/commits/b468804f63ee1d73a10c96a1bd148670527d339f
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://bugzilla.redhat.com/show_bug.cgi?id=2319133
https://src.fedoraproject.org/rpms/libftdi/raw/9051ea9ea767eced58b69d855a5d700a5d4602cc/f/libftdi-1.5-swig-4.3.patch
---
 pkgs/development/libraries/libftdi/1.x.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/libraries/libftdi/1.x.nix b/pkgs/development/libraries/libftdi/1.x.nix
index 5d579cf8cb33..d09ee1ff9ebe 100644
--- a/pkgs/development/libraries/libftdi/1.x.nix
+++ b/pkgs/development/libraries/libftdi/1.x.nix
@@ -1,6 +1,7 @@
 { lib
 , stdenv
 , fetchgit
+, fetchpatch
 , cmake
 , pkg-config
 , libusb1
@@ -29,6 +30,16 @@ stdenv.mkDerivation rec {
     hash = "sha256-U37M5P7itTF1262oW+txbKxcw2lhYHAwy1ML51SDVMs=";
   };
 
+  patches = [
+    (fetchpatch {
+      # http://developer.intra2net.com/mailarchive/html/libftdi/2024/msg00024.html
+      # https://bugzilla.redhat.com/show_bug.cgi?id=2319133
+      name = "swig-4.3.0-fix.patch";
+      url = "https://src.fedoraproject.org/rpms/libftdi/raw/9051ea9ea767eced58b69d855a5d700a5d4602cc/f/libftdi-1.5-swig-4.3.patch";
+      hash = "sha256-X5tqiPewnyAyvLzR6s0VbNpZKLd0idtPGU4ro36CZHI=";
+    })
+  ];
+
   strictDeps = true;
 
   nativeBuildInputs = [ cmake pkg-config ]
