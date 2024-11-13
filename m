From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] trafficserver: auto reconfigure broken configure script
Date: Wed, 13 Nov 2024 18:56:36 +0000
Message-ID: <355733.patch.f1c275c4ff7f@nixpkgs.nixlore.dev>
In-Reply-To: <355733@nixpkgs.nixlore.dev>
References: <355733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355733/commits/f1c275c4ff7f99b7327c178c7df0ed5625027318
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the build on macOS 11

Upstream recommends always running autoreconf:
https://github.com/apache/trafficserver/pull/8556#issuecomment-995319215

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/by-name/tr/trafficserver/package.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/tr/trafficserver/package.nix b/pkgs/by-name/tr/trafficserver/package.nix
index 76981da02a17..f5a0fda12af0 100644
--- a/pkgs/by-name/tr/trafficserver/package.nix
+++ b/pkgs/by-name/tr/trafficserver/package.nix
@@ -1,6 +1,7 @@
 { lib
 , stdenv
 , fetchzip
+, autoreconfHook
 , makeWrapper
 , nixosTests
 , pkg-config
@@ -10,7 +11,6 @@
 , pcre
 , perlPackages
 , python3
-, catch2
 # recommended dependencies
 , withHwloc ? true
 , hwloc
@@ -62,7 +62,7 @@ stdenv.mkDerivation rec {
   #
   # [1]: https://github.com/apache/trafficserver/pull/5617
   # [2]: https://github.com/apache/trafficserver/blob/3fd2c60/configure.ac#L742-L788
-  nativeBuildInputs = [ makeWrapper pkg-config file python3 ]
+  nativeBuildInputs = [ autoreconfHook makeWrapper pkg-config file python3 ]
     ++ (with perlPackages; [ perl ExtUtilsMakeMaker ])
     ++ lib.optionals stdenv.hostPlatform.isLinux [ linuxHeaders ];
 
@@ -93,10 +93,8 @@ stdenv.mkDerivation rec {
       src/traffic_via/test_traffic_via \
       src/traffic_logstats/tests \
       tools/check-unused-dependencies
-
-    substituteInPlace configure --replace '/usr/bin/file' '${file}/bin/file'
   '' + lib.optionalString stdenv.hostPlatform.isLinux ''
-    substituteInPlace configure \
+    substituteInPlace configure.ac \
       --replace '/usr/include/linux' '${linuxHeaders}/include/linux'
   '' + lib.optionalString stdenv.hostPlatform.isDarwin ''
     # 'xcrun leaks' probably requires non-free XCode
