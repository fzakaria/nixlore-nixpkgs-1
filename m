From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/15] recastnavigation: add OpenGL.framework dependency on Darwin
Date: Wed, 21 Feb 2024 12:26:44 +0000
Message-ID: <290421.patch.1ac85445202b@nixpkgs.nixlore.dev>
In-Reply-To: <290421@nixpkgs.nixlore.dev>
References: <290421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290421/commits/1ac85445202be0c631620a3560c37c9ae11355af
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/recastnavigation/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/recastnavigation/default.nix b/pkgs/development/libraries/recastnavigation/default.nix
index b4119f1133f5..a789239708a3 100644
--- a/pkgs/development/libraries/recastnavigation/default.nix
+++ b/pkgs/development/libraries/recastnavigation/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchFromGitHub, cmake, libGL, SDL2, libGLU, catch }:
+{ stdenv, lib, fetchFromGitHub, cmake, libGL, SDL2, libGLU, catch, darwin }:
 
 stdenv.mkDerivation rec {
   pname = "recastai";
@@ -31,7 +31,8 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ cmake ];
 
-  buildInputs = [ libGL SDL2 libGLU ];
+  buildInputs = [ libGL SDL2 libGLU ]
+    ++ lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.OpenGL ];
 
   meta = with lib; {
     homepage = "https://github.com/recastnavigation/recastnavigation";
