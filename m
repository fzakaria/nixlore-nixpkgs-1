From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] allegro4: add pkg-config to nativeBuildInputs
Date: Tue, 03 Jun 2025 19:12:57 +0000
Message-ID: <413691.patch.5d56bacb03d1@nixpkgs.nixlore.dev>
In-Reply-To: <413691@nixpkgs.nixlore.dev>
References: <413691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413691/commits/5d56bacb03d1260084bb44257935edef42dc4652
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pkg-config is used to detect the presence of alsa-lib, without it the
library is not used and thus audio does not work.

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/development/libraries/allegro/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/allegro/default.nix b/pkgs/development/libraries/allegro/default.nix
index c729bd547ab6..4363edf0a025 100644
--- a/pkgs/development/libraries/allegro/default.nix
+++ b/pkgs/development/libraries/allegro/default.nix
@@ -11,6 +11,7 @@
   libXcursor,
   alsa-lib,
   cmake,
+  pkg-config,
   zlib,
   libpng,
   libvorbis,
@@ -36,7 +37,10 @@ stdenv.mkDerivation rec {
     ./encoding.patch
   ];
 
-  nativeBuildInputs = [ cmake ];
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
   buildInputs = [
     texinfo6_5
     libXext
