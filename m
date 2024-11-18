From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/16] gnuradioPackages.limesdr: remove
Date: Mon, 18 Nov 2024 14:40:21 +0000
Message-ID: <356976.patch.19f71524c2f2@nixpkgs.nixlore.dev>
In-Reply-To: <356976@nixpkgs.nixlore.dev>
References: <356976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356976/commits/19f71524c2f2818b1ed7c873a5901ab39f267b9d
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cannot be used anymore by any modern GR version.
---
 .../gnuradio-modules/limesdr/default.nix      | 63 -------------------
 pkgs/top-level/gnuradio-packages.nix          |  2 -
 2 files changed, 65 deletions(-)
 delete mode 100644 pkgs/development/gnuradio-modules/limesdr/default.nix

diff --git a/pkgs/development/gnuradio-modules/limesdr/default.nix b/pkgs/development/gnuradio-modules/limesdr/default.nix
deleted file mode 100644
index 27c846c44af5..000000000000
--- a/pkgs/development/gnuradio-modules/limesdr/default.nix
+++ /dev/null
@@ -1,63 +0,0 @@
-{ lib
-, mkDerivation
-, fetchFromGitHub
-, gnuradio
-, thrift
-, cmake
-, pkg-config
-, swig3
-, python
-, logLib
-, mpir
-, boost
-, gmp
-, icu
-, limesuite
-, gnuradioAtLeast
-}:
-
-let
-  version = {
-    "3.7" = "2.0.0";
-    "3.8" = "3.0.1";
-  }.${gnuradio.versionAttr.major};
-  src = fetchFromGitHub {
-    owner = "myriadrf";
-    repo = "gr-limesdr";
-    rev = "v${version}";
-    sha256 = {
-      "3.7" = "0ldqvfwl0gil89l9s31fjf9d7ki0dk572i8vna336igfaz348ypq";
-      "3.8" = "ffs+8TU0yr6IW1xZJ/abQ1CQWGZM+zYqPRJxy3ZvM9U=";
-    }.${gnuradio.versionAttr.major};
-  };
-in mkDerivation {
-  pname = "gr-limesdr";
-  inherit version src;
-  disabled = gnuradioAtLeast "3.9";
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    swig3
-    python
-  ];
-  buildInputs = [
-    logLib
-    mpir
-    boost
-    gmp
-    icu
-    limesuite
-  ] ++ lib.optionals (gnuradio.hasFeature "gr-ctrlport") [
-    thrift
-    python.pkgs.thrift
-  ];
-
-  meta = with lib; {
-    description = "Gnuradio source and sink blocks for LimeSDR";
-    homepage = "https://wiki.myriadrf.org/Gr-limesdr_Plugin_for_GNURadio";
-    license = licenses.mit;
-    platforms = platforms.linux;
-    maintainers = [ maintainers.markuskowa ];
-  };
-}
diff --git a/pkgs/top-level/gnuradio-packages.nix b/pkgs/top-level/gnuradio-packages.nix
index 2d772e79a301..2cb25194ddb3 100644
--- a/pkgs/top-level/gnuradio-packages.nix
+++ b/pkgs/top-level/gnuradio-packages.nix
@@ -47,6 +47,4 @@ in {
 
   rds = callPackage ../development/gnuradio-modules/rds/default.nix { };
 
-  limesdr = callPackage ../development/gnuradio-modules/limesdr/default.nix { };
-
 })
