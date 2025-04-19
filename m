From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 067/100] python3Packages.kivy: get libc++ headers on Darwin from stdenv.cc.libcxx
Date: Sat, 19 Apr 2025 17:01:43 +0000
Message-ID: <400125.patch.ef8c64e8122b@nixpkgs.nixlore.dev>
In-Reply-To: <400125@nixpkgs.nixlore.dev>
References: <400125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400125/commits/ef8c64e8122bca797a5652fd1fe8fe6a3f7d8948
X-GitHub-Login: khabdrick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/kivy/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/kivy/default.nix b/pkgs/development/python-modules/kivy/default.nix
index 36b5623e4cf9..9efd8606b3ff 100644
--- a/pkgs/development/python-modules/kivy/default.nix
+++ b/pkgs/development/python-modules/kivy/default.nix
@@ -15,7 +15,6 @@
   SDL2_image,
   SDL2_ttf,
   SDL2_mixer,
-  libcxx,
   withGstreamer ? true,
   gst_all_1,
   pygments,
@@ -86,7 +85,7 @@ buildPythonPackage rec {
       "-Wno-error=incompatible-pointer-types"
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      "-I${lib.getDev libcxx}/include/c++/v1"
+      "-I${lib.getInclude stdenv.cc.libcxx}/include/c++/v1"
     ]
   );
 
