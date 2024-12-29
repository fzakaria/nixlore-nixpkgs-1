From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libeb: fix the build against gcc-14
Date: Sun, 29 Dec 2024 17:29:42 +0000
Message-ID: <369191.patch.68ba3d209834@nixpkgs.nixlore.dev>
In-Reply-To: <369191@nixpkgs.nixlore.dev>
References: <369191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369191/commits/68ba3d2098344c0ebc603f8baf0637123eedcd99
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libeb/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/li/libeb/package.nix b/pkgs/by-name/li/libeb/package.nix
index b21a6d405e59..b1d23e0f7a9d 100644
--- a/pkgs/by-name/li/libeb/package.nix
+++ b/pkgs/by-name/li/libeb/package.nix
@@ -4,6 +4,7 @@
   fetchurl,
   perl,
   zlib,
+  fetchpatch,
 }:
 stdenv.mkDerivation rec {
   pname = "libeb";
@@ -14,6 +15,14 @@ stdenv.mkDerivation rec {
     sha256 = "0psbdzirazfnn02hp3gsx7xxss9f1brv4ywp6a15ihvggjki1rxb";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "gcc-14.patch";
+      url = "https://salsa.debian.org/debian/eb/-/raw/50c84ee2d190083fc88a14e62ef9fef779d088de/debian/patches/0002-gcc14-fix.patch";
+      hash = "sha256-0hht7ojj4MLNfFbemDR2hD1PbSmBxrC2JtDl2WJINlM=";
+    })
+  ];
+
   nativeBuildInputs = [ perl ];
   buildInputs = [ zlib ];
 
