From: "Amy Pennucci" <apennucci@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libtomcrypt: propagate CFLAGS using pkg-config
Date: Tue, 15 Oct 2024 22:30:20 +0000
Message-ID: <348905.patch.ee894e4b1741@nixpkgs.nixlore.dev>
In-Reply-To: <348905@nixpkgs.nixlore.dev>
References: <348905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348905/commits/ee894e4b17411685d7ae18b8e1fdbc72f0834100
X-GitHub-Login: deldotbrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes nixos/nixpkgs#346707

libtomcrypt uses CFLAGS to configure its enabled functionality. Neither
the headers nor the pkg-config file that it installs reflect that
configuration. Instead, the header files instead expect that dependent
code will be compiled with the same CFLAGS as the library itself.

This change adds the CFLAGS that the library was configured with to its
pkg-config file so dependent code can use them. This is the same
approach that the upstream project has taken to addressing the problem.
(Their changes do not fully address the above bug.)
---
 pkgs/development/libraries/libtomcrypt/default.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libtomcrypt/default.nix b/pkgs/development/libraries/libtomcrypt/default.nix
index 568d1a22c6a8..898ee5ac51fb 100644
--- a/pkgs/development/libraries/libtomcrypt/default.nix
+++ b/pkgs/development/libraries/libtomcrypt/default.nix
@@ -27,14 +27,23 @@ stdenv.mkDerivation rec {
     substituteInPlace makefile.shared --replace "LIBTOOL:=glibtool" "LIBTOOL:=libtool"
   '';
 
+  # Flags needed only when building libtomcrypt
+  env.BUILD_CFLAGS = "-DUSE_LTM";
+  # Flags needed by libtomcrypt and dependent packages
+  env.USER_CFLAGS = "-DLTM_DESC -DLTC_PTHREAD";
+
   preBuild = ''
     makeFlagsArray+=(PREFIX=$out \
-      CFLAGS="-DUSE_LTM -DLTM_DESC -DLTC_PTHREAD" \
+      CFLAGS="$BUILD_CFLAGS $USER_CFLAGS" \
       EXTRALIBS=\"-ltommath\" \
       INSTALL_GROUP=$(id -g) \
       INSTALL_USER=$(id -u))
   '';
 
+  preFixup = ''
+    sed -i "/^Cflags:/s|\$| $USER_CFLAGS|" $out/lib/pkgconfig/libtomcrypt.pc
+  '';
+
   makefile = "makefile.shared";
 
   enableParallelBuilding = true;
