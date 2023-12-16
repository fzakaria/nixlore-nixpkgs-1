From: "Manuel Frischknecht" <manuel.frischknecht@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aacgain: Use vendored version of `faad2`
Date: Sat, 16 Dec 2023 15:16:31 +0000
Message-ID: <274745.patch.a2ce9baea079@nixpkgs.nixlore.dev>
In-Reply-To: <274745@nixpkgs.nixlore.dev>
References: <274745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274745/commits/a2ce9baea0797604fd6e0a5fa23540aacb76306f
X-GitHub-Login: mfrischknecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Recent upstream versions of `faad2` have switched away from autoconf [1],
but the `aacgain` project's CMake build instructions haven't been adjusted
accordingly [2], as the project vendors its dependencies [3].

This change switches to fetching the sources via Git, including the submodules
for the vendored dependencies. In the patch phase, the (still working) `mp4v2`
dependency then gets replaced with the sources from `mp4v2` derivation, while
`faad2` sources remain at the commit it was vendored with.

[1]: https://github.com/knik0/faad2/commit/ab4d54e8cdc9cad15e6cbf1fa4dc3e07862db15a
[2]: https://github.com/dgilman/aacgain/blob/master/3rdparty/CMakeLists.txt#L9
[3]: https://github.com/dgilman/aacgain/tree/9f9ae95a20197d1072994dbd89672bba2904bdb5/3rdparty
---
 pkgs/applications/audio/aacgain/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/audio/aacgain/default.nix b/pkgs/applications/audio/aacgain/default.nix
index 4d45de86f3a1..9b18f56facf6 100644
--- a/pkgs/applications/audio/aacgain/default.nix
+++ b/pkgs/applications/audio/aacgain/default.nix
@@ -5,7 +5,6 @@
 , autoconf
 , automake
 , libtool
-, faad2
 , mp4v2
 }:
 
@@ -17,11 +16,12 @@ stdenv.mkDerivation rec {
     owner = "dgilman";
     repo = pname;
     rev = version;
-    sha256 = "sha256-9Y23Zh7q3oB4ha17Fpm1Hu2+wtQOA1llj6WDUAO2ARU=";
+    hash = "sha256-842+ueBSrTRs/e14d2LUd+uFi2qgJOYv+dswpC0lgIo=";
+    fetchSubmodules = true;
   };
 
   postPatch = ''
-    cp -R ${faad2.src}/* 3rdparty/faad2
+    rm -rf 3rdparty/mp4v2/*
     cp -R ${mp4v2.src}/* 3rdparty/mp4v2
     chmod -R +w 3rdparty
   '';
