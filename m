From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libao: backport upstream patch for `clang-16` support
Date: Mon, 04 Dec 2023 12:42:44 +0000
Message-ID: <272027.patch.7fcbd1d046c9@nixpkgs.nixlore.dev>
In-Reply-To: <272027@nixpkgs.nixlore.dev>
References: <272027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272027/commits/7fcbd1d046c93239a5a7081c5c58de6d55c8bbc7
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change `libao` fails the build on `clang-16` as:

    $ nix build --impure --expr 'with import ./. {}; libao.override {stdenv = clangStdenv;}' -L
    ...
    libao>   CC       ao_pulse.lo
    libao> warning: optimization level '-O20' is not supported; using '-O3' instead
    libao> ao_pulse.c:309:17: error: call to undeclared function 'nanosleep'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
    libao>           while(nanosleep(&sleep,&wake)<0){
    libao>                 ^
---
 pkgs/development/libraries/libao/default.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libao/default.nix b/pkgs/development/libraries/libao/default.nix
index 4a07ba9da7d8..b5c413bfc54a 100644
--- a/pkgs/development/libraries/libao/default.nix
+++ b/pkgs/development/libraries/libao/default.nix
@@ -1,4 +1,5 @@
-{ stdenv, lib, fetchFromGitHub, autoreconfHook, pkg-config, libpulseaudio, alsa-lib, libcap
+{ stdenv, lib, fetchFromGitHub, fetchpatch
+, autoreconfHook, pkg-config, libpulseaudio, alsa-lib, libcap
 , CoreAudio, CoreServices, AudioUnit
 , usePulseAudio }:
 
@@ -14,6 +15,15 @@ stdenv.mkDerivation rec {
     sha256 = "0svgk4sc9kdhcsfyvbvgm5vpbg3sfr6z5rliflrw49v3x2i4vxq5";
   };
 
+  patches = [
+    # Upstream fix for clang-16 compatibility
+    (fetchpatch {
+      name = "clang-16.patch";
+      url = "https://github.com/xiph/libao/commit/1f998f5d6d77674dad01b181811638578ad68242.patch";
+      hash = "sha256-cvlyhQq1YS4pVya44LfsKD1R6iSOONsHJGRbP5LlanQ=";
+    })
+  ];
+
   configureFlags = [
     "--disable-broken-oss"
     "--enable-alsa-mmap"
