From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libiconv: fix android cross-compile
Date: Sun, 10 Nov 2024 02:30:06 +0000
Message-ID: <354895.patch.d547fa17c543@nixpkgs.nixlore.dev>
In-Reply-To: <354895@nixpkgs.nixlore.dev>
References: <354895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354895/commits/d547fa17c5435e96c083b127a436b62ac46ccb3f
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libiconv/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libiconv/default.nix b/pkgs/development/libraries/libiconv/default.nix
index 9bb60501a065..3cf0e799cb7e 100644
--- a/pkgs/development/libraries/libiconv/default.nix
+++ b/pkgs/development/libraries/libiconv/default.nix
@@ -6,7 +6,7 @@
 
 # assert !stdenv.hostPlatform.isLinux || stdenv.hostPlatform != stdenv.buildPlatform; # TODO: improve on cross
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (rec {
   pname = "libiconv";
   version = "1.17";
 
@@ -87,4 +87,7 @@ stdenv.mkDerivation rec {
     # This library is not needed on GNU platforms.
     hydraPlatforms = with lib.platforms; cygwin ++ darwin ++ freebsd;
   };
-}
+} // lib.optionalAttrs (stdenv.hostPlatform.libc == "bionic") {
+  # https://github.com/NixOS/nixpkgs/pull/192630#discussion_r978985593
+  hardeningDisable = [ "fortify" ];
+})
