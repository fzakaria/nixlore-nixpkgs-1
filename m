From: "makefu" <github@syntax-fehler.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apt-cacher-ng: fix build with ubuntu patch for HAVE_STRLCPY
Date: Thu, 09 Nov 2023 22:21:06 +0000
Message-ID: <266542.patch.d9943219c672@nixpkgs.nixlore.dev>
In-Reply-To: <266542@nixpkgs.nixlore.dev>
References: <266542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266542/commits/d9943219c672a2c60d588bddee013b5ff328e3d4
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/apt-cacher-ng/default.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/http/apt-cacher-ng/default.nix b/pkgs/servers/http/apt-cacher-ng/default.nix
index 9cdc0c58ee44..326fbceaa04d 100644
--- a/pkgs/servers/http/apt-cacher-ng/default.nix
+++ b/pkgs/servers/http/apt-cacher-ng/default.nix
@@ -12,6 +12,7 @@
 , tcp_wrappers
 , zlib
 , c-ares
+, fetchpatch
 }:
 
 stdenv.mkDerivation rec {
@@ -20,12 +21,18 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://ftp.debian.org/debian/pool/main/a/apt-cacher-ng/apt-cacher-ng_${version}.orig.tar.xz";
-    sha256 = "0pwsj9rf6a6q7cnfbpcrfq2gjcy7sylqzqqr49g2zi39lrrh8533";
+    sha256 = "sha256-YxQEc6ZpxC9eIhnjj6nXxzP5BHaZ3eUsO9go43KSml8=";
   };
 
   nativeBuildInputs = [ cmake doxygen pkg-config ];
   buildInputs = [ bzip2 fuse libevent xz openssl systemd tcp_wrappers zlib c-ares ];
-
+  patches = [
+    ( fetchpatch {
+      name = "Adjust HAVE_STRLCPY macro with glib 2.38";
+      url = "https://git.launchpad.net/ubuntu/+source/apt-cacher-ng/plain/debian/patches/0001-Adjust-HAVE_STRLCPY-macro-check.patch";
+      sha256 = "sha256-uhQj+ZcHCV36Tm0pF/+JG59bSaRdTZCrMcKL3YhZTk8=";
+    })
+  ];
   meta = with lib; {
     description = "A caching proxy specialized for Linux distribution files";
     homepage = "https://www.unix-ag.uni-kl.de/~bloch/acng/";
