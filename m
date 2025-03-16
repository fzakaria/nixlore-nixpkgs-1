From: "Alexander V. Nikolaev" <avn@avnik.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aalib: cleanup, config.{sub,guess} updated by stdenv hook now
Date: Sun, 16 Mar 2025 16:26:34 +0000
Message-ID: <390427.patch.131abfd0f610@nixpkgs.nixlore.dev>
In-Reply-To: <390427@nixpkgs.nixlore.dev>
References: <390427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390427/commits/131abfd0f6109b5e56fd06e5c35c213ff33d8743
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Alexander V. Nikolaev <avn@avnik.info>
---
 pkgs/by-name/aa/aalib/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/aa/aalib/package.nix b/pkgs/by-name/aa/aalib/package.nix
index b6901e8950ac..bf5fcc9c3dd4 100644
--- a/pkgs/by-name/aa/aalib/package.nix
+++ b/pkgs/by-name/aa/aalib/package.nix
@@ -1,4 +1,4 @@
-{lib, stdenv, fetchurl, ncurses, automake}:
+{lib, stdenv, fetchurl, ncurses}:
 
 stdenv.mkDerivation rec {
   pname = "aalib";
@@ -22,7 +22,6 @@ stdenv.mkDerivation rec {
 
   # The fuloong2f is not supported by aalib still
   preConfigure = ''
-    cp ${automake}/share/automake*/config.{sub,guess} .
     configureFlagsArray+=(
       "--bindir=$bin/bin"
       "--includedir=$dev/include"
