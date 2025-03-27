From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qt6: 6.8.3 -> 6.9
Date: Thu, 27 Mar 2025 09:17:43 +0000
Message-ID: <393655.patch.6f095be4bda6@nixpkgs.nixlore.dev>
In-Reply-To: <393655@nixpkgs.nixlore.dev>
References: <393655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393655/commits/6f095be4bda67105d2428224f4fb4899234ce683
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-6/fetch.sh      |   2 +-
 .../libraries/qt-6/modules/qtmqtt.nix         |   4 +-
 .../libraries/qt-6/modules/qtwayland.nix      |  10 -
 .../qt-6/modules/qtwebengine/default.nix      |  29 +-
 .../modules/qtwebengine/link-pulseaudio.patch |   8 +-
 .../modules/qtwebengine/locales-path.patch    |  15 +-
 .../modules/qtwebengine/pipewire-1.4.patch    |  20 ++
 pkgs/development/libraries/qt-6/srcs.nix      | 312 +++++++++---------
 8 files changed, 193 insertions(+), 207 deletions(-)
 create mode 100644 pkgs/development/libraries/qt-6/modules/qtwebengine/pipewire-1.4.patch

diff --git a/pkgs/development/libraries/qt-6/fetch.sh b/pkgs/development/libraries/qt-6/fetch.sh
index aebbc9767e95..25f1555d2cd3 100644
--- a/pkgs/development/libraries/qt-6/fetch.sh
+++ b/pkgs/development/libraries/qt-6/fetch.sh
@@ -1 +1 @@
-WGET_ARGS=( https://download.qt.io/official_releases/qt/6.8/6.8.3/submodules/ -A '*.tar.xz' )
+WGET_ARGS=( https://download.qt.io/official_releases/qt/6.9/6.9.0/submodules/ -A '*.tar.xz' )
diff --git a/pkgs/development/libraries/qt-6/modules/qtmqtt.nix b/pkgs/development/libraries/qt-6/modules/qtmqtt.nix
index 034a13888963..3e0e5d36b628 100644
--- a/pkgs/development/libraries/qt-6/modules/qtmqtt.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtmqtt.nix
@@ -6,13 +6,13 @@
 
 qtModule rec {
   pname = "qtmqtt";
-  version = "6.8.2";
+  version = "6.9.0";
 
   src = fetchFromGitHub {
     owner = "qt";
     repo = "qtmqtt";
     tag = "v${version}";
-    hash = "sha256-SIvowzbDmoT06g6pcEbcRy7dXXx6N9jKhkuSr3Ej5P0=";
+    hash = "sha256-kBm173AJYVjAH2ZH6xTMyqEcw0GB1XkbxKc3vYriMvU=";
   };
 
   propagatedBuildInputs = [ qtbase ];
diff --git a/pkgs/development/libraries/qt-6/modules/qtwayland.nix b/pkgs/development/libraries/qt-6/modules/qtwayland.nix
index 3fb5dae671e8..2dc646b19e28 100644
--- a/pkgs/development/libraries/qt-6/modules/qtwayland.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtwayland.nix
@@ -7,7 +7,6 @@
   wayland-scanner,
   pkg-config,
   libdrm,
-  fetchpatch2,
 }:
 
 qtModule {
@@ -28,15 +27,6 @@ qtModule {
   buildInputs = [ libdrm ];
   nativeBuildInputs = [ pkg-config ];
 
-  patches = [
-    # run waylandscanner with private-code to avoid conflict with symbols from libwayland
-    # better solution for https://github.com/NixOS/nixpkgs/pull/337913
-    (fetchpatch2 {
-      url = "https://invent.kde.org/qt/qt/qtwayland/-/commit/67f121cc4c3865aa3a93cf563caa1d9da3c92695.patch";
-      hash = "sha256-uh5lecHlHCWyO1/EU5kQ00VS7eti3PEvPA2HBCL9K0k=";
-    })
-  ];
-
   meta = {
     platforms = lib.platforms.unix;
     badPlatforms = lib.platforms.darwin;
diff --git a/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix b/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
index d58cb993f912..64c8b1ae044d 100644
--- a/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
@@ -65,7 +65,6 @@
   bootstrap_cmds,
   cctools,
   xcbuild,
-  fetchpatch,
 }:
 
 qtModule {
@@ -112,32 +111,8 @@ qtModule {
     # Override locales install path so they go to QtWebEngine's $out
     ./locales-path.patch
 
-    # Fix build of vendored xnnpack on aarch64/gcc14
-    # FIXME: remove when upstream updates
-    (fetchpatch {
-      url = "https://github.com/google/XNNPACK/commit/1b11a8b0620afe8c047304273674c4c57c289755.patch";
-      stripLen = 1;
-      extraPrefix = "src/3rdparty/chromium/third_party/xnnpack/src/";
-      hash = "sha256-GUESVNR88I1K2V5xr0e09ec4j2eselMhNN06+PCcINM=";
-    })
-
-    # The latest version of Clang changed what macros it predefines on Apple
-    # targets, causing errors about predefined macros in zlib.
-    (fetchpatch {
-      url = "https://github.com/chromium/chromium/commit/2f39ac8d0a414dd65c0e1d5aae38c8f97aa06ae9.patch";
-      stripLen = 1;
-      extraPrefix = "src/3rdparty/chromium/";
-      hash = "sha256-07hWANY9JGFmqvjdOD6SFmVI6sQRRyvW+7wxGZF5GVo=";
-    })
-
-    # The latest version of Clang changed what macros it predefines on Apple
-    # targets, causing errors about predefined macros in libpng.
-    (fetchpatch {
-      url = "https://github.com/chromium/chromium/commit/66defc14abe47c0494da9faebebfa0a5b6efcf38.patch";
-      stripLen = 1;
-      extraPrefix = "src/3rdparty/chromium/";
-      hash = "sha256-FWIi1VsBZFqOoPIkPxPkcfexPkx1458rB5ldtA7T2uE=";
-    })
+    # Fix build with Pipewire 1.4
+    ./pipewire-1.4.patch
   ];
 
   postPatch =
diff --git a/pkgs/development/libraries/qt-6/modules/qtwebengine/link-pulseaudio.patch b/pkgs/development/libraries/qt-6/modules/qtwebengine/link-pulseaudio.patch
index 7ee990f45ce7..05ad2a6d5ece 100644
--- a/pkgs/development/libraries/qt-6/modules/qtwebengine/link-pulseaudio.patch
+++ b/pkgs/development/libraries/qt-6/modules/qtwebengine/link-pulseaudio.patch
@@ -1,9 +1,11 @@
+diff --git a/src/core/CMakeLists.txt b/src/core/CMakeLists.txt
+index cc992b4d2..0a01ff03a 100644
 --- a/src/core/CMakeLists.txt
 +++ b/src/core/CMakeLists.txt
-@@ -366,6 +366,7 @@ foreach(arch ${archs})
+@@ -368,6 +368,7 @@ foreach(arch ${archs})
+             devtools_skip_typecheck=false
              content_enable_legacy_ipc=true
-             enable_extensions_legacy_ipc=true
-             enable_bound_session_credentials=false
+             headless_use_policy=false
 +            link_pulseaudio=true
          )
          extend_gn_list(gnArgArg
diff --git a/pkgs/development/libraries/qt-6/modules/qtwebengine/locales-path.patch b/pkgs/development/libraries/qt-6/modules/qtwebengine/locales-path.patch
index 78f509e000da..c16365f63890 100644
--- a/pkgs/development/libraries/qt-6/modules/qtwebengine/locales-path.patch
+++ b/pkgs/development/libraries/qt-6/modules/qtwebengine/locales-path.patch
@@ -1,19 +1,18 @@
 diff --git a/src/core/api/CMakeLists.txt b/src/core/api/CMakeLists.txt
-index 9ca610d32..22cd74b29 100644
+index dbe881ecf..9ba6ceffe 100644
 --- a/src/core/api/CMakeLists.txt
 +++ b/src/core/api/CMakeLists.txt
-@@ -214,7 +214,8 @@ if(QT_FEATURE_framework)
+@@ -214,7 +214,7 @@ if(QT_FEATURE_framework)
+     )
  
  else()
+-    set(locale_install_path "${INSTALL_TRANSLATIONSDIR}/qtwebengine_locales")
++    set(locale_install_path "${INSTALL_DATADIR}/qtwebengine_locales")
      install(FILES ${localeFiles}
--        DESTINATION ${INSTALL_TRANSLATIONSDIR}/qtwebengine_locales
-+        # Nixpkgs: INSTALL_TRANSLATIONSDIR points to Qt base translations store path
-+        DESTINATION ${INSTALL_DATADIR}/qtwebengine_locales
+         DESTINATION ${locale_install_path}
          CONFIGURATIONS ${config}
-     )
-     install(FILES ${resourceFiles}
 diff --git a/src/core/web_engine_library_info.cpp b/src/core/web_engine_library_info.cpp
-index f7ab89681..5f722b222 100644
+index ef88a59b8..d63de34c8 100644
 --- a/src/core/web_engine_library_info.cpp
 +++ b/src/core/web_engine_library_info.cpp
 @@ -198,7 +198,8 @@ QString localesPath()
diff --git a/pkgs/development/libraries/qt-6/modules/qtwebengine/pipewire-1.4.patch b/pkgs/development/libraries/qt-6/modules/qtwebengine/pipewire-1.4.patch
new file mode 100644
index 000000000000..d034eee06b5f
--- /dev/null
+++ b/pkgs/development/libraries/qt-6/modules/qtwebengine/pipewire-1.4.patch
@@ -0,0 +1,20 @@
+--- a/src/3rdparty/chromium/third_party/webrtc/modules/video_capture/linux/pipewire_session.cc
++++ b/src/3rdparty/chromium/third_party/webrtc/modules/video_capture/linux/pipewire_session.cc
+@@ -87,7 +87,7 @@ PipeWireNode::PipeWireNode(PipeWireSession* session,
+       .param = OnNodeParam,
+   };
+ 
+-  pw_node_add_listener(proxy_, &node_listener_, &node_events, this);
++  pw_node_add_listener(reinterpret_cast<pw_node*>(proxy_), &node_listener_, &node_events, this);
+ }
+ 
+ // static
+@@ -119,7 +119,7 @@ void PipeWireNode::OnNodeInfo(void* data, const pw_node_info* info) {
+       uint32_t id = info->params[i].id;
+       if (id == SPA_PARAM_EnumFormat &&
+           info->params[i].flags & SPA_PARAM_INFO_READ) {
+-        pw_node_enum_params(that->proxy_, 0, id, 0, UINT32_MAX, nullptr);
++        pw_node_enum_params(reinterpret_cast<pw_node*>(that->proxy_), 0, id, 0, UINT32_MAX, nullptr);
+         break;
+       }
+     }
diff --git a/pkgs/development/libraries/qt-6/srcs.nix b/pkgs/development/libraries/qt-6/srcs.nix
index 8b4e6cb1ee34..c71e3aeb274b 100644
--- a/pkgs/development/libraries/qt-6/srcs.nix
+++ b/pkgs/development/libraries/qt-6/srcs.nix
@@ -4,315 +4,315 @@
 
 {
   qt3d = {
-    version = "6.8.3";
+    version = "6.9.0";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.3/submodules/qt3d-everywhere-src-6.8.3.tar.xz";
-      sha256 = "0qwmwyqxa5c3kmnlcvs0wpbd1xyak3l6xwapks6iajzxgzkinph9";
-      name = "qt3d-everywhere-src-6.8.3.tar.xz";
+      url = "${mirror}/official_releases/qt/6.9/6.9.0/submodules/qt3d-everywhere-src-6.9.0.tar.xz";
+      sha256 = "1hkcf6j87fpw9ss5vvcaqh3km0vv0f0m3acwvnr3fgc781nxa7aj";
+      name = "qt3d-everywhere-src-6.9.0.tar.xz";
     };
   };
   qt5compat = {
-    version = "6.8.3";
+    version = "6.9.0";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.3/submodules/qt5compat-everywhere-src-6.8.3.tar.xz";
-      sha256 = "0bmq2vd1cx4h6gpv86740pskyx8923764a27ikfj7d1lzx5wifal";
-      name = "qt5compat-everywhere-src-6.8.3.tar.xz";
+      url = "${mirror}/official_releases/qt/6.9/6.9.0/submodules/qt5compat-everywhere-src-6.9.0.tar.xz";
+      sha256 = "0qq7f4gk09jyjwj9hr5ig0jwagywsqbsymydw3xp2851scwhbgjm";
+      name = "qt5compat-everywhere-src-6.9.0.tar.xz";
     };
   };
   qtactiveqt = {
-    version = "6.8.3";
+    version = "6.9.0";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.3/submodules/qtactiveqt-everywhere-src-6.8.3.tar.xz";
-      sha256 = "13lim7mx09wrzcs1p00npwpi88ghr8vh08zc4pwy67anhjg19yh7";
-      name = "qtactiveqt-everywhere-src-6.8.3.tar.xz";
+      url = "${mirror}/official_releases/qt/6.9/6.9.0/submodules/qtactiveqt-everywhere-src-6.9.0.tar.xz";
+      sha256 = "0gl50kv1dh33jiwsfmgb1fgpkynzzh5z53024l893i0gfkc4nc93";
+      name = "qtactiveqt-everywhere-src-6.9.0.tar.xz";
     };
   };
   qtbase = {
-    version = "6.8.3";
+    version = "6.9.0";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.3/submodules/qtbase-everywhere-src-6.8.3.tar.xz";
-      sha256 = "100bkvs320s9gim4j7l6wkrl1abz1mwbmwwrscir1fq1as81n02n";
-      name = "qtbase-everywhere-src-6.8.3.tar.xz";
+      url = "${mirror}/official_releases/qt/6.9/6.9.0/submodules/qtbase-everywhere-src-6.9.0.tar.xz";
+      sha256 = "132ry38i7kzapdr23bp39sar76np44is7m059bq1m01mm0p0r061";
+      name = "qtbase-everywhere-src-6.9.0.tar.xz";
     };
   };
   qtcharts = {
-    version = "6.8.3";
+    version = "6.9.0";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.3/submodules/qtcharts-everywhere-src-6.8.3.tar.xz";
-      sha256 = "05097qxnjq8q3f3npai7yg7c4wqwhfb2c5v2pp4q2x5v91d5zail";
-      name = "qtcharts-everywhere-src-6.8.3.tar.xz";
+      url = "${mirror}/official_releases/qt/6.9/6.9.0/submodules/qtcharts-everywhere-src-6.9.0.tar.xz";
+      sha256 = "0a3z65fd54gm4w50si1makq972lj7g3yi1ys188ppr2zya3r474a";
+      name = "qtcharts-everywhere-src-6.9.0.tar.xz";
     };
   };
   qtconnectivity = {
-    version = "6.8.3";
+    version = "6.9.0";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.3/submodules/qtconnectivity-everywhere-src-6.8.3.tar.xz";
-      sha256 = "0fcv7ic6lc5lxqqfnynmmqf0ccz84y012vx1fkwpgkh86cw7cwa7";
-      name = "qtconnectivity-everywhere-src-6.8.3.tar.xz";
+      url = "${mirror}/official_releases/qt/6.9/6.9.0/submodules/qtconnectivity-everywhere-src-6.9.0.tar.xz";
+      sha256 = "16452vxd4by1snl42bbg8vk5qr71i88ngspwi8qgkfdjmj6jyh7z";
+      name = "qtconnectivity-everywhere-src-6.9.0.tar.xz";
     };
   };
   qtdatavis3d = {
-    version = "6.8.3";
+    version = "6.9.0";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.3/submodules/qtdatavis3d-everywhere-src-6.8.3.tar.xz";
-      sha256 = "06pyhn2rh20vhb3m11rbpisiylg8y0kxwq1p6hr976vimpabc8w3";
-      name = "qtdatavis3d-everywhere-src-6.8.3.tar.xz";
+      url = "${mirror}/official_releases/qt/6.9/6.9.0/submodules/qtdatavis3d-everywhere-src-6.9.0.tar.xz";
+      sha256 = "05c0kmzwiw7kgpzkh470x1zggwn7rba7qg7fza6jm4wcsl9vf31i";
+      name = "qtdatavis3d-everywhere-src-6.9.0.tar.xz";
     };
   };
   qtdeclarative = {
-    version = "6.8.3";
+    version = "6.9.0";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.3/submodules/qtdeclarative-everywhere-src-6.8.3.tar.xz";
-      sha256 = "1bxikmx0cxbsy0nwamr1lfrp44rckdp951yswyn4z2sqynwa40qz";
-      name = "qtdeclarative-everywhere-src-6.8.3.tar.xz";
+      url = "${mirror}/official_releases/qt/6.9/6.9.0/submodules/qtdeclarative-everywhere-src-6.9.0.tar.xz";
+      sha256 = "0g8dl9dnzlj4nm08pjdcr6fvnyvzxazy52gr6iki6yl422jmy5x3";
+      name = "qtdeclarative-everywhere-src-6.9.0.tar.xz";
     };
   };
   qtdoc = {
-    version = "6.8.3";
+    version = "6.9.0";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.3/submodules/qtdoc-everywhere-src-6.8.3.tar.xz";
-      sha256 = "0ngbvm7l3a7q9lmnwwr7ic5a50gmz733ws78x745wclpkr472lzm";
-      name = "qtdoc-everywhere-src-6.8.3.tar.xz";
+      url = "${mirror}/official_releases/qt/6.9/6.9.0/submodules/qtdoc-everywhere-src-6.9.0.tar.xz";
+      sha256 = "1zdr5vi313rph1hz1c5a1wyrrspifjm5xaz475xc3yic7imn6fqz";
+      name = "qtdoc-everywhere-src-6.9.0.tar.xz";
     };
   };
   qtgraphs = {
-    version = "6.8.3";
+    version = "6.9.0";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.3/submodules/qtgraphs-everywhere-src-6.8.3.tar.xz";
-      sha256 = "0x2wjv2nvwxdycjsrc89b2myh8d7ncc8gqap4llpi3yc24ib42x4";
-      name = "qtgraphs-everywhere-src-6.8.3.tar.xz";
+      url = "${mirror}/official_releases/qt/6.9/6.9.0/submodules/qtgraphs-everywhere-src-6.9.0.tar.xz";
+      sha256 = "1im0z8m50yy3p8v6rkxc7agyx061c644asjqnljjajwkq76hhnwy";
+      name = "qtgraphs-everywhere-src-6.9.0.tar.xz";
     };
   };
   qtgrpc = {
-    version = "6.8.3";
+    version = "6.9.0";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.3/submodules/qtgrpc-everywhere-src-6.8.3.tar.xz";
-      sha256 = "16w4n3jwkqmp98109dd80f8rrr1l2m7n3vhrfgr9sny4s64s8bq5";
-      name = "qtgrpc-everywhere-src-6.8.3.tar.xz";
+      url = "${mirror}/official_releases/qt/6.9/6.9.0/submodules/qtgrpc-everywhere-src-6.9.0.tar.xz";
+      sha256 = "0dxichzs2371xqzyrqgf74z18phykv23xagwz6ldkh0s31vf0mrr";
+      name = "qtgrpc-everywhere-src-6.9.0.tar.xz";
     };
   };
   qthttpserver = {
-    version = "6.8.3";
+    version = "6.9.0";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.3/submodules/qthttpserver-everywhere-src-6.8.3.tar.xz";
-      sha256 = "0razqcy5r5ikw4d09bg7nx4ad6c938r3jwa78b7z38vrv66yjavr";
-      name = "qthttpserver-everywhere-src-6.8.3.tar.xz";
+      url = "${mirror}/official_releases/qt/6.9/6.9.0/submodules/qthttpserver-everywhere-src-6.9.0.tar.xz";
+      sha256 = "0wxf29hyai0v9p7sx0r6a7lz00ps18x6mcls3330jk2c3gpwzlli";
+      name = "qthttpserver-everywhere-src-6.9.0.tar.xz";
     };
   };
   qtimageformats = {
-    version = "6.8.3";
+    version = "6.9.0";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.3/submodules/qtimageformats-everywhere-src-6.8.3.tar.xz";
-      sha256 = "1j7i7vipk5a1k6lglcrs5a9hy52czk2c61ya59kh2j2yhjczp6q4";
-      name = "qtimageformats-everywhere-src-6.8.3.tar.xz";
+      url = "${mirror}/official_releases/qt/6.9/6.9.0/submodules/qtimageformats-everywhere-src-6.9.0.tar.xz";
+      sha256 = "0vv082jfird2m7x60iz8kb6kghaj2zwsk7q7837rggsp58jccir0";
+      name = "qtimageformats-everywhere-src-6.9.0.tar.xz";
     };
   };
   qtlanguageserver = {
-    version = "6.8.3";
+    version = "6.9.0";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.3/submodules/qtlanguageserver-everywhere-src-6.8.3.tar.xz";
-      sha256 = "0sdlz1pqcs6lwxbbws3kh593sgmw8dn8drw4lwca9csm7h3j1lz4";
-      name = "qtlanguageserver-everywhere-src-6.8.3.tar.xz";
+      url = "${mirror}/official_releases/qt/6.9/6.9.0/submodules/qtlanguageserver-everywhere-src-6.9.0.tar.xz";
+      sha256 = "0bj9azip0sxmcj4girdscvgbn32givxi6w0jcdmy7vjjc41mxrpf";
+      name = "qtlanguageserver-everywhere-src-6.9.0.tar.xz";
     };
   };
   qtlocation = {
-    version = "6.8.3";
+    version = "6.9.0";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.3/submodules/qtlocation-everywhere-src-6.8.3.tar.xz";
-      sha256 = "0hzx16y96hhjf0d0l0cnjijazqhaqz2xhk00zazjdgdnlmdfj18x";
-      name = "qtlocation-everywhere-src-6.8.3.tar.xz";
+      url = "${mirror}/official_releases/qt/6.9/6.9.0/submodules/qtlocation-everywhere-src-6.9.0.tar.xz";
+      sha256 = "1537haryrrvcdj0j85wid4w4a100ngdrh4f2q2p2saxaq725m8md";
+      name = "qtlocation-everywhere-src-6.9.0.tar.xz";
     };
   };
   qtlottie = {
-    version = "6.8.3";
+    version = "6.9.0";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.3/submodules/qtlottie-everywhere-src-6.8.3.tar.xz";
-      sha256 = "091x4svjprpix6gayn9j8f4zwl8ml4l2hc8jyp29a4ks95affcnp";
-      name = "qtlottie-everywhere-src-6.8.3.tar.xz";
+      url = "${mirror}/official_releases/qt/6.9/6.9.0/submodules/qtlottie-everywhere-src-6.9.0.tar.xz";
+      sha256 = "1gps985lzrzxgarhi5ykzmc88walr25b1c9nc0k7k8l7lla1dfnl";
+      name = "qtlottie-everywhere-src-6.9.0.tar.xz";
     };
   };
   qtmultimedia = {
-    version = "6.8.3";
+    version = "6.9.0";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.3/submodules/qtmultimedia-everywhere-src-6.8.3.tar.xz";
-      sha256 = "00bbbzqlfb01qw1cggrwxsf832sfbryc9hsck0xjl5w3sw3j7s1j";
-      name = "qtmultimedia-everywhere-src-6.8.3.tar.xz";
+      url = "${mirror}/official_releases/qt/6.9/6.9.0/submodules/qtmultimedia-everywhere-src-6.9.0.tar.xz";
+      sha256 = "1351rayivxzjpfflag2jaym987b6yx19cqw0ja9f3qrx9wcknp4r";
+      name = "qtmultimedia-everywhere-src-6.9.0.tar.xz";
     };
   };
   qtnetworkauth = {
-    version = "6.8.3";
+    version = "6.9.0";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.3/submodules/qtnetworkauth-everywhere-src-6.8.3.tar.xz";
-      sha256 = "0jabxww0hgrlr8dk21az2kqpbf1p73fdvn4225gxg7as21y8pvi7";
-      name = "qtnetworkauth-everywhere-src-6.8.3.tar.xz";
+      url = "${mirror}/official_releases/qt/6.9/6.9.0/submodules/qtnetworkauth-everywhere-src-6.9.0.tar.xz";
+      sha256 = "065lzvvm9i064msk90qy5919m983n4q67k17s78n8jbx4as0iizs";
+      name = "qtnetworkauth-everywhere-src-6.9.0.tar.xz";
     };
   };
   qtpositioning = {
-    version = "6.8.3";
+    version = "6.9.0";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.3/submodules/qtpositioning-everywhere-src-6.8.3.tar.xz";
-      sha256 = "1lz9cgdd7jip5yyiwxws2maxydkf2bm8wyd2kjmmlyd7f5z9mdka";
-      name = "qtpositioning-everywhere-src-6.8.3.tar.xz";
+      url = "${mirror}/official_releases/qt/6.9/6.9.0/submodules/qtpositioning-everywhere-src-6.9.0.tar.xz";
+      sha256 = "1layc0j3d0r75yyvgp5irmvbjih1z1csn2lic9arry9bv40lq2y0";
+      name = "qtpositioning-everywhere-src-6.9.0.tar.xz";
     };
   };
   qtquick3d = {
-    version = "6.8.3";
+    version = "6.9.0";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.3/submodules/qtquick3d-everywhere-src-6.8.3.tar.xz";
-      sha256 = "1psj6vym7plw2ys5z7y23ycnqhc9s2pcns2z7b2rn6sj1rq3qj1h";
-      name = "qtquick3d-everywhere-src-6.8.3.tar.xz";
+      url = "${mirror}/official_releases/qt/6.9/6.9.0/submodules/qtquick3d-everywhere-src-6.9.0.tar.xz";
+      sha256 = "1274k4rsriyshm8mq55mk9kij2vjsaja1cabpfvambm5vj7jd5d2";
+      name = "qtquick3d-everywhere-src-6.9.0.tar.xz";
     };
   };
   qtquick3dphysics = {
-    version = "6.8.3";
+    version = "6.9.0";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.3/submodules/qtquick3dphysics-everywhere-src-6.8.3.tar.xz";
-      sha256 = "1b3z56gab6aqlbjzhnygvrinw4g7l4ipsi0lx6fbspbp60sj6qp8";
-      name = "qtquick3dphysics-everywhere-src-6.8.3.tar.xz";
+      url = "${mirror}/official_releases/qt/6.9/6.9.0/submodules/qtquick3dphysics-everywhere-src-6.9.0.tar.xz";
+      sha256 = "1816b3sxs99lrq3krjsjdr9vi9q7ayhrgqz6sz819bqzb5z2y7jz";
+      name = "qtquick3dphysics-everywhere-src-6.9.0.tar.xz";
     };
   };
   qtquickeffectmaker = {
-    version = "6.8.3";
+    version = "6.9.0";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.3/submodules/qtquickeffectmaker-everywhere-src-6.8.3.tar.xz";
-      sha256 = "01xs9nn0qfc502gvyydajzfjilv6cb5gl8djk85iwzfyl2783x6g";
-      name = "qtquickeffectmaker-everywhere-src-6.8.3.tar.xz";
+      url = "${mirror}/official_releases/qt/6.9/6.9.0/submodules/qtquickeffectmaker-everywhere-src-6.9.0.tar.xz";
+      sha256 = "1akia03g1ickp27bdqqr8r7sy7yq740wyvb895csdq9qrbj16qli";
+      name = "qtquickeffectmaker-everywhere-src-6.9.0.tar.xz";
     };
   };
   qtquicktimeline = {
-    version = "6.8.3";
+    version = "6.9.0";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.3/submodules/qtquicktimeline-everywhere-src-6.8.3.tar.xz";
-      sha256 = "1pagd2dpajhy13fzv97ra8w2xp32gbfnbzrx236x6adr9zx5gfmj";
-      name = "qtquicktimeline-everywhere-src-6.8.3.tar.xz";
+      url = "${mirror}/official_releases/qt/6.9/6.9.0/submodules/qtquicktimeline-everywhere-src-6.9.0.tar.xz";
+      sha256 = "0j76cb4db9kpcr5ascgljz3jy8jyhvnrjisk2ni1a5kk1gfjr7rk";
+      name = "qtquicktimeline-everywhere-src-6.9.0.tar.xz";
     };
   };
   qtremoteobjects = {
-    version = "6.8.3";
+    version = "6.9.0";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.3/submodules/qtremoteobjects-everywhere-src-6.8.3.tar.xz";
-      sha256 = "1bxf8hbh7rvcq0c4wby8ya59xd4ywpf7r5ql60gr20ifgjkd2h2s";
-      name = "qtremoteobjects-everywhere-src-6.8.3.tar.xz";
+      url = "${mirror}/official_releases/qt/6.9/6.9.0/submodules/qtremoteobjects-everywhere-src-6.9.0.tar.xz";
+      sha256 = "1pbhjwiygydafqd5hlcgda39dxppcmxzhn1zn0va9zbqzps14fpl";
+      name = "qtremoteobjects-everywhere-src-6.9.0.tar.xz";
     };
   };
   qtscxml = {
-    version = "6.8.3";
+    version = "6.9.0";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.3/submodules/qtscxml-everywhere-src-6.8.3.tar.xz";
-      sha256 = "0p1ggz79f7gifni728pgkf95kh5g3jxy9hf4vy1bg7r9nxm9gb6v";
-      name = "qtscxml-everywhere-src-6.8.3.tar.xz";
+      url = "${mirror}/official_releases/qt/6.9/6.9.0/submodules/qtscxml-everywhere-src-6.9.0.tar.xz";
+      sha256 = "14k8kak4670z58wg72jx75g3cwbvf2fp897ag5npfk8j3hjbafx7";
+      name = "qtscxml-everywhere-src-6.9.0.tar.xz";
     };
   };
   qtsensors = {
-    version = "6.8.3";
+    version = "6.9.0";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.3/submodules/qtsensors-everywhere-src-6.8.3.tar.xz";
-      sha256 = "1bhya4kcr1xrvnkd3s4yddnpshlqy6h3ksk0abrhk9lz3x8afwdq";
-      name = "qtsensors-everywhere-src-6.8.3.tar.xz";
+      url = "${mirror}/official_releases/qt/6.9/6.9.0/submodules/qtsensors-everywhere-src-6.9.0.tar.xz";
+      sha256 = "0rz4d2rq65rdls6q976k6p5b064307kkvy52jw1x0s57yk0kfqd4";
+      name = "qtsensors-everywhere-src-6.9.0.tar.xz";
     };
   };
   qtserialbus = {
-    version = "6.8.3";
+    version = "6.9.0";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.3/submodules/qtserialbus-everywhere-src-6.8.3.tar.xz";
-      sha256 = "17kygcfahn3js9gp3kbmyyz594jav3z7qwf5y8m7sxbjf7mhwj23";
-      name = "qtserialbus-everywhere-src-6.8.3.tar.xz";
+      url = "${mirror}/official_releases/qt/6.9/6.9.0/submodules/qtserialbus-everywhere-src-6.9.0.tar.xz";
+      sha256 = "0gsrhm2s039ym6hr5sql7xsm46xmripxb8np4wn6w9gj24s0jihd";
+      name = "qtserialbus-everywhere-src-6.9.0.tar.xz";
     };
   };
   qtserialport = {
-    version = "6.8.3";
+    version = "6.9.0";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.3/submodules/qtserialport-everywhere-src-6.8.3.tar.xz";
-      sha256 = "19azvyf728402arj3c1la9l3wkzwr2ndr3zsfb8b7jn75lws0r61";
-      name = "qtserialport-everywhere-src-6.8.3.tar.xz";
+      url = "${mirror}/official_releases/qt/6.9/6.9.0/submodules/qtserialport-everywhere-src-6.9.0.tar.xz";
+      sha256 = "0m5rhr07mq2ifysymskhnql4dw8cnll4jq2ipzxmhgkbrbsn5rzv";
+      name = "qtserialport-everywhere-src-6.9.0.tar.xz";
     };
   };
   qtshadertools = {
-    version = "6.8.3";
+    version = "6.9.0";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.3/submodules/qtshadertools-everywhere-src-6.8.3.tar.xz";
-      sha256 = "0iyggqmk56zpn92ij7dmri4lgvff6r393l5myvc89fny8azqiv7n";
-      name = "qtshadertools-everywhere-src-6.8.3.tar.xz";
+      url = "${mirror}/official_releases/qt/6.9/6.9.0/submodules/qtshadertools-everywhere-src-6.9.0.tar.xz";
+      sha256 = "1fzlsr19c9indwmr56lbhd2f7vmxnlzsfv1z2qxy5pn338l40v4i";
+      name = "qtshadertools-everywhere-src-6.9.0.tar.xz";
     };
   };
   qtspeech = {
-    version = "6.8.3";
+    version = "6.9.0";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.3/submodules/qtspeech-everywhere-src-6.8.3.tar.xz";
-      sha256 = "0jsh830fq7i65nriwqha8vq94arc8ldyx1il7p05vqckz4xkxpdh";
-      name = "qtspeech-everywhere-src-6.8.3.tar.xz";
+      url = "${mirror}/official_releases/qt/6.9/6.9.0/submodules/qtspeech-everywhere-src-6.9.0.tar.xz";
+      sha256 = "0wf971cqr6zvb6l2dax10l7kjl9qil8ssds4rsipfgblf66bd0d9";
+      name = "qtspeech-everywhere-src-6.9.0.tar.xz";
     };
   };
   qtsvg = {
-    version = "6.8.3";
+    version = "6.9.0";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.3/submodules/qtsvg-everywhere-src-6.8.3.tar.xz";
-      sha256 = "0f7lxs6hw6apb059if9zy8f3b1138d9s5fh4nm72c3zhc1j53srm";
-      name = "qtsvg-everywhere-src-6.8.3.tar.xz";
+      url = "${mirror}/official_releases/qt/6.9/6.9.0/submodules/qtsvg-everywhere-src-6.9.0.tar.xz";
+      sha256 = "1z0mj8avfab6wzha337cd1cjf3ax5w6112zmiaj5x4wm1j9rsdgc";
+      name = "qtsvg-everywhere-src-6.9.0.tar.xz";
     };
   };
   qttools = {
-    version = "6.8.3";
+    version = "6.9.0";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.3/submodules/qttools-everywhere-src-6.8.3.tar.xz";
-      sha256 = "0flbih7k8zd6pnslzp2c0z0m2lpkcdbx4hzq7lrz354b4hcy5902";
-      name = "qttools-everywhere-src-6.8.3.tar.xz";
+      url = "${mirror}/official_releases/qt/6.9/6.9.0/submodules/qttools-everywhere-src-6.9.0.tar.xz";
+      sha256 = "196955jjwrpjv43qdv6qx9yjfi1ajwjni4hs80i914rzrj4mar7s";
+      name = "qttools-everywhere-src-6.9.0.tar.xz";
     };
   };
   qttranslations = {
-    version = "6.8.3";
+    version = "6.9.0";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.3/submodules/qttranslations-everywhere-src-6.8.3.tar.xz";
-      sha256 = "0cd55wai7qxy95gm6i9fkd8vbr9wcxj7qqdk41m33znqqdwivin3";
-      name = "qttranslations-everywhere-src-6.8.3.tar.xz";
+      url = "${mirror}/official_releases/qt/6.9/6.9.0/submodules/qttranslations-everywhere-src-6.9.0.tar.xz";
+      sha256 = "0gwccq2gd07iz1z9gpzwxfxr6fb8hdwh20r4dxavriy7bzpq2m8x";
+      name = "qttranslations-everywhere-src-6.9.0.tar.xz";
     };
   };
   qtvirtualkeyboard = {
-    version = "6.8.3";
+    version = "6.9.0";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.3/submodules/qtvirtualkeyboard-everywhere-src-6.8.3.tar.xz";
-      sha256 = "07dv2did6rajc4l5b80733mm0mh2xpw8745p83n8i3gdc490c4c1";
-      name = "qtvirtualkeyboard-everywhere-src-6.8.3.tar.xz";
+      url = "${mirror}/official_releases/qt/6.9/6.9.0/submodules/qtvirtualkeyboard-everywhere-src-6.9.0.tar.xz";
+      sha256 = "09wisql4nsvz01rzrjlri9k4a83q2mi2ckx7lqpc836mppzqjm5q";
+      name = "qtvirtualkeyboard-everywhere-src-6.9.0.tar.xz";
     };
   };
   qtwayland = {
-    version = "6.8.3";
+    version = "6.9.0";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.3/submodules/qtwayland-everywhere-src-6.8.3.tar.xz";
-      sha256 = "1c4lk5qdqjrknrjniisfvbhs1ff8rxyw301ib8b904fjhxc3izi0";
-      name = "qtwayland-everywhere-src-6.8.3.tar.xz";
+      url = "${mirror}/official_releases/qt/6.9/6.9.0/submodules/qtwayland-everywhere-src-6.9.0.tar.xz";
+      sha256 = "018qr4q32w0c99vnyh433q4nym1ybv24jshf2fyh7dadn3y1cd2h";
+      name = "qtwayland-everywhere-src-6.9.0.tar.xz";
     };
   };
   qtwebchannel = {
-    version = "6.8.3";
+    version = "6.9.0";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.3/submodules/qtwebchannel-everywhere-src-6.8.3.tar.xz";
-      sha256 = "0qhjhcacgg74jya0vclmsy8j5mimiscjwlj7fnrcfzqbcnr4cw4n";
-      name = "qtwebchannel-everywhere-src-6.8.3.tar.xz";
+      url = "${mirror}/official_releases/qt/6.9/6.9.0/submodules/qtwebchannel-everywhere-src-6.9.0.tar.xz";
+      sha256 = "1vmzzb823apg67mr9za85i5jw86ipk38091kbyapsyp1vnf9ll8h";
+      name = "qtwebchannel-everywhere-src-6.9.0.tar.xz";
     };
   };
   qtwebengine = {
-    version = "6.8.3";
+    version = "6.9.0";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.3/submodules/qtwebengine-everywhere-src-6.8.3.tar.xz";
-      sha256 = "0dvkz0mjxnmpi52mdzqwiilglzrpjwjxd67rnr8ham1s5fx1jknz";
-      name = "qtwebengine-everywhere-src-6.8.3.tar.xz";
+      url = "${mirror}/official_releases/qt/6.9/6.9.0/submodules/qtwebengine-everywhere-src-6.9.0.tar.xz";
+      sha256 = "17kqi6vh1gz3qkq9i6ywzx3bfnhhja7l8a5jkmr5ivc5bv4d2crb";
+      name = "qtwebengine-everywhere-src-6.9.0.tar.xz";
     };
   };
   qtwebsockets = {
-    version = "6.8.3";
+    version = "6.9.0";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.3/submodules/qtwebsockets-everywhere-src-6.8.3.tar.xz";
-      sha256 = "04cvf019j21vgcja9j1ns0wr5mjfayk7lwk222ij4vidn70i0qzw";
-      name = "qtwebsockets-everywhere-src-6.8.3.tar.xz";
+      url = "${mirror}/official_releases/qt/6.9/6.9.0/submodules/qtwebsockets-everywhere-src-6.9.0.tar.xz";
+      sha256 = "0h29a77599653npki41hcgpmyya2mjfrvrnm92sf197kmiydsfkb";
+      name = "qtwebsockets-everywhere-src-6.9.0.tar.xz";
     };
   };
   qtwebview = {
-    version = "6.8.3";
+    version = "6.9.0";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.3/submodules/qtwebview-everywhere-src-6.8.3.tar.xz";
-      sha256 = "1lky91xnjx8izyiihix16mqp53zsld855lfvni5jb2jc0drf8iic";
-      name = "qtwebview-everywhere-src-6.8.3.tar.xz";
+      url = "${mirror}/official_releases/qt/6.9/6.9.0/submodules/qtwebview-everywhere-src-6.9.0.tar.xz";
+      sha256 = "0szdsx10vhj1ivhnqviq8qv1ji1mzhzpz22svz2c64pbih70f92v";
+      name = "qtwebview-everywhere-src-6.9.0.tar.xz";
     };
   };
 }
