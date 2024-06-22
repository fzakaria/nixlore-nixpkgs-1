From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libimobiledevice: pull `gcc-14` fix pending upstream inclusion
Date: Sat, 22 Jun 2024 09:38:29 +0000
Message-ID: <321723.patch.0fc457d161ef@nixpkgs.nixlore.dev>
In-Reply-To: <321723@nixpkgs.nixlore.dev>
References: <321723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321723/commits/0fc457d161ef51966733fb8fd8fabee6e90298f4
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change both `gcc-14` and `clag` `stdenv`s fil the build as:

    $ nix build --impure --expr 'with import ./. {}; libimobiledevice.override {stdenv = gcc14Stdenv; }' -L
    ...
    libimobiledevice> afcclient.c: In function 'print_file_info':
    libimobiledevice> afcclient.c:488:17: error: implicit declaration of function 'strftime' [8;;https://gcc.gnu.org/onlinedocs/gcc-14.1.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
    libimobiledevice>   488 |                 strftime(timebuf, 64, "%d %h %Y %H:%M:%S", localtime(&t));
    libimobiledevice>       |                 ^~~~~~~~
    libimobiledevice> afcclient.c:75:1: note: include '<time.h>' or provide a declaration of 'strftime'
    libimobiledevice>    74 | #include <libimobiledevice-glue/utils.h>
    libimobiledevice>   +++ |+#include <time.h>
    libimobiledevice>    75 |
---
 .../development/libraries/libimobiledevice/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/libraries/libimobiledevice/default.nix b/pkgs/development/libraries/libimobiledevice/default.nix
index fe6c13eb5201..0e81f32bebf8 100644
--- a/pkgs/development/libraries/libimobiledevice/default.nix
+++ b/pkgs/development/libraries/libimobiledevice/default.nix
@@ -26,6 +26,16 @@ stdenv.mkDerivation rec {
     hash = "sha256-pNvtDGUlifp10V59Kah4q87TvLrcptrCJURHo+Y+hs4=";
   };
 
+  patches = [
+    # Fix gcc-14 and clang-16 build:
+    #   https://github.com/libimobiledevice/libimobiledevice/pull/1569
+    (fetchpatch {
+      name = "fime.h.patch";
+      url = "https://github.com/libimobiledevice/libimobiledevice/commit/92256c2ae2422dac45d8648a63517598bdd89883.patch";
+      hash = "sha256-sB+wEFuXFoQnuf7ntWfvYuCgWfYbmlPL7EjW0L0F74o=";
+    })
+  ];
+
   preAutoreconf = ''
     export RELEASE_VERSION=${version}
   '';
