From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qt6: 6.8.2 -> 6.8.3
Date: Thu, 27 Mar 2025 11:44:57 +0000
Message-ID: <393695.patch.8816db8f26dd@nixpkgs.nixlore.dev>
In-Reply-To: <393695@nixpkgs.nixlore.dev>
References: <393695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393695/commits/8816db8f26dd39f4615c8ed04d95be889dc23056
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e313574366549402067b6ccc1ccde4baa420117d)
---
 pkgs/development/libraries/qt-6/fetch.sh      |   2 +-
 .../libraries/qt-6/modules/qtbase/default.nix |  14 -
 .../qt-6/modules/qtbase/no-sbom.patch         |  16 +-
 .../modules/qtwebengine/locales-path.patch    |  17 +-
 pkgs/development/libraries/qt-6/srcs.nix      | 312 +++++++++---------
 5 files changed, 174 insertions(+), 187 deletions(-)

diff --git a/pkgs/development/libraries/qt-6/fetch.sh b/pkgs/development/libraries/qt-6/fetch.sh
index 63c0d3b385ae..aebbc9767e95 100644
--- a/pkgs/development/libraries/qt-6/fetch.sh
+++ b/pkgs/development/libraries/qt-6/fetch.sh
@@ -1 +1 @@
-WGET_ARGS=( https://download.qt.io/official_releases/qt/6.8/6.8.2/submodules/ -A '*.tar.xz' )
+WGET_ARGS=( https://download.qt.io/official_releases/qt/6.8/6.8.3/submodules/ -A '*.tar.xz' )
diff --git a/pkgs/development/libraries/qt-6/modules/qtbase/default.nix b/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
index e22f49415b97..3fd931efcc79 100644
--- a/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
@@ -230,20 +230,6 @@ stdenv.mkDerivation rec {
     ./qmlimportscanner-import-path.patch
     # don't pass qtbase's QML directory to qmlimportscanner if it's empty
     ./skip-missing-qml-directory.patch
-
-    # FIXME: 6.8.3 backports recommended by KDE
-    (fetchpatch {
-      url = "https://invent.kde.org/qt/qt/qtbase/-/commit/12d4bf1ab52748cb84894f50d437064b439e0b7d.patch";
-      hash = "sha256-HBwmQyAyaJh+in50Kd+mMa/6t+GZC3UmQWSe7Ugvn2Y=";
-    })
-    (fetchpatch {
-      url = "https://invent.kde.org/qt/qt/qtbase/-/commit/2ef615228bba9a8eb282437bfb7472f925610e89.patch";
-      hash = "sha256-pkKA7o7er9n5mu8EfJsjs8NeEq/SlKpEoRZwsDor1+c=";
-    })
-    (fetchpatch {
-      url = "https://invent.kde.org/qt/qt/qtbase/-/commit/a43c7e58046604796aa69974ea1c5d3e2648c755.patch";
-      hash = "sha256-4KJn7RTpSi8IFUElt3LEoMsuJmkYSf+bp2/Jmf42Ygs=";
-    })
   ];
 
   postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
diff --git a/pkgs/development/libraries/qt-6/modules/qtbase/no-sbom.patch b/pkgs/development/libraries/qt-6/modules/qtbase/no-sbom.patch
index f0822bac3ced..d26bf4267c13 100644
--- a/pkgs/development/libraries/qt-6/modules/qtbase/no-sbom.patch
+++ b/pkgs/development/libraries/qt-6/modules/qtbase/no-sbom.patch
@@ -1,11 +1,13 @@
---- a/cmake/QtBuildOptionsHelpers.cmake
-+++ b/cmake/QtBuildOptionsHelpers.cmake
-@@ -345,7 +345,7 @@ macro(qt_internal_setup_sbom)
-     qt_internal_compute_sbom_default(_qt_generate_sbom_default)
+diff --git a/cmake/QtPublicSbomHelpers.cmake b/cmake/QtPublicSbomHelpers.cmake
+index 3767fb4ff26..b642ea3e4b6 100644
+--- a/cmake/QtPublicSbomHelpers.cmake
++++ b/cmake/QtPublicSbomHelpers.cmake
+@@ -369,7 +369,7 @@ function(_qt_internal_setup_sbom)
+     endif()
  
      option(QT_GENERATE_SBOM "Generate SBOM documents in SPDX v2.3 tag:value format."
--        "${_qt_generate_sbom_default}")
+-        "${default_value}")
 +        OFF)
  
-     option(QT_SBOM_GENERATE_JSON
-         "Generate SBOM documents in SPDX v2.3 JSON format if dependencies are available" ON)
+     string(CONCAT help_string
+         "Generate SBOM documents in SPDX v2.3 JSON format if required python dependency "
diff --git a/pkgs/development/libraries/qt-6/modules/qtwebengine/locales-path.patch b/pkgs/development/libraries/qt-6/modules/qtwebengine/locales-path.patch
index e2bf74980878..78f509e000da 100644
--- a/pkgs/development/libraries/qt-6/modules/qtwebengine/locales-path.patch
+++ b/pkgs/development/libraries/qt-6/modules/qtwebengine/locales-path.patch
@@ -1,6 +1,8 @@
+diff --git a/src/core/api/CMakeLists.txt b/src/core/api/CMakeLists.txt
+index 9ca610d32..22cd74b29 100644
 --- a/src/core/api/CMakeLists.txt
 +++ b/src/core/api/CMakeLists.txt
-@@ -190,7 +190,8 @@ if(QT_FEATURE_framework)
+@@ -214,7 +214,8 @@ if(QT_FEATURE_framework)
  
  else()
      install(FILES ${localeFiles}
@@ -11,19 +13,16 @@
      )
      install(FILES ${resourceFiles}
 diff --git a/src/core/web_engine_library_info.cpp b/src/core/web_engine_library_info.cpp
-index c03c9a3b2..430fdfab2 100644
+index f7ab89681..5f722b222 100644
 --- a/src/core/web_engine_library_info.cpp
 +++ b/src/core/web_engine_library_info.cpp
-@@ -203,7 +203,8 @@ QString localesPath()
+@@ -198,7 +198,8 @@ QString localesPath()
              candidatePaths << getResourcesPath(frameworkBundle()) % QDir::separator()
-                             % QLatin1String("qtwebengine_locales");
+                             % "qtwebengine_locales"_L1;
  #endif
 -            candidatePaths << QLibraryInfo::path(QLibraryInfo::TranslationsPath) % QDir::separator()
 +            // Nixpkgs: match the changes made in CMakeLists.txt
 +            candidatePaths << QLibraryInfo::path(QLibraryInfo::DataPath) % QDir::separator()
-                             % QLatin1String("qtwebengine_locales");
+                             % "qtwebengine_locales"_L1;
              candidatePaths << fallbackDir();
-         }
--- 
-2.42.0
-
+         } else {
diff --git a/pkgs/development/libraries/qt-6/srcs.nix b/pkgs/development/libraries/qt-6/srcs.nix
index 0f7136eb15d2..8b4e6cb1ee34 100644
--- a/pkgs/development/libraries/qt-6/srcs.nix
+++ b/pkgs/development/libraries/qt-6/srcs.nix
@@ -4,315 +4,315 @@
 
 {
   qt3d = {
-    version = "6.8.2";
+    version = "6.8.3";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.2/submodules/qt3d-everywhere-src-6.8.2.tar.xz";
-      sha256 = "0i4cgcvhngq716009r4yjn1ma67vpr4cj2ks13yxba4iy1966yjp";
-      name = "qt3d-everywhere-src-6.8.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.8/6.8.3/submodules/qt3d-everywhere-src-6.8.3.tar.xz";
+      sha256 = "0qwmwyqxa5c3kmnlcvs0wpbd1xyak3l6xwapks6iajzxgzkinph9";
+      name = "qt3d-everywhere-src-6.8.3.tar.xz";
     };
   };
   qt5compat = {
-    version = "6.8.2";
+    version = "6.8.3";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.2/submodules/qt5compat-everywhere-src-6.8.2.tar.xz";
-      sha256 = "05jk959ykc96gp1chszr5pmv916nzd8g5gk6qbfy427cjny58cdm";
-      name = "qt5compat-everywhere-src-6.8.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.8/6.8.3/submodules/qt5compat-everywhere-src-6.8.3.tar.xz";
+      sha256 = "0bmq2vd1cx4h6gpv86740pskyx8923764a27ikfj7d1lzx5wifal";
+      name = "qt5compat-everywhere-src-6.8.3.tar.xz";
     };
   };
   qtactiveqt = {
-    version = "6.8.2";
+    version = "6.8.3";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.2/submodules/qtactiveqt-everywhere-src-6.8.2.tar.xz";
-      sha256 = "09dr5jr1qavy9795jzrf9my9ffcwf4n4arkjb5jkk1m1274nvhil";
-      name = "qtactiveqt-everywhere-src-6.8.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.8/6.8.3/submodules/qtactiveqt-everywhere-src-6.8.3.tar.xz";
+      sha256 = "13lim7mx09wrzcs1p00npwpi88ghr8vh08zc4pwy67anhjg19yh7";
+      name = "qtactiveqt-everywhere-src-6.8.3.tar.xz";
     };
   };
   qtbase = {
-    version = "6.8.2";
+    version = "6.8.3";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.2/submodules/qtbase-everywhere-src-6.8.2.tar.xz";
-      sha256 = "01gy1p8zvxq8771x6iqkrc7s3kzdddgf1i7xj656w7j1dp746801";
-      name = "qtbase-everywhere-src-6.8.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.8/6.8.3/submodules/qtbase-everywhere-src-6.8.3.tar.xz";
+      sha256 = "100bkvs320s9gim4j7l6wkrl1abz1mwbmwwrscir1fq1as81n02n";
+      name = "qtbase-everywhere-src-6.8.3.tar.xz";
     };
   };
   qtcharts = {
-    version = "6.8.2";
+    version = "6.8.3";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.2/submodules/qtcharts-everywhere-src-6.8.2.tar.xz";
-      sha256 = "0py56kxmp766jp4vxxn91nclhg7sjgwzc3b1xa62yysx3bd88z7c";
-      name = "qtcharts-everywhere-src-6.8.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.8/6.8.3/submodules/qtcharts-everywhere-src-6.8.3.tar.xz";
+      sha256 = "05097qxnjq8q3f3npai7yg7c4wqwhfb2c5v2pp4q2x5v91d5zail";
+      name = "qtcharts-everywhere-src-6.8.3.tar.xz";
     };
   };
   qtconnectivity = {
-    version = "6.8.2";
+    version = "6.8.3";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.2/submodules/qtconnectivity-everywhere-src-6.8.2.tar.xz";
-      sha256 = "0al1a86q0cd1xrs1f7wsk3cjq74yvrvw3wk4c3ynkhsa107145z6";
-      name = "qtconnectivity-everywhere-src-6.8.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.8/6.8.3/submodules/qtconnectivity-everywhere-src-6.8.3.tar.xz";
+      sha256 = "0fcv7ic6lc5lxqqfnynmmqf0ccz84y012vx1fkwpgkh86cw7cwa7";
+      name = "qtconnectivity-everywhere-src-6.8.3.tar.xz";
     };
   };
   qtdatavis3d = {
-    version = "6.8.2";
+    version = "6.8.3";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.2/submodules/qtdatavis3d-everywhere-src-6.8.2.tar.xz";
-      sha256 = "09hyqnaqsc0li5sp8s9y3r945pmz1y9a8r4q5hy9hvszmx0r58nd";
-      name = "qtdatavis3d-everywhere-src-6.8.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.8/6.8.3/submodules/qtdatavis3d-everywhere-src-6.8.3.tar.xz";
+      sha256 = "06pyhn2rh20vhb3m11rbpisiylg8y0kxwq1p6hr976vimpabc8w3";
+      name = "qtdatavis3d-everywhere-src-6.8.3.tar.xz";
     };
   };
   qtdeclarative = {
-    version = "6.8.2";
+    version = "6.8.3";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.2/submodules/qtdeclarative-everywhere-src-6.8.2.tar.xz";
-      sha256 = "0mkd6hqvg21dg63022iq1b6sskp2s5wfchsifc4mkdcbvim8fk8l";
-      name = "qtdeclarative-everywhere-src-6.8.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.8/6.8.3/submodules/qtdeclarative-everywhere-src-6.8.3.tar.xz";
+      sha256 = "1bxikmx0cxbsy0nwamr1lfrp44rckdp951yswyn4z2sqynwa40qz";
+      name = "qtdeclarative-everywhere-src-6.8.3.tar.xz";
     };
   };
   qtdoc = {
-    version = "6.8.2";
+    version = "6.8.3";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.2/submodules/qtdoc-everywhere-src-6.8.2.tar.xz";
-      sha256 = "1iaxangaskc8v0mwqxn27pq1k4wjlq6d2ixja8qfsl69ql25pkmk";
-      name = "qtdoc-everywhere-src-6.8.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.8/6.8.3/submodules/qtdoc-everywhere-src-6.8.3.tar.xz";
+      sha256 = "0ngbvm7l3a7q9lmnwwr7ic5a50gmz733ws78x745wclpkr472lzm";
+      name = "qtdoc-everywhere-src-6.8.3.tar.xz";
     };
   };
   qtgraphs = {
-    version = "6.8.2";
+    version = "6.8.3";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.2/submodules/qtgraphs-everywhere-src-6.8.2.tar.xz";
-      sha256 = "1m267jp6xns7aipxkk13s2k64h33mfslp5h5j1zgsvrg92is9iq5";
-      name = "qtgraphs-everywhere-src-6.8.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.8/6.8.3/submodules/qtgraphs-everywhere-src-6.8.3.tar.xz";
+      sha256 = "0x2wjv2nvwxdycjsrc89b2myh8d7ncc8gqap4llpi3yc24ib42x4";
+      name = "qtgraphs-everywhere-src-6.8.3.tar.xz";
     };
   };
   qtgrpc = {
-    version = "6.8.2";
+    version = "6.8.3";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.2/submodules/qtgrpc-everywhere-src-6.8.2.tar.xz";
-      sha256 = "1nrnd6y5ip1yv6k15qq183ghcgacfdfhngk03jm2840qv86z2rcc";
-      name = "qtgrpc-everywhere-src-6.8.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.8/6.8.3/submodules/qtgrpc-everywhere-src-6.8.3.tar.xz";
+      sha256 = "16w4n3jwkqmp98109dd80f8rrr1l2m7n3vhrfgr9sny4s64s8bq5";
+      name = "qtgrpc-everywhere-src-6.8.3.tar.xz";
     };
   };
   qthttpserver = {
-    version = "6.8.2";
+    version = "6.8.3";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.2/submodules/qthttpserver-everywhere-src-6.8.2.tar.xz";
-      sha256 = "14h6j3cf36lylb01drpbzmbm7nyq4vgc3bgp64436nws0k0ig59d";
-      name = "qthttpserver-everywhere-src-6.8.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.8/6.8.3/submodules/qthttpserver-everywhere-src-6.8.3.tar.xz";
+      sha256 = "0razqcy5r5ikw4d09bg7nx4ad6c938r3jwa78b7z38vrv66yjavr";
+      name = "qthttpserver-everywhere-src-6.8.3.tar.xz";
     };
   };
   qtimageformats = {
-    version = "6.8.2";
+    version = "6.8.3";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.2/submodules/qtimageformats-everywhere-src-6.8.2.tar.xz";
-      sha256 = "1qf88gjff2bdb51ijdpjzf1l7w00prqb29wjqapa1f078ywbp8fj";
-      name = "qtimageformats-everywhere-src-6.8.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.8/6.8.3/submodules/qtimageformats-everywhere-src-6.8.3.tar.xz";
+      sha256 = "1j7i7vipk5a1k6lglcrs5a9hy52czk2c61ya59kh2j2yhjczp6q4";
+      name = "qtimageformats-everywhere-src-6.8.3.tar.xz";
     };
   };
   qtlanguageserver = {
-    version = "6.8.2";
+    version = "6.8.3";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.2/submodules/qtlanguageserver-everywhere-src-6.8.2.tar.xz";
-      sha256 = "1yw54x6g291z88ib7g0ydz9y5940vr71xh28fmvhhk1k2nn79swy";
-      name = "qtlanguageserver-everywhere-src-6.8.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.8/6.8.3/submodules/qtlanguageserver-everywhere-src-6.8.3.tar.xz";
+      sha256 = "0sdlz1pqcs6lwxbbws3kh593sgmw8dn8drw4lwca9csm7h3j1lz4";
+      name = "qtlanguageserver-everywhere-src-6.8.3.tar.xz";
     };
   };
   qtlocation = {
-    version = "6.8.2";
+    version = "6.8.3";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.2/submodules/qtlocation-everywhere-src-6.8.2.tar.xz";
-      sha256 = "068pgnds6hgmj6lmxwlapc9nx69cz2bzndgksvm051kb875hnjck";
-      name = "qtlocation-everywhere-src-6.8.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.8/6.8.3/submodules/qtlocation-everywhere-src-6.8.3.tar.xz";
+      sha256 = "0hzx16y96hhjf0d0l0cnjijazqhaqz2xhk00zazjdgdnlmdfj18x";
+      name = "qtlocation-everywhere-src-6.8.3.tar.xz";
     };
   };
   qtlottie = {
-    version = "6.8.2";
+    version = "6.8.3";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.2/submodules/qtlottie-everywhere-src-6.8.2.tar.xz";
-      sha256 = "085yiqihp54m94nw2r82dfnjpf5kvr43bywhr02xv4q31nr3xm2y";
-      name = "qtlottie-everywhere-src-6.8.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.8/6.8.3/submodules/qtlottie-everywhere-src-6.8.3.tar.xz";
+      sha256 = "091x4svjprpix6gayn9j8f4zwl8ml4l2hc8jyp29a4ks95affcnp";
+      name = "qtlottie-everywhere-src-6.8.3.tar.xz";
     };
   };
   qtmultimedia = {
-    version = "6.8.2";
+    version = "6.8.3";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.2/submodules/qtmultimedia-everywhere-src-6.8.2.tar.xz";
-      sha256 = "0s8mxd7pwm9v8x5qa3h6124w91k0zjbbah6h9b68n5bvq3yn3x9l";
-      name = "qtmultimedia-everywhere-src-6.8.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.8/6.8.3/submodules/qtmultimedia-everywhere-src-6.8.3.tar.xz";
+      sha256 = "00bbbzqlfb01qw1cggrwxsf832sfbryc9hsck0xjl5w3sw3j7s1j";
+      name = "qtmultimedia-everywhere-src-6.8.3.tar.xz";
     };
   };
   qtnetworkauth = {
-    version = "6.8.2";
+    version = "6.8.3";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.2/submodules/qtnetworkauth-everywhere-src-6.8.2.tar.xz";
-      sha256 = "1mxlam2fzh8arfq7iypsvlk4h2pbj41f5a7ibakap1zc4ysv95fl";
-      name = "qtnetworkauth-everywhere-src-6.8.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.8/6.8.3/submodules/qtnetworkauth-everywhere-src-6.8.3.tar.xz";
+      sha256 = "0jabxww0hgrlr8dk21az2kqpbf1p73fdvn4225gxg7as21y8pvi7";
+      name = "qtnetworkauth-everywhere-src-6.8.3.tar.xz";
     };
   };
   qtpositioning = {
-    version = "6.8.2";
+    version = "6.8.3";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.2/submodules/qtpositioning-everywhere-src-6.8.2.tar.xz";
-      sha256 = "1rdqbp4yxzyd3c77bf4y9klvbvv1pimg4zqmw6kncr4k9r7ncc6z";
-      name = "qtpositioning-everywhere-src-6.8.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.8/6.8.3/submodules/qtpositioning-everywhere-src-6.8.3.tar.xz";
+      sha256 = "1lz9cgdd7jip5yyiwxws2maxydkf2bm8wyd2kjmmlyd7f5z9mdka";
+      name = "qtpositioning-everywhere-src-6.8.3.tar.xz";
     };
   };
   qtquick3d = {
-    version = "6.8.2";
+    version = "6.8.3";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.2/submodules/qtquick3d-everywhere-src-6.8.2.tar.xz";
-      sha256 = "0v8bkx51b6lhaknrdsfj1k127vccn24snmkpzfxcdcf5p36fnk08";
-      name = "qtquick3d-everywhere-src-6.8.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.8/6.8.3/submodules/qtquick3d-everywhere-src-6.8.3.tar.xz";
+      sha256 = "1psj6vym7plw2ys5z7y23ycnqhc9s2pcns2z7b2rn6sj1rq3qj1h";
+      name = "qtquick3d-everywhere-src-6.8.3.tar.xz";
     };
   };
   qtquick3dphysics = {
-    version = "6.8.2";
+    version = "6.8.3";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.2/submodules/qtquick3dphysics-everywhere-src-6.8.2.tar.xz";
-      sha256 = "0gvrp9060k6d7jmjj0hialhigpv0c0c42szijsbs56bn98njc66z";
-      name = "qtquick3dphysics-everywhere-src-6.8.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.8/6.8.3/submodules/qtquick3dphysics-everywhere-src-6.8.3.tar.xz";
+      sha256 = "1b3z56gab6aqlbjzhnygvrinw4g7l4ipsi0lx6fbspbp60sj6qp8";
+      name = "qtquick3dphysics-everywhere-src-6.8.3.tar.xz";
     };
   };
   qtquickeffectmaker = {
-    version = "6.8.2";
+    version = "6.8.3";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.2/submodules/qtquickeffectmaker-everywhere-src-6.8.2.tar.xz";
-      sha256 = "0z301rr7svga92ncbfdfsjpmxq85n6vd92s3vkgica0pjdc3rksg";
-      name = "qtquickeffectmaker-everywhere-src-6.8.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.8/6.8.3/submodules/qtquickeffectmaker-everywhere-src-6.8.3.tar.xz";
+      sha256 = "01xs9nn0qfc502gvyydajzfjilv6cb5gl8djk85iwzfyl2783x6g";
+      name = "qtquickeffectmaker-everywhere-src-6.8.3.tar.xz";
     };
   };
   qtquicktimeline = {
-    version = "6.8.2";
+    version = "6.8.3";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.2/submodules/qtquicktimeline-everywhere-src-6.8.2.tar.xz";
-      sha256 = "1ahspk05h676j8vlf2kgpc25mb9bc3p8m9iicxzkvfzsv7pbqgf3";
-      name = "qtquicktimeline-everywhere-src-6.8.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.8/6.8.3/submodules/qtquicktimeline-everywhere-src-6.8.3.tar.xz";
+      sha256 = "1pagd2dpajhy13fzv97ra8w2xp32gbfnbzrx236x6adr9zx5gfmj";
+      name = "qtquicktimeline-everywhere-src-6.8.3.tar.xz";
     };
   };
   qtremoteobjects = {
-    version = "6.8.2";
+    version = "6.8.3";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.2/submodules/qtremoteobjects-everywhere-src-6.8.2.tar.xz";
-      sha256 = "0adnbqdppawy4k8j5d87h59v9mdfhdrj4yfbhy0vy2qvw7nx6anh";
-      name = "qtremoteobjects-everywhere-src-6.8.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.8/6.8.3/submodules/qtremoteobjects-everywhere-src-6.8.3.tar.xz";
+      sha256 = "1bxf8hbh7rvcq0c4wby8ya59xd4ywpf7r5ql60gr20ifgjkd2h2s";
+      name = "qtremoteobjects-everywhere-src-6.8.3.tar.xz";
     };
   };
   qtscxml = {
-    version = "6.8.2";
+    version = "6.8.3";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.2/submodules/qtscxml-everywhere-src-6.8.2.tar.xz";
-      sha256 = "14x1iv7wdaifly06dh5w0iqa46va0hikg1c4rh0yj0a0l88llg38";
-      name = "qtscxml-everywhere-src-6.8.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.8/6.8.3/submodules/qtscxml-everywhere-src-6.8.3.tar.xz";
+      sha256 = "0p1ggz79f7gifni728pgkf95kh5g3jxy9hf4vy1bg7r9nxm9gb6v";
+      name = "qtscxml-everywhere-src-6.8.3.tar.xz";
     };
   };
   qtsensors = {
-    version = "6.8.2";
+    version = "6.8.3";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.2/submodules/qtsensors-everywhere-src-6.8.2.tar.xz";
-      sha256 = "1jplvcnpp7xc8d1lpw7qzrk6pvm8lrn84r2hy7dspl0s02dpr0ca";
-      name = "qtsensors-everywhere-src-6.8.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.8/6.8.3/submodules/qtsensors-everywhere-src-6.8.3.tar.xz";
+      sha256 = "1bhya4kcr1xrvnkd3s4yddnpshlqy6h3ksk0abrhk9lz3x8afwdq";
+      name = "qtsensors-everywhere-src-6.8.3.tar.xz";
     };
   };
   qtserialbus = {
-    version = "6.8.2";
+    version = "6.8.3";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.2/submodules/qtserialbus-everywhere-src-6.8.2.tar.xz";
-      sha256 = "04m1p69rbsjhngnlpdf60k0y7zyjrqvrg732vdzmhdfrsaxdc68r";
-      name = "qtserialbus-everywhere-src-6.8.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.8/6.8.3/submodules/qtserialbus-everywhere-src-6.8.3.tar.xz";
+      sha256 = "17kygcfahn3js9gp3kbmyyz594jav3z7qwf5y8m7sxbjf7mhwj23";
+      name = "qtserialbus-everywhere-src-6.8.3.tar.xz";
     };
   };
   qtserialport = {
-    version = "6.8.2";
+    version = "6.8.3";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.2/submodules/qtserialport-everywhere-src-6.8.2.tar.xz";
-      sha256 = "1rrv3snfc5r08q5dx37vrns1vwk6rnw1l0ldym4z32g9c4iy05zd";
-      name = "qtserialport-everywhere-src-6.8.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.8/6.8.3/submodules/qtserialport-everywhere-src-6.8.3.tar.xz";
+      sha256 = "19azvyf728402arj3c1la9l3wkzwr2ndr3zsfb8b7jn75lws0r61";
+      name = "qtserialport-everywhere-src-6.8.3.tar.xz";
     };
   };
   qtshadertools = {
-    version = "6.8.2";
+    version = "6.8.3";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.2/submodules/qtshadertools-everywhere-src-6.8.2.tar.xz";
-      sha256 = "0w8qamghycprmz20n01s0di8as52v7j4qnn57bb71z45i07gkmfi";
-      name = "qtshadertools-everywhere-src-6.8.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.8/6.8.3/submodules/qtshadertools-everywhere-src-6.8.3.tar.xz";
+      sha256 = "0iyggqmk56zpn92ij7dmri4lgvff6r393l5myvc89fny8azqiv7n";
+      name = "qtshadertools-everywhere-src-6.8.3.tar.xz";
     };
   };
   qtspeech = {
-    version = "6.8.2";
+    version = "6.8.3";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.2/submodules/qtspeech-everywhere-src-6.8.2.tar.xz";
-      sha256 = "1hq2y8dwr57gcqq1zj3w42ykwmzphjh2yf1ab3s9005rdcrm56z0";
-      name = "qtspeech-everywhere-src-6.8.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.8/6.8.3/submodules/qtspeech-everywhere-src-6.8.3.tar.xz";
+      sha256 = "0jsh830fq7i65nriwqha8vq94arc8ldyx1il7p05vqckz4xkxpdh";
+      name = "qtspeech-everywhere-src-6.8.3.tar.xz";
     };
   };
   qtsvg = {
-    version = "6.8.2";
+    version = "6.8.3";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.2/submodules/qtsvg-everywhere-src-6.8.2.tar.xz";
-      sha256 = "1yn1kl5cvpnl7619r1inbmik4yg0cy87xn1irz5ijvd63kr7j9da";
-      name = "qtsvg-everywhere-src-6.8.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.8/6.8.3/submodules/qtsvg-everywhere-src-6.8.3.tar.xz";
+      sha256 = "0f7lxs6hw6apb059if9zy8f3b1138d9s5fh4nm72c3zhc1j53srm";
+      name = "qtsvg-everywhere-src-6.8.3.tar.xz";
     };
   };
   qttools = {
-    version = "6.8.2";
+    version = "6.8.3";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.2/submodules/qttools-everywhere-src-6.8.2.tar.xz";
-      sha256 = "1h6jacmzyb4qrsmk68if72avsydfk31ap4gj28v921rzsjvq2qrj";
-      name = "qttools-everywhere-src-6.8.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.8/6.8.3/submodules/qttools-everywhere-src-6.8.3.tar.xz";
+      sha256 = "0flbih7k8zd6pnslzp2c0z0m2lpkcdbx4hzq7lrz354b4hcy5902";
+      name = "qttools-everywhere-src-6.8.3.tar.xz";
     };
   };
   qttranslations = {
-    version = "6.8.2";
+    version = "6.8.3";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.2/submodules/qttranslations-everywhere-src-6.8.2.tar.xz";
-      sha256 = "1ld3sv309shkm267ab0f5f849lw8j8ll062c5iq7gz8bb256w46j";
-      name = "qttranslations-everywhere-src-6.8.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.8/6.8.3/submodules/qttranslations-everywhere-src-6.8.3.tar.xz";
+      sha256 = "0cd55wai7qxy95gm6i9fkd8vbr9wcxj7qqdk41m33znqqdwivin3";
+      name = "qttranslations-everywhere-src-6.8.3.tar.xz";
     };
   };
   qtvirtualkeyboard = {
-    version = "6.8.2";
+    version = "6.8.3";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.2/submodules/qtvirtualkeyboard-everywhere-src-6.8.2.tar.xz";
-      sha256 = "09ybfxi9fpmv7jjvqmkbg432l5ymp6my23bvr42dmdbqd4aybp1d";
-      name = "qtvirtualkeyboard-everywhere-src-6.8.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.8/6.8.3/submodules/qtvirtualkeyboard-everywhere-src-6.8.3.tar.xz";
+      sha256 = "07dv2did6rajc4l5b80733mm0mh2xpw8745p83n8i3gdc490c4c1";
+      name = "qtvirtualkeyboard-everywhere-src-6.8.3.tar.xz";
     };
   };
   qtwayland = {
-    version = "6.8.2";
+    version = "6.8.3";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.2/submodules/qtwayland-everywhere-src-6.8.2.tar.xz";
-      sha256 = "0iwnvjas5vqzi48finff72iqnl5hal48qba64kwjnpr911wiaijy";
-      name = "qtwayland-everywhere-src-6.8.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.8/6.8.3/submodules/qtwayland-everywhere-src-6.8.3.tar.xz";
+      sha256 = "1c4lk5qdqjrknrjniisfvbhs1ff8rxyw301ib8b904fjhxc3izi0";
+      name = "qtwayland-everywhere-src-6.8.3.tar.xz";
     };
   };
   qtwebchannel = {
-    version = "6.8.2";
+    version = "6.8.3";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.2/submodules/qtwebchannel-everywhere-src-6.8.2.tar.xz";
-      sha256 = "1b5pd0f3zbz4q6cygjn8fbrsbfb7rlwi4nq0f1vaaws6yi9ix7w6";
-      name = "qtwebchannel-everywhere-src-6.8.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.8/6.8.3/submodules/qtwebchannel-everywhere-src-6.8.3.tar.xz";
+      sha256 = "0qhjhcacgg74jya0vclmsy8j5mimiscjwlj7fnrcfzqbcnr4cw4n";
+      name = "qtwebchannel-everywhere-src-6.8.3.tar.xz";
     };
   };
   qtwebengine = {
-    version = "6.8.2";
+    version = "6.8.3";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.2/submodules/qtwebengine-everywhere-src-6.8.2.tar.xz";
-      sha256 = "00j8wlz6fbg4ivkc6w7dbc67835hv7w74sfrshdb75y12rzri5gz";
-      name = "qtwebengine-everywhere-src-6.8.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.8/6.8.3/submodules/qtwebengine-everywhere-src-6.8.3.tar.xz";
+      sha256 = "0dvkz0mjxnmpi52mdzqwiilglzrpjwjxd67rnr8ham1s5fx1jknz";
+      name = "qtwebengine-everywhere-src-6.8.3.tar.xz";
     };
   };
   qtwebsockets = {
-    version = "6.8.2";
+    version = "6.8.3";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.2/submodules/qtwebsockets-everywhere-src-6.8.2.tar.xz";
-      sha256 = "1glczsi3pgrhgb6v20pqm8invnfjb8415lcj74wwhiilp9igb7ci";
-      name = "qtwebsockets-everywhere-src-6.8.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.8/6.8.3/submodules/qtwebsockets-everywhere-src-6.8.3.tar.xz";
+      sha256 = "04cvf019j21vgcja9j1ns0wr5mjfayk7lwk222ij4vidn70i0qzw";
+      name = "qtwebsockets-everywhere-src-6.8.3.tar.xz";
     };
   };
   qtwebview = {
-    version = "6.8.2";
+    version = "6.8.3";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.2/submodules/qtwebview-everywhere-src-6.8.2.tar.xz";
-      sha256 = "0hyhpr3ai77pwdc69q73r1wkibdn2vn6v1pqkc8minck24kkdd46";
-      name = "qtwebview-everywhere-src-6.8.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.8/6.8.3/submodules/qtwebview-everywhere-src-6.8.3.tar.xz";
+      sha256 = "1lky91xnjx8izyiihix16mqp53zsld855lfvni5jb2jc0drf8iic";
+      name = "qtwebview-everywhere-src-6.8.3.tar.xz";
     };
   };
 }
