From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openvino: fix build with gcc 13
Date: Sat, 20 Jan 2024 04:44:44 +0000
Message-ID: <282219.patch.e222c3c9e69d@nixpkgs.nixlore.dev>
In-Reply-To: <282219@nixpkgs.nixlore.dev>
References: <282219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282219/commits/e222c3c9e69d75007e4e213c4218245ecc8f6dcb
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../openvino/0001-fix-for-gcc-13.patch        | 64 +++++++++++++++++++
 .../libraries/openvino/default.nix            | 10 +++
 2 files changed, 74 insertions(+)
 create mode 100644 pkgs/development/libraries/openvino/0001-fix-for-gcc-13.patch

diff --git a/pkgs/development/libraries/openvino/0001-fix-for-gcc-13.patch b/pkgs/development/libraries/openvino/0001-fix-for-gcc-13.patch
new file mode 100644
index 000000000000..7cff8d99a4aa
--- /dev/null
+++ b/pkgs/development/libraries/openvino/0001-fix-for-gcc-13.patch
@@ -0,0 +1,64 @@
+From 51777d4be5d94423f4c27a75869b412d8d80f35e Mon Sep 17 00:00:00 2001
+From: =?UTF-8?q?=C3=A9clairevoyant?=
+ <848000+eclairevoyant@users.noreply.github.com>
+Date: Fri, 19 Jan 2024 23:39:15 -0500
+Subject: [PATCH] fix for gcc 13
+
+---
+ src/frontends/onnx/onnx_common/src/onnx_model_validator.cpp      | 1 +
+ .../intel_gpu/include/intel_gpu/graph/serialization/helpers.hpp  | 1 +
+ src/plugins/intel_gpu/include/intel_gpu/runtime/device_info.hpp  | 1 +
+ src/plugins/intel_gpu/include/intel_gpu/runtime/memory_caps.hpp  | 1 +
+ 4 files changed, 4 insertions(+)
+
+diff --git a/src/frontends/onnx/onnx_common/src/onnx_model_validator.cpp b/src/frontends/onnx/onnx_common/src/onnx_model_validator.cpp
+index 7653518c9d..616f586e85 100644
+--- a/src/frontends/onnx/onnx_common/src/onnx_model_validator.cpp
++++ b/src/frontends/onnx/onnx_common/src/onnx_model_validator.cpp
+@@ -6,6 +6,7 @@
+ 
+ #include <algorithm>
+ #include <array>
++#include <cstdint>
+ #include <exception>
+ #include <map>
+ #include <unordered_set>
+diff --git a/src/plugins/intel_gpu/include/intel_gpu/graph/serialization/helpers.hpp b/src/plugins/intel_gpu/include/intel_gpu/graph/serialization/helpers.hpp
+index 391629baba..41ef8c56a3 100644
+--- a/src/plugins/intel_gpu/include/intel_gpu/graph/serialization/helpers.hpp
++++ b/src/plugins/intel_gpu/include/intel_gpu/graph/serialization/helpers.hpp
+@@ -3,6 +3,7 @@
+ //
+ 
+ #pragma once
++#include <cstdint>
+ #include <utility>
+ #include <type_traits>
+ 
+diff --git a/src/plugins/intel_gpu/include/intel_gpu/runtime/device_info.hpp b/src/plugins/intel_gpu/include/intel_gpu/runtime/device_info.hpp
+index 387a319cbe..e2a7b1fc0f 100644
+--- a/src/plugins/intel_gpu/include/intel_gpu/runtime/device_info.hpp
++++ b/src/plugins/intel_gpu/include/intel_gpu/runtime/device_info.hpp
+@@ -4,6 +4,7 @@
+ 
+ #pragma once
+ 
++#include <cstdint>
+ #include <string>
+ #include <vector>
+ #include <tuple>
+diff --git a/src/plugins/intel_gpu/include/intel_gpu/runtime/memory_caps.hpp b/src/plugins/intel_gpu/include/intel_gpu/runtime/memory_caps.hpp
+index 27c74a5499..5b98d57c3a 100644
+--- a/src/plugins/intel_gpu/include/intel_gpu/runtime/memory_caps.hpp
++++ b/src/plugins/intel_gpu/include/intel_gpu/runtime/memory_caps.hpp
+@@ -4,6 +4,7 @@
+ 
+ #pragma once
+ 
++#include <cstdint>
+ #include <map>
+ #include <string>
+ #include <vector>
+-- 
+2.43.0
+
diff --git a/pkgs/development/libraries/openvino/default.nix b/pkgs/development/libraries/openvino/default.nix
index 26fac012948d..82e07d9318c0 100644
--- a/pkgs/development/libraries/openvino/default.nix
+++ b/pkgs/development/libraries/openvino/default.nix
@@ -2,6 +2,7 @@
 , stdenv
 , fetchFromGitHub
 , fetchurl
+, fetchpatch
 , substituteAll
 , cudaSupport ? opencv.cudaSupport or false
 
@@ -80,6 +81,15 @@ stdenv.mkDerivation rec {
       src = ./cmake.patch;
       inherit (lib) version;
     })
+    # fix build with gcc 13 (missing cstdint import)
+    (fetchpatch {
+      url = "https://github.com/opencv/ade/commit/6532154e3c49cf978231bcc5f79c9980f0c93ea5.diff";
+      hash = "sha256-RC/h2jQRcFvu7OOe+4+zz2ZBq2I0n8iZ7L7PuOhkgHQ=";
+      stripLen = 1;
+      extraPrefix = "thirdparty/ade/";
+    })
+
+    ./0001-fix-for-gcc-13.patch
   ];
 
   postPatch = ''
