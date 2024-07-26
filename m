From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libfakekey: 0.1 -> 0.3
Date: Fri, 26 Jul 2024 07:02:15 +0000
Message-ID: <330093.patch.37af97ea73d3@nixpkgs.nixlore.dev>
In-Reply-To: <330093@nixpkgs.nixlore.dev>
References: <330093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330093/commits/37af97ea73d30fe38b3a17126cd7f2d7de83860d
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libfakekey/default.nix | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/libraries/libfakekey/default.nix b/pkgs/development/libraries/libfakekey/default.nix
index 3e53273f37b8..bd05a528d5a3 100644
--- a/pkgs/development/libraries/libfakekey/default.nix
+++ b/pkgs/development/libraries/libfakekey/default.nix
@@ -1,15 +1,18 @@
-{ lib, stdenv, fetchurl, libX11, libXi, libXtst, pkg-config, xorgproto }:
+{ lib, stdenv, fetchgit, automake, autoconf, libtool, libX11, libXi, libXtst, pkg-config, xorgproto }:
 
 stdenv.mkDerivation rec {
   pname = "libfakekey";
-  version = "0.1";
+  version = "0.3";
 
-  src = fetchurl {
-    url = "https://downloads.yoctoproject.org/releases/matchbox/libfakekey/0.1/${pname}-${version}.tar.gz";
-    sha256 = "10msplyn535hmzbmbdnx4zc20hkaw6d81if5lzxs82k8sq2mkx9k";
+  src = fetchgit {
+    url = "https://git.yoctoproject.org/libfakekey";
+    rev = "refs/tags/${version}";
+    hash = "sha256-QNJlxZ9uNwNgFWm9qRJdPfusx7dXHZajjFH7wDhpgcs=";
   };
 
-  nativeBuildInputs = [ pkg-config ];
+  preConfigure = "./autogen.sh";
+
+  nativeBuildInputs = [ automake autoconf pkg-config libtool ];
   buildInputs = [ libX11 libXi libXtst xorgproto ];
   NIX_LDFLAGS = "-lX11";
 
