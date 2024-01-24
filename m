From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lzwolf: fix the build against `gcc-13`
Date: Wed, 24 Jan 2024 10:38:57 +0000
Message-ID: <283467.patch.05a57af1258e@nixpkgs.nixlore.dev>
In-Reply-To: <283467@nixpkgs.nixlore.dev>
References: <283467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283467/commits/05a57af1258eaf12f4996d82ea59531f710fe58a
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change build fails against `gcc-13` on `master` as
https://hydra.nixos.org/build/246520454:

    In file included from /build/source/src/actor.h:40,
                     from /build/source/src/g_blake/a_smartanim.cpp:36:
    /build/source/src/gamemap.h:255:64: error: 'std::uint16_t' has not been declared
      255 |                 void                    OperateConcession(std::uint16_t concession);
          |                                                                ^~~~~~~~
---
 pkgs/games/lzwolf/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/games/lzwolf/default.nix b/pkgs/games/lzwolf/default.nix
index 37bcc7fc8e06..3f1e37c258a3 100644
--- a/pkgs/games/lzwolf/default.nix
+++ b/pkgs/games/lzwolf/default.nix
@@ -1,6 +1,7 @@
 { stdenv
 , lib
 , fetchFromBitbucket
+, fetchpatch
 , p7zip
 , cmake
 , SDL2
@@ -26,6 +27,16 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-CtBdvk6LXb/ll92Fxig/M4t4QNj8dNFJYd8F99b47kQ=";
   };
 
+  patches = [
+    # Pull fix pending upstream inclusion for `gcc-13` support:
+    #   https://bitbucket.org/linuxwolf6/lzwolf/pull-requests/5
+    (fetchpatch {
+      name = "gcc-13.patch";
+      url = "https://bitbucket.org/soturi/lzwolf/commits/41f212026dff4f089d1c0921cb49ab1a2b81e0d6/raw";
+      hash = "sha256-EgSdDaZovD7DyZ0BkuX8ZdsrX7J7v8/D6y5P1NWGJew=";
+    })
+  ];
+
   postPatch = ''
     # SDL2_net-2.2.0 changed CMake component name slightly.
     substituteInPlace src/CMakeLists.txt \
