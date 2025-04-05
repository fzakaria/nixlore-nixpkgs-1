From: "WeetHet" <stas.ale66@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] livekit-libwebrtc: m114 -> 125-unstable-2025-03-24
Date: Sat, 05 Apr 2025 11:30:52 +0000
Message-ID: <396301.patch.fcb15418b713@nixpkgs.nixlore.dev>
In-Reply-To: <396301@nixpkgs.nixlore.dev>
References: <396301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396301/commits/fcb15418b713fc7b159eac353179b6e90e39363a
X-GitHub-Login: WeetHet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../li/livekit-libwebrtc/gclient2nix.nix      |   6 +-
 pkgs/by-name/li/livekit-libwebrtc/package.nix |  27 ++-
 pkgs/by-name/li/livekit-libwebrtc/sources.nix | 169 ++++++++++--------
 3 files changed, 121 insertions(+), 81 deletions(-)

diff --git a/pkgs/by-name/li/livekit-libwebrtc/gclient2nix.nix b/pkgs/by-name/li/livekit-libwebrtc/gclient2nix.nix
index 5008a586ce76..0b81afcdbd28 100644
--- a/pkgs/by-name/li/livekit-libwebrtc/gclient2nix.nix
+++ b/pkgs/by-name/li/livekit-libwebrtc/gclient2nix.nix
@@ -24,14 +24,14 @@ let
 in
 buildPythonPackage {
   pname = "gclient2nix";
-  version = "0.2.0-unstable-2024-12-19";
+  version = "0.2.0-unstable-2025-04-04";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "WeetHet";
     repo = "gclient2nix";
-    rev = "bdf5ab79818595be9dcfc655bd6784cf4bcdb863";
-    hash = "sha256-KOXG8E2g30XyZGmM4ZnYPBSybBhHIjOZL8ZXRKYrkZQ=";
+    rev = "ec5fff1082cd4fff352e4c57baf9b1a7dbbcc94b";
+    hash = "sha256-BK8GUpuqFOeK5d5wKVFYCfR5f6jCrke/2xxoVlmKpRI=";
   };
 
   build-system = [
diff --git a/pkgs/by-name/li/livekit-libwebrtc/package.nix b/pkgs/by-name/li/livekit-libwebrtc/package.nix
index 6e26db659732..3c392e3b6036 100644
--- a/pkgs/by-name/li/livekit-libwebrtc/package.nix
+++ b/pkgs/by-name/li/livekit-libwebrtc/package.nix
@@ -74,7 +74,7 @@ let
 in
 stdenv.mkDerivation {
   pname = "livekit-libwebrtc";
-  version = "m114";
+  version = "125-unstable-2025-03-24";
 
   src = "${sources}/src";
 
@@ -95,20 +95,37 @@ stdenv.mkDerivation {
         url = "https://raw.githubusercontent.com/livekit/rust-sdks/b41861c7b71762d5d85b3de07ae67ffcae7c3fa2/webrtc-sys/libwebrtc/patches/add_deps.patch";
         hash = "sha256-EMNYcTcBYh51Tt96+HP43ND11qGKClfx3xIPQmIBSo0=";
       })
-      # Fixes concurrency and localization issues
+      # Fixes "error: no matching member function for call to 'emplace'"
       (fetchpatch {
-        url = "https://github.com/zed-industries/webrtc/commit/08f7a701a2eda6407670508fc2154257a3c90308.patch";
-        hash = "sha256-oWYZLwqjRSHDt92MqsxsoBSMyZKj1ubNbOXZRbPpbEw=";
+        url = "https://raw.githubusercontent.com/zed-industries/livekit-rust-sdks/refs/heads/main/webrtc-sys/libwebrtc/patches/abseil_use_optional.patch";
+        hash = "sha256-FOwlwOqgv5IEBCMogPACbXXxdNhGzpYcVfsolcwA7qU=";
+
+        extraPrefix = "third_party/";
+        stripLen = 1;
       })
       # Required for dynamically linking to ffmpeg libraries and exposing symbols
       ./0001-shared-libraries.patch
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       ./0002-disable-narrowing-const-reference.patch
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      # GCC does not support C11 _Generic in C++ mode. Fixes boringssl build with GCC
+      (fetchpatch {
+        name = "fix-gcc-c11-generic-boringssl";
+
+        url = "https://github.com/google/boringssl/commit/c70190368c7040c37c1d655f0690bcde2b109a0d.patch";
+        hash = "sha256-xkmYulDOw5Ny5LOCl7rsheZSFbSF6md2NkZ3+azjFQk=";
+        stripLen = 1;
+        extraPrefix = "third_party/boringssl/src/";
+      })
     ];
 
   postPatch =
     ''
+      substituteInPlace .gn \
+        --replace-fail "vpython3" "python3"
+
       substituteInPlace tools/generate_shim_headers/generate_shim_headers.py \
         --replace-fail "OFFICIAL_BUILD" "GOOGLE_CHROME_BUILD"
 
@@ -235,7 +252,7 @@ stdenv.mkDerivation {
       "api/task_queue:default_task_queue_factory"
       "sdk:native_api"
       "sdk:default_codec_factory_objc"
-      "pc:peerconnection"
+      "pc:peer_connection"
       "sdk:videocapture_objc"
       "sdk:mac_framework_objc"
     ];
diff --git a/pkgs/by-name/li/livekit-libwebrtc/sources.nix b/pkgs/by-name/li/livekit-libwebrtc/sources.nix
index 1a099d235ebf..014bba2f449c 100644
--- a/pkgs/by-name/li/livekit-libwebrtc/sources.nix
+++ b/pkgs/by-name/li/livekit-libwebrtc/sources.nix
@@ -1,6 +1,8 @@
 {
   fetchFromGitHub,
   fetchFromGitiles,
+  fetchgit,
+  fetchurl,
   runCommand,
   lib,
 }:
@@ -9,68 +11,69 @@ let
     "src" = fetchFromGitHub {
       owner = "webrtc-sdk";
       repo = "webrtc";
-      rev = "dac8015ce039c8658706b222746808f01968256b";
-      hash = "sha256-T5syfRzX/LfvEllVurzZPKffkciTd2inUEC2py78ZPA=";
+      rev = "7ec4c03bff7f7ce117dc9100f081d031d946d995"; # m125_release
+      hash = "sha256-LUncFGXaYVUrBdWD1Xx3MZe5GzmjJuJtDebAMb8jass=";
     };
     "src/base" = fetchFromGitiles {
       url = "https://chromium.googlesource.com/chromium/src/base";
-      rev = "fe22033c21d399a340b3f4604722463d9da25c6e";
-      hash = "sha256-iqtcXEtmCNioKRxfTCwiU/NG0xlQ1R/6GE1M6qC0XTU=";
+      rev = "738cf0c976fd3d07c5f1853f050594c5295300d8";
+      hash = "sha256-Hw0cXws+0M2UcvcnJZGkUtH28ZEDfxNl0e8ngWlAZnA=";
     };
-    "src/build" = fetchFromGitiles {
-      url = "https://chromium.googlesource.com/chromium/src/build";
-      rev = "a9d28a095c8b349f8319ee0d241a78e2c849928f";
-      hash = "sha256-5NguoLWm6v68fpyHK6SYbM6vHdaOT0quks5/SPW0XOI=";
+    "src/build" = fetchFromGitHub {
+      owner = "webrtc-sdk";
+      repo = "build";
+      rev = "6978bac6466311e4bee4c7a9fd395faa939e0fcd";
+      hash = "sha256-mPjb7/TTJ7/oatBdIRGhSsacjbyu5ZilUgyplAtji1s=";
     };
     "src/buildtools" = fetchFromGitiles {
       url = "https://chromium.googlesource.com/chromium/src/buildtools";
-      rev = "539a6f68735c631f57ae33096e9e7fc059e049cf";
-      hash = "sha256-1u4BQqXcW4Z9LPx7lMjBLK8ouKkyb576FRvB2LGwf7Q=";
+      rev = "5eb927f0a922dfacf10cfa84ee76f39dcf2a7311";
+      hash = "sha256-OS9k7sDzAVH+NU9P4ilKJavkiov/1qq1fG5AWq9kH/Y=";
     };
     "src/testing" = fetchFromGitiles {
       url = "https://chromium.googlesource.com/chromium/src/testing";
-      rev = "ee4801b4e9c2d945fff5236d8518511e6c00a29e";
-      hash = "sha256-xUfPwWVPoLxlCWHFKLWtRC1kVJgLgcvSoXPYmrseCXE=";
+      rev = "d6e731571c33f30e5dc46f54c69e6d432566e55c";
+      hash = "sha256-VisK7NDR/xDC3OM7LD9Gyo58rs1GE37i7QRYC/Kk12k=";
     };
     "src/third_party" = fetchFromGitiles {
       url = "https://chromium.googlesource.com/chromium/src/third_party";
-      rev = "4f8bf4c6885ab577c7577c4cdd11d04eaf78e9ca";
-      hash = "sha256-4ehEerUw9IvghdPPrrh+WCm/XEpVe5PjjIRbQZpIsbY=";
+      rev = "f36c4b6e56aaa94606c87fa0c3f7cbdbb5c70546";
+      hash = "sha256-TdB8qMcmXO3xgYyJkHHwn/8tVg1pFMlrNABpQQ80bOY=";
     };
-    "src/buildtools/clang_format/script" = fetchFromGitiles {
+    "src/third_party/clang-format/script" = fetchFromGitiles {
       url = "https://chromium.googlesource.com/external/github.com/llvm/llvm-project/clang/tools/clang-format";
-      rev = "f97059df7f8b205064625cdb5f97b56668a125ef";
-      hash = "sha256-IL6ReGM6+urkXfGYe1BBOv+0XgCZv5i3Lib1q9COhig=";
+      rev = "3c0acd2d4e73dd911309d9e970ba09d58bf23a62";
+      hash = "sha256-whD8isX2ZhLrFzdxHhFP1S/sZDRgyrzLFaVd7OEFqYo=";
     };
-    "src/buildtools/third_party/libc++/trunk" = fetchFromGitiles {
+    "src/third_party/libc++/src" = fetchFromGitiles {
       url = "https://chromium.googlesource.com/external/github.com/llvm/llvm-project/libcxx";
-      rev = "bff81b702ff4b7f74b1c0ed02a4bcf6c2744a90b";
-      hash = "sha256-i/FGU9F7HlGJJuwoFMV4V05pf4pvsqNxrPBN223YjZQ=";
+      rev = "e3b94d0e5b86883fd77696bf10dc33ba250ba99b";
+      hash = "sha256-ocJqlENHw19VpkFxKwHneGw3aNh56nt+/JeopxLj2M8=";
     };
-    "src/buildtools/third_party/libc++abi/trunk" = fetchFromGitiles {
+    "src/third_party/libc++abi/src" = fetchFromGitiles {
       url = "https://chromium.googlesource.com/external/github.com/llvm/llvm-project/libcxxabi";
-      rev = "307bd163607c315d46103ebe1d68aab44bf93986";
-      hash = "sha256-Zka8AHFtHA4AC/Pbzc3pVqz/k2GYZYc8CeP1IXxGBUM=";
+      rev = "932d253fedb390a08b17ec3a92469a4553934a6a";
+      hash = "sha256-qBupfCAnSNpvqcwFycQEi5v6TBAH5LdQI5YcLeQD2y8=";
     };
-    "src/buildtools/third_party/libunwind/trunk" = fetchFromGitiles {
+    "src/third_party/libunwind/src" = fetchFromGitiles {
       url = "https://chromium.googlesource.com/external/github.com/llvm/llvm-project/libunwind";
-      rev = "2795322d57001de8125cfdf18cef804acff69e35";
-      hash = "sha256-u6FMD83JBBusQuWU7Hx5HREvLIFWUA4iN4If8poaHbE=";
+      rev = "419b03c0b8f20d6da9ddcb0d661a94a97cdd7dad";
+      hash = "sha256-/4/Trextb4F9UMDVrg4uG9QZl6S0H9FiwnL+2S5+ZpE=";
     };
     "src/third_party/boringssl/src" = fetchFromGitiles {
       url = "https://boringssl.googlesource.com/boringssl";
-      rev = "6776d5cd8fcdf6c5e05bae2d655076dbeaa56103";
-      hash = "sha256-KvQhpkn1pGQ/xPbkHcGgTTvL3GGRL1TfdSPYgfNn5bU=";
+      rev = "f94f3ed3965ea033001fb9ae006084eee408b861";
+      hash = "sha256-baa6L6h1zVBHen/YFVtF+9fhYWC4ZGbMUSO8L1VNFjw=";
     };
     "src/third_party/breakpad/breakpad" = fetchFromGitiles {
       url = "https://chromium.googlesource.com/breakpad/breakpad";
-      rev = "9bf8d1ec526cec139b2d3fba148ce81ccf2cceab";
-      hash = "sha256-c3/ksp01+cmSyzaD5SF0Lnnw+t78RwZAKCJnwg1NGXU=";
+      rev = "76788faa4ef163081f82273bfca7fae8a734b971";
+      hash = "sha256-qAIXZ1jZous0Un0jVkOQ66nA2525NziV3Lbso2/+Z1Y=";
     };
     "src/third_party/catapult" = fetchFromGitiles {
       url = "https://chromium.googlesource.com/catapult";
-      rev = "cae7ec667dee9f5c012b54ee9ffee94eb7beda14";
-      hash = "sha256-vK7rlGshfzPzaEdAxlP5vQ4USR/fC3BzPCh/rn0aAf4=";
+      rev = "88367fd8c736a2601fc183920c9ffe9ac2ec32ac";
+      hash = "sha256-uqtyxO7Ge3egBsYmwcRGiV1lqm4iYVHrqYfDz7r6Byo=";
     };
     "src/third_party/ced/src" = fetchFromGitiles {
       url = "https://chromium.googlesource.com/external/github.com/google/compact_enc_det";
@@ -89,18 +92,18 @@ let
     };
     "src/third_party/depot_tools" = fetchFromGitiles {
       url = "https://chromium.googlesource.com/chromium/tools/depot_tools";
-      rev = "6e714e6dfe62110c95fafed4bdeb365a69c6a77e";
-      hash = "sha256-7jPow77ejToE55KvQ7/eO0alMdMHcypfSyPceFAbZkw=";
+      rev = "495b23b39aaba2ca3b55dd27cadc523f1cb17ee6";
+      hash = "sha256-RguGUaIpxtxrY+LksFmeNbZuitZpB6O9HJc1c4TMXeQ=";
     };
     "src/third_party/ffmpeg" = fetchFromGitiles {
       url = "https://chromium.googlesource.com/chromium/third_party/ffmpeg";
-      rev = "8d21d41d8bec5c0b266ee305d1a708dc5c23b594";
-      hash = "sha256-UjrZJBtOQiiqxtLb8x24axord3OFvyCcRcgDwiYE/jw=";
+      rev = "901248a373cbbe7af68fb92faf3be7d4f679150d";
+      hash = "sha256-6+Sc5DsPaKW68PSUS4jlpzRXjPhEN7LFQATVVL9Xhfo=";
     };
     "src/third_party/flatbuffers/src" = fetchFromGitiles {
       url = "https://chromium.googlesource.com/external/github.com/google/flatbuffers";
-      rev = "a56f9ec50e908362e20254fcef28e62a2f148d91";
-      hash = "sha256-OQ8E+i30WRz/lPJmVDiF7+TPo4gZVu2Of9loxz3tswI=";
+      rev = "bcb9ef187628fe07514e57756d05e6a6296f7dc5";
+      hash = "sha256-LecJwLDG6szZZ/UOCFD+MDqH3NKawn0sdEwgnMt8wMM=";
     };
     "src/third_party/grpc/src" = fetchFromGitiles {
       url = "https://chromium.googlesource.com/external/github.com/grpc/grpc";
@@ -109,38 +112,38 @@ let
     };
     "src/third_party/fontconfig/src" = fetchFromGitiles {
       url = "https://chromium.googlesource.com/external/fontconfig";
-      rev = "06929a556fdc39c8fe12965b69070c8df520a33e";
-      hash = "sha256-0R+FEhtGXFiQWHEPRrJqaBW1JVfCojYI4NPDvYMBhoU=";
+      rev = "14d466b30a8ab4a9d789977ed94f2c30e7209267";
+      hash = "sha256-W5WIgC6A52kY4fNkbsDEa0o+dfd97Rl5NKfgnIRpI00=";
     };
     "src/third_party/freetype/src" = fetchFromGitiles {
       url = "https://chromium.googlesource.com/chromium/src/third_party/freetype2";
-      rev = "9806414c15230d253d5219ea0dafeddb717307b1";
-      hash = "sha256-UbWtRb24U7Cv+PecVtoNG33Q1ItmkvssmW8Bh8qlFvA=";
+      rev = "b3a6a20a805366e0bc7044d1402d04c53f9c1660";
+      hash = "sha256-XBHWUw28bsCpwUXb+faE36DRdujuKiWoJ+dEmUk07s4=";
     };
     "src/third_party/harfbuzz-ng/src" = fetchFromGitiles {
       url = "https://chromium.googlesource.com/external/github.com/harfbuzz/harfbuzz";
-      rev = "2822b589bc837fae6f66233e2cf2eef0f6ce8470";
-      hash = "sha256-qwtRORl/Pu4M9EvW8MdK8onFMCw/4+57FEBjoNt4qoY=";
+      rev = "155015f4bec434ecc2f94621665844218f05ce51";
+      hash = "sha256-VAan6P8PHSq8RsGE4YbI/wCfFAhzl3nJMt0cQBYi5Ls=";
     };
     "src/third_party/google_benchmark/src" = fetchFromGitiles {
       url = "https://chromium.googlesource.com/external/github.com/google/benchmark";
-      rev = "b177433f3ee2513b1075140c723d73ab8901790f";
-      hash = "sha256-h2ryAQAuHI54Cni88L85e7Np4KATGVTRdDcmUvCNeWc=";
+      rev = "344117638c8ff7e239044fd0fa7085839fc03021";
+      hash = "sha256-gztnxui9Fe/FTieMjdvfJjWHjkImtlsHn6fM1FruyME=";
     };
     "src/third_party/gtest-parallel" = fetchFromGitiles {
       url = "https://chromium.googlesource.com/external/github.com/google/gtest-parallel";
-      rev = "f4d65b555894b301699c7c3c52906f72ea052e83";
-      hash = "sha256-dzWXJHPb8RHqxoi/gA9npwnjAsT8gg7A90g/dx8LVwQ=";
+      rev = "96f4f904922f9bf66689e749c40f314845baaac8";
+      hash = "sha256-VUuk5tBTh+aU2dxVWUF1FePWlKUJaWSiGSXk/J5zgHw=";
     };
     "src/third_party/googletest/src" = fetchFromGitiles {
       url = "https://chromium.googlesource.com/external/github.com/google/googletest";
-      rev = "af29db7ec28d6df1c7f0f745186884091e602e07";
-      hash = "sha256-VYRjcM3dDY2FarviXyFMgSkXCqKfWXwtGAj2Msgm7zg=";
+      rev = "5197b1a8e6a1ef9f214f4aa537b0be17cbf91946";
+      hash = "sha256-JCIJrjN/hH6oAgvJRuv3aJA+z6Qe7yefyRbAhP5bZDc=";
     };
     "src/third_party/icu" = fetchFromGitiles {
       url = "https://chromium.googlesource.com/chromium/deps/icu";
-      rev = "d8daa943f64cd5dd2a55e9baf2e655ab4bfa5ae9";
-      hash = "sha256-47Xxb5IFbRmdO3oADjn13fm7aIYFXh2R4YVZIJAy22U=";
+      rev = "364118a1d9da24bb5b770ac3d762ac144d6da5a4";
+      hash = "sha256-frsmwYMiFixEULsE91x5+p98DvkyC0s0fNupqjoRnvg=";
     };
     "src/third_party/jsoncpp/source" = fetchFromGitiles {
       url = "https://chromium.googlesource.com/external/github.com/open-source-parsers/jsoncpp";
@@ -148,64 +151,84 @@ let
       hash = "sha256-bSLNcoYBz3QCt5VuTR056V9mU2PmBuYBa0W6hFg2m8Q=";
     };
     "src/third_party/libFuzzer/src" = fetchFromGitiles {
-      url = "https://chromium.googlesource.com/chromium/llvm-project/compiler-rt/lib/fuzzer";
-      rev = "debe7d2d1982e540fbd6bd78604bf001753f9e74";
-      hash = "sha256-HG3KHhKQnr4hdnUK/2QhcxRdNxh38fhU54JKKzqZaio=";
+      url = "https://chromium.googlesource.com/external/github.com/llvm/llvm-project/compiler-rt/lib/fuzzer";
+      rev = "758bd21f103a501b362b1ca46fa8fcb692eaa303";
+      hash = "sha256-T0dO+1A0r6kLFoleMkY8heu80biPntCpvA6YfqA7b+E=";
+    };
+    "src/third_party/fuzztest/src" = fetchFromGitiles {
+      url = "https://chromium.googlesource.com/external/github.com/google/fuzztest";
+      rev = "65354bf09a2479945b4683c42948695d4f2f7c07";
+      hash = "sha256-8w4yIW15VamdjevMO27NYuf+GFu5AvHSooDZH0PbS6s=";
     };
     "src/third_party/libjpeg_turbo" = fetchFromGitiles {
       url = "https://chromium.googlesource.com/chromium/deps/libjpeg_turbo";
-      rev = "aa4075f116e4312537d0d3e9dbd5e31096539f94";
-      hash = "sha256-QnXMR9qqRiYfV1sUJvKVvLQ9A022lYKbsrI9HOU9LCs=";
+      rev = "9b894306ec3b28cea46e84c32b56773a98c483da";
+      hash = "sha256-+t75ZAdOXc7Nd1/8zEQLX+enZb8upqIQuR6qzb9z7Cg=";
     };
     "src/third_party/libsrtp" = fetchFromGitiles {
       url = "https://chromium.googlesource.com/chromium/deps/libsrtp";
-      rev = "5b7c744eb8310250ccc534f3f86a2015b3887a0a";
-      hash = "sha256-pfLFh2JGk/g0ZZxBKTaYW9/PBpkCm0rtJeyNePUMTTc=";
+      rev = "7a7e64c8b5a632f55929cb3bb7d3e6fb48c3205a";
+      hash = "sha256-XOPiDAOHpWyCiXI+fi1CAie0Zaj4v14m9Kc8+jbzpUY=";
     };
     "src/third_party/dav1d/libdav1d" = fetchFromGitiles {
       url = "https://chromium.googlesource.com/external/github.com/videolan/dav1d";
-      rev = "d426d1c91075b9c552b12dd052af1cd0368f05a2";
-      hash = "sha256-FivzwqCvlY89q2znGvfNks+hje/iUFHcKPb19FyAZhM=";
+      rev = "006ca01d387ac6652825d6cce1a57b2de67dbf8d";
+      hash = "sha256-AA2bcrsW1xFspyl5TqYUJeAwKM06rWTNtXr/uMVIJmw=";
     };
     "src/third_party/libaom/source/libaom" = fetchFromGitiles {
       url = "https://aomedia.googlesource.com/aom";
-      rev = "5a0903824082f41123e8365b5b99ddb6ced8971c";
-      hash = "sha256-j8b0xM7hHNqYIeUQjf+c7LyzcfZVJx64Xqo9gIRtsYU=";
+      rev = "eefd5585a0c4c204fcf7d30065f8c2ca35c38a82";
+      hash = "sha256-0tLfbfYyCnG89DHNIoYoiitN9pFFcuX/Nymp3Q5xhBg=";
     };
     "src/third_party/perfetto" = fetchFromGitiles {
       url = "https://android.googlesource.com/platform/external/perfetto";
-      rev = "20b114cd063623e63ef1b0a31167d60081567e51";
-      hash = "sha256-6BpUd+BplRR/0eUIYz5SehzrpNHPfUm2Qv6U1+Mxy8g=";
+      rev = "0e424063dbfd4e7400aa3b77b5c00b84893aee7b";
+      hash = "sha256-fS0P/0Bqn9EreCPRC65Lw7/zcpMquo7RDf6dmbMDa74=";
+    };
+    "src/third_party/protobuf-javascript/src" = fetchFromGitiles {
+      url = "https://chromium.googlesource.com/external/github.com/protocolbuffers/protobuf-javascript";
+      rev = "e34549db516f8712f678fcd4bc411613b5cc5295";
+      hash = "sha256-TmP6xftUVTD7yML7UEM/DB8bcsL5RFlKPyCpcboD86U=";
     };
     "src/third_party/libvpx/source/libvpx" = fetchFromGitiles {
       url = "https://chromium.googlesource.com/webm/libvpx";
-      rev = "7aaffe2df4c9426ab204a272ca5ca52286ca86d4";
-      hash = "sha256-Uis24FzUtM38ktPG/wDJLiHZYmpmYFGbuQ/SWnmZJSA=";
+      rev = "8762f5efb2917765316a198e6713f0bc93b07c9b";
+      hash = "sha256-JbeUgX8Dx8GkQ79ElZHK8gYI3/4o6NrTV+HpblwLvIE=";
     };
     "src/third_party/libyuv" = fetchFromGitiles {
       url = "https://chromium.googlesource.com/libyuv/libyuv";
-      rev = "77c2121f7e6b8e694d6e908bbbe9be24214097da";
-      hash = "sha256-LLmTW05GxoXgNkLRHp3e6gb7glMgJo1moc6lPLVHk6w=";
+      rev = "a6a2ec654b1be1166b376476a7555c89eca0c275";
+      hash = "sha256-hD5B9fPNwf8M98iS/PYeUJgJxtBvvf2BrrlnBNYXSg0=";
     };
     "src/third_party/lss" = fetchFromGitiles {
       url = "https://chromium.googlesource.com/linux-syscall-support";
       rev = "ce877209e11aa69dcfffbd53ef90ea1d07136521";
       hash = "sha256-hE8uZf9Fst66qJkoVYChiB8G41ie+k9M4X0W+5JUSdw=";
     };
+    "src/third_party/instrumented_libs" = fetchFromGitiles {
+      url = "https://chromium.googlesource.com/chromium/third_party/instrumented_libraries";
+      rev = "0172d67d98df2d30bd2241959d0e9569ada25abe";
+      hash = "sha256-SGEB74fK9e0WWT77ZNISE9fVlXGGPvZMBUsQ3XD+DsA=";
+    };
     "src/third_party/nasm" = fetchFromGitiles {
       url = "https://chromium.googlesource.com/chromium/deps/nasm";
-      rev = "7fc833e889d1afda72c06220e5bed8fb43b2e5ce";
-      hash = "sha256-L+b3X3vsfpY6FSlIK/AHhxhmq2cXd50vND6uT6yn8Qs=";
+      rev = "f477acb1049f5e043904b87b825c5915084a9a29";
+      hash = "sha256-SiRXHsUlWXtH6dbDjDjqNAm105ibEB3jOfNtQAM4CaY=";
     };
     "src/third_party/openh264/src" = fetchFromGitiles {
       url = "https://chromium.googlesource.com/external/github.com/cisco/openh264";
       rev = "09a4f3ec842a8932341b195c5b01e141c8a16eb7";
       hash = "sha256-J7Eqe2QevZh1xfap19W8AVCcwfRu7ztknnbKFJUAH1c=";
     };
+    "src/third_party/re2/src" = fetchFromGitiles {
+      url = "https://chromium.googlesource.com/external/github.com/google/re2";
+      rev = "b84e3ff189980a33d4a0c6fa1201aa0b3b8bab4a";
+      hash = "sha256-FA9wAZwqLx7oCPf+qeqZ7hhpJ9J2DSMXZAWllHIX/qY=";
+    };
     "src/tools" = fetchFromGitiles {
       url = "https://chromium.googlesource.com/chromium/src/tools";
-      rev = "bafae7909cbbcd277d29c0da0809001a8d6f4a14";
-      hash = "sha256-MK5M9RrX+cX4S7vsMgNVQ2YkNbEuvizKueuc1mA5jyU=";
+      rev = "0d6482e40fe26f738a0acf6ebb0f797358538b48";
+      hash = "sha256-19oGSveaPv8X+/hsevUe4fFtLASC3HfPtbnw3TWpYQk=";
     };
   };
   namedSourceDerivations = builtins.mapAttrs (
