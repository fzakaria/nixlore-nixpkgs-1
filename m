From: "Erik Arvstedt" <erik.arvstedt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clboss: 0.14.0 -> 0.14.1
Date: Thu, 12 Dec 2024 09:59:37 +0000
Message-ID: <364532.patch.ff1e52f45a79@nixpkgs.nixlore.dev>
In-Reply-To: <364532@nixpkgs.nixlore.dev>
References: <364532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364532/commits/ff1e52f45a798ddc1ff16ceedfcb45656a5acf65
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clboss/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/clboss/package.nix b/pkgs/by-name/cl/clboss/package.nix
index 88a8e32d8cbf..5de0f1c51ac5 100644
--- a/pkgs/by-name/cl/clboss/package.nix
+++ b/pkgs/by-name/cl/clboss/package.nix
@@ -7,17 +7,18 @@
   pkg-config,
   curlWithGnuTls,
   libev,
+  libunwind,
   sqlite,
 }:
 
 stdenv.mkDerivation rec {
   pname = "clboss";
-  version = "0.14.0";
+  version = "0.14.1";
 
   # The release tarball includes the pre-generated file `commit_hash.h` that is required for building
   src = fetchzip {
     url = "https://github.com/ZmnSCPxj/clboss/releases/download/v${version}/clboss-v${version}.tar.gz";
-    hash = "sha256-Qp8br4ZxiqaxFZ6Tb+wFpqp2APmnU9QdNkM8MyGAtrw=";
+    hash = "sha256-JMbNHEI0j78LJYsBZ/Z4qvEdRqgQtWG1HlGW3SBXUCg=";
   };
 
   nativeBuildInputs = [
@@ -25,6 +26,7 @@ stdenv.mkDerivation rec {
     autoreconfHook
     pkg-config
     libev
+    libunwind
     curlWithGnuTls
     sqlite
   ];
