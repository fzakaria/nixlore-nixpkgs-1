From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/16] asio: 1.24.0 -> 1.36.0
Date: Fri, 06 Jun 2025 09:54:10 +0000
Message-ID: <414478.patch.ed391847a8a2@nixpkgs.nixlore.dev>
In-Reply-To: <414478@nixpkgs.nixlore.dev>
References: <414478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414478/commits/ed391847a8a2a173e516d3af6b8c0f2443baf269
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

http://asio.sourceforge.net/ redirects to https://think-async.com/Asio/
and https://think-async.com/Asio/Repository.html points to new GitHub
repository. So this should be the new upstream, not another fork.
---
 pkgs/by-name/as/asio/package.nix | 69 +++++++++++++++++++++++++-------
 pkgs/top-level/all-packages.nix  |  3 ++
 2 files changed, 57 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/as/asio/package.nix b/pkgs/by-name/as/asio/package.nix
index b03afc10624b..f328abc6690f 100644
--- a/pkgs/by-name/as/asio/package.nix
+++ b/pkgs/by-name/as/asio/package.nix
@@ -1,29 +1,68 @@
 {
   lib,
   stdenv,
-  fetchurl,
-  boost,
+  fetchFromGitHub,
+  autoreconfHook,
+  pkg-config,
   openssl,
+  boost,
+  testers,
+  asioVersion ? "1.36.0",
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "asio";
-  version = "1.24.0";
+  version = asioVersion;
 
-  src = fetchurl {
-    url = "mirror://sourceforge/asio/asio-${version}.tar.bz2";
-    hash = "sha256-iXaBLCShGGAPb88HGiBgZjCmmv5MCr7jsN6lKOaCxYU=";
+  src = fetchFromGitHub {
+    owner = "chriskohlhoff";
+    repo = "asio";
+    tag = "asio-${lib.replaceStrings [ "." ] [ "-" ] finalAttrs.version}";
+    hash =
+      {
+        # Preserve 1.32.0 because some project depends on asio/io_service.hpp
+        "1.32.0" = "sha256-PBoa4OAOOmHas9wCutjz80rWXc3zGONntb9vTQk3FNY=";
+        "1.36.0" = "sha256-BhJpE5+t0WXsuQ5CtncU0P8Kf483uFoV+OGlFLc7TpQ=";
+      }
+      .${asioVersion} or (throw "Unsupported asio version. Please use overrideAttrs directly");
   };
 
-  propagatedBuildInputs = [ boost ];
+  sourceRoot = "${finalAttrs.src.name}/asio";
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ];
+
+  # Only used for test coverage
+  checkInputs = [
+    openssl
+    boost
+  ];
+
+  configureFlags = lib.optionals finalAttrs.finalPackage.doCheck [
+    # Only used in tests, "HAVE_BOOST_COROUTINE"
+    "--enable-boost-coroutine"
 
-  buildInputs = [ openssl ];
+    # There is also the "--with-boost" flag, but
+    # after several tests, it doesn't make any difference
+    # in the output.
+  ];
+
+  enableParallelBuilding = true;
+
+  doCheck = true;
+
+  passthru.tests.pkg-config = testers.hasPkgConfigModules {
+    package = finalAttrs.finalPackage;
+    versionCheck = true;
+  };
 
-  meta = with lib; {
-    homepage = "http://asio.sourceforge.net/";
+  meta = {
+    homepage = "https://think-async.com/Asio";
     description = "Cross-platform C++ library for network and low-level I/O programming";
-    license = licenses.boost;
-    broken = stdenv.hostPlatform.isDarwin && lib.versionOlder version "1.16.1";
-    platforms = platforms.unix;
+    license = lib.licenses.boost;
+    platforms = lib.platforms.unix;
+    pkgConfigModules = [ "asio" ];
   };
-}
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b8c57614c51d..7743092dc310 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6850,6 +6850,9 @@ with pkgs;
 
   argparse-manpage = with python3Packages; toPythonApplication argparse-manpage;
 
+  asio_1_32_0 = callPackage ../by-name/as/asio/package.nix { asioVersion = "1.32.0"; };
+  asio_1_36_0 = callPackage ../by-name/as/asio/package.nix { asioVersion = "1.36.0"; };
+
   aspell = callPackage ../development/libraries/aspell { };
 
   aspellDicts = recurseIntoAttrs (callPackages ../development/libraries/aspell/dictionaries.nix { });
