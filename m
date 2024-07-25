From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: remove unreferenced patch files
Date: Thu, 25 Jul 2024 02:47:32 +0000
Message-ID: <329797.patch.43e09cb273c5@nixpkgs.nixlore.dev>
In-Reply-To: <329797@nixpkgs.nixlore.dev>
References: <329797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329797/commits/43e09cb273c51a38c1801266383d22fd42a6089f
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

repeat of #271362

Found with `fd \\.patch$ pkgs/ -x bash -c 'rg -F "{/}" pkgs/ -q || echo {}'``

Should cause 0 rebuilds.
---
 .../disable-fmemopen-on-aarch64-darwin.patch  |  13 -
 .../llvm/16/compiler-rt/asan-offset.patch     |  11 -
 .../llvm/16/compiler-rt/freebsd-i386.patch    |  21 -
 .../onnx/1.15.0-CVE-2024-27318.patch          | 360 ------------------
 ...ased-abs-tolerance-for-wilcoxon-test.patch |  25 --
 .../0002-Update-test_posthocs.py.patch        |  34 --
 .../13.1/compat-fix-typedefs-locations.patch  |  32 --
 .../patches/13.1/compat-install-dirs.patch    |  40 --
 .../patches/13.1/libc-msun-arch-subdir.patch  |  11 -
 .../13.1/libc-no-force--lcompiler-rt.patch    |  10 -
 .../patches/13.1/libnetbsd-do-install.patch   |  32 --
 .../13.1/librpcsvc-include-subdir.patch       |  11 -
 .../freebsd/patches/13.1/mtree-Makefile.patch |  13 -
 .../13.1/no-perms-BSD.include.dist.patch      |  11 -
 .../freebsd/patches/13.1/sys-gnu-date.patch   |  13 -
 .../13.1/sys-no-explicit-intrinsics-dep.patch |  45 ---
 .../patches/14.0/bmake-no-compiler-rt.patch   |  11 -
 .../14.0/compat-fix-typedefs-locations.patch  |  32 --
 .../patches/14.0/compat-install-dirs.patch    |  40 --
 .../14.0/install-bootstrap-Makefile.patch     |  11 -
 .../patches/14.0/libc-msun-arch-subdir.patch  |  11 -
 .../14.0/libc-no-force--lcompiler-rt.patch    |  10 -
 .../patches/14.0/libcxxrt-headers.patch       |  11 -
 .../14.0/libifconfig-no-internal.patch        |  36 --
 .../patches/14.0/libnetbsd-do-install.patch   |  32 --
 .../14.0/librpcsvc-include-subdir.patch       |  11 -
 .../bsd/freebsd/patches/14.0/localedef.patch  | 158 --------
 .../freebsd/patches/14.0/mount-use-path.patch |  18 -
 .../freebsd/patches/14.0/mtree-Makefile.patch |  13 -
 .../14.0/no-perms-BSD.include.dist.patch      |  11 -
 .../bsd/freebsd/patches/14.0/rc-user.patch    |  17 -
 .../14.0/rtld-no-force--lcompiler-rt.patch    |  10 -
 .../freebsd/patches/14.0/sys-gnu-date.patch   |  13 -
 .../14.0/sys-no-explicit-intrinsics-dep.patch |  42 --
 .../freebsd/patches/14.0/tinfo-host-cc.patch  |  15 -
 35 files changed, 1184 deletions(-)
 delete mode 100644 pkgs/applications/science/physics/crystfel/disable-fmemopen-on-aarch64-darwin.patch
 delete mode 100644 pkgs/development/compilers/llvm/16/compiler-rt/asan-offset.patch
 delete mode 100644 pkgs/development/compilers/llvm/16/compiler-rt/freebsd-i386.patch
 delete mode 100644 pkgs/development/python-modules/onnx/1.15.0-CVE-2024-27318.patch
 delete mode 100644 pkgs/development/python-modules/scikit-posthocs/0001-increased-abs-tolerance-for-wilcoxon-test.patch
 delete mode 100644 pkgs/development/python-modules/scikit-posthocs/0002-Update-test_posthocs.py.patch
 delete mode 100644 pkgs/os-specific/bsd/freebsd/patches/13.1/compat-fix-typedefs-locations.patch
 delete mode 100644 pkgs/os-specific/bsd/freebsd/patches/13.1/compat-install-dirs.patch
 delete mode 100644 pkgs/os-specific/bsd/freebsd/patches/13.1/libc-msun-arch-subdir.patch
 delete mode 100644 pkgs/os-specific/bsd/freebsd/patches/13.1/libc-no-force--lcompiler-rt.patch
 delete mode 100644 pkgs/os-specific/bsd/freebsd/patches/13.1/libnetbsd-do-install.patch
 delete mode 100644 pkgs/os-specific/bsd/freebsd/patches/13.1/librpcsvc-include-subdir.patch
 delete mode 100644 pkgs/os-specific/bsd/freebsd/patches/13.1/mtree-Makefile.patch
 delete mode 100644 pkgs/os-specific/bsd/freebsd/patches/13.1/no-perms-BSD.include.dist.patch
 delete mode 100644 pkgs/os-specific/bsd/freebsd/patches/13.1/sys-gnu-date.patch
 delete mode 100644 pkgs/os-specific/bsd/freebsd/patches/13.1/sys-no-explicit-intrinsics-dep.patch
 delete mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.0/bmake-no-compiler-rt.patch
 delete mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.0/compat-fix-typedefs-locations.patch
 delete mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.0/compat-install-dirs.patch
 delete mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.0/install-bootstrap-Makefile.patch
 delete mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.0/libc-msun-arch-subdir.patch
 delete mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.0/libc-no-force--lcompiler-rt.patch
 delete mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.0/libcxxrt-headers.patch
 delete mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.0/libifconfig-no-internal.patch
 delete mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.0/libnetbsd-do-install.patch
 delete mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.0/librpcsvc-include-subdir.patch
 delete mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.0/localedef.patch
 delete mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.0/mount-use-path.patch
 delete mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.0/mtree-Makefile.patch
 delete mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.0/no-perms-BSD.include.dist.patch
 delete mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.0/rc-user.patch
 delete mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.0/rtld-no-force--lcompiler-rt.patch
 delete mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.0/sys-gnu-date.patch
 delete mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.0/sys-no-explicit-intrinsics-dep.patch
 delete mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.0/tinfo-host-cc.patch

diff --git a/pkgs/applications/science/physics/crystfel/disable-fmemopen-on-aarch64-darwin.patch b/pkgs/applications/science/physics/crystfel/disable-fmemopen-on-aarch64-darwin.patch
deleted file mode 100644
index c35350d0008f..000000000000
--- a/pkgs/applications/science/physics/crystfel/disable-fmemopen-on-aarch64-darwin.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/libcrystfel/src/image-cbf.c b/libcrystfel/src/image-cbf.c
-index b8f09a1f..f8a15c1b 100644
---- a/libcrystfel/src/image-cbf.c
-+++ b/libcrystfel/src/image-cbf.c
-@@ -287,7 +287,7 @@ static float *read_cbf_data(const char *filename, int gz, int *w, int *h)
- 
- 	} else {
- 
--		#ifdef HAVE_ZLIB
-+		#if defined(HAVE_ZLIB) && !(defined(__aarch64__) && defined(__APPLE__))
- 		gzFile gzfh;
- 		int len_read;
- 		size_t len;
diff --git a/pkgs/development/compilers/llvm/16/compiler-rt/asan-offset.patch b/pkgs/development/compilers/llvm/16/compiler-rt/asan-offset.patch
deleted file mode 100644
index 46afe5c00734..000000000000
--- a/pkgs/development/compilers/llvm/16/compiler-rt/asan-offset.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- a/lib/asan/CMakeLists.txt        2022-06-22 16:46:24.000000000 +0000
-+++ b/lib/asan/CMakeLists.txt
-@@ -46,7 +46,7 @@ set(ASAN_STATIC_SOURCES
-   asan_rtl_static.cpp
-   )
- 
--if (NOT WIN32 AND NOT APPLE)
-+if (LINUX)
-   list(APPEND ASAN_STATIC_SOURCES
-     asan_rtl_x86_64.S
-   )
diff --git a/pkgs/development/compilers/llvm/16/compiler-rt/freebsd-i386.patch b/pkgs/development/compilers/llvm/16/compiler-rt/freebsd-i386.patch
deleted file mode 100644
index 0a221750552a..000000000000
--- a/pkgs/development/compilers/llvm/16/compiler-rt/freebsd-i386.patch
+++ /dev/null
@@ -1,21 +0,0 @@
---- a/lib/builtins/fp_lib.h	1969-12-31 16:00:01.000000000 -0800
-+++ b/lib/builtins/fp_lib.h	2023-12-21 23:39:36.066927293 -0800
-@@ -26,18 +26,6 @@
- #include <stdbool.h>
- #include <stdint.h>
- 
--// x86_64 FreeBSD prior v9.3 define fixed-width types incorrectly in
--// 32-bit mode.
--#if defined(__FreeBSD__) && defined(__i386__)
--#include <sys/param.h>
--#if __FreeBSD_version < 903000 // v9.3
--#define uint64_t unsigned long long
--#define int64_t long long
--#undef UINT64_C
--#define UINT64_C(c) (c##ULL)
--#endif
--#endif
--
- #if defined SINGLE_PRECISION
- 
- typedef uint16_t half_rep_t;
diff --git a/pkgs/development/python-modules/onnx/1.15.0-CVE-2024-27318.patch b/pkgs/development/python-modules/onnx/1.15.0-CVE-2024-27318.patch
deleted file mode 100644
index 3b95d1fc588c..000000000000
--- a/pkgs/development/python-modules/onnx/1.15.0-CVE-2024-27318.patch
+++ /dev/null
@@ -1,360 +0,0 @@
-Based on upstream 66b7fb630903fdcf3e83b6b6d56d82e904264a20, adjusted to
-apply to 1.15.0 & avoid implicit inclusion of changes from other
-intermediate commits
-
-diff --git a/onnx/checker.cc b/onnx/checker.cc
-index fac56f56..c9fda9b2 100644
---- a/onnx/checker.cc
-+++ b/onnx/checker.cc
-@@ -13,7 +13,6 @@
- #include <vector>
- 
- #include "onnx/common/file_utils.h"
--#include "onnx/common/path.h"
- #include "onnx/defs/schema.h"
- #include "onnx/defs/tensor_proto_util.h"
- #include "onnx/proto_utils.h"
-@@ -135,85 +134,7 @@ void check_tensor(const TensorProto& tensor, const CheckerContext& ctx) {
-     for (const StringStringEntryProto& entry : tensor.external_data()) {
-       if (entry.has_key() && entry.has_value() && entry.key() == "location") {
-         has_location = true;
--#ifdef _WIN32
--        auto file_path = std::filesystem::path(utf8str_to_wstring(entry.value()));
--        if (file_path.is_absolute()) {
--          fail_check(
--              "Location of external TensorProto ( tensor name: ",
--              tensor.name(),
--              ") should be a relative path, but it is an absolute path: ",
--              entry.value());
--        }
--        auto relative_path = file_path.lexically_normal().make_preferred().wstring();
--        // Check that normalized relative path contains ".." on Windows.
--        if (relative_path.find(L"..", 0) != std::string::npos) {
--          fail_check(
--              "Data of TensorProto ( tensor name: ",
--              tensor.name(),
--              ") should be file inside the ",
--              ctx.get_model_dir(),
--              ", but the '",
--              entry.value(),
--              "' points outside the directory");
--        }
--        std::wstring data_path = path_join(utf8str_to_wstring(ctx.get_model_dir()), relative_path);
--        struct _stat64 buff;
--        if (_wstat64(data_path.c_str(), &buff) != 0) {
--          fail_check(
--              "Data of TensorProto ( tensor name: ",
--              tensor.name(),
--              ") should be stored in ",
--              entry.value(),
--              ", but it doesn't exist or is not accessible.");
--        }
--#else // POSIX
--        if (entry.value().empty()) {
--          fail_check("Location of external TensorProto ( tensor name: ", tensor.name(), ") should not be empty.");
--        } else if (entry.value()[0] == '/') {
--          fail_check(
--              "Location of external TensorProto ( tensor name: ",
--              tensor.name(),
--              ") should be a relative path, but it is an absolute path: ",
--              entry.value());
--        }
--        std::string relative_path = clean_relative_path(entry.value());
--        // Check that normalized relative path contains ".." on POSIX
--        if (relative_path.find("..", 0) != std::string::npos) {
--          fail_check(
--              "Data of TensorProto ( tensor name: ",
--              tensor.name(),
--              ") should be file inside the ",
--              ctx.get_model_dir(),
--              ", but the '",
--              entry.value(),
--              "' points outside the directory");
--        }
--        std::string data_path = path_join(ctx.get_model_dir(), relative_path);
--        // use stat64 to check whether the file exists
--#if defined(__APPLE__) || defined(__wasm__) || !defined(__GLIBC__)
--        struct stat buffer; // APPLE, wasm and non-glic stdlibs do not have stat64
--        if (stat((data_path).c_str(), &buffer) != 0) {
--#else
--        struct stat64 buffer; // All POSIX under glibc except APPLE and wasm have stat64
--        if (stat64((data_path).c_str(), &buffer) != 0) {
--#endif
--          fail_check(
--              "Data of TensorProto ( tensor name: ",
--              tensor.name(),
--              ") should be stored in ",
--              data_path,
--              ", but it doesn't exist or is not accessible.");
--        }
--        // Do not allow symlinks or directories.
--        if (!S_ISREG(buffer.st_mode)) {
--          fail_check(
--              "Data of TensorProto ( tensor name: ",
--              tensor.name(),
--              ") should be stored in ",
--              data_path,
--              ", but it is not regular file.");
--        }
--#endif
-+        resolve_external_data_location(ctx.get_model_dir(), entry.value(), tensor.name());
-       }
-     }
-     if (!has_location) {
-@@ -1054,6 +975,93 @@ void check_model(const ModelProto& model, bool full_check, bool skip_opset_compa
-   }
- }
- 
-+std::string resolve_external_data_location(
-+    const std::string& base_dir,
-+    const std::string& location,
-+    const std::string& tensor_name) {
-+#ifdef _WIN32
-+  auto file_path = std::filesystem::path(utf8str_to_wstring(location));
-+  if (file_path.is_absolute()) {
-+    fail_check(
-+        "Location of external TensorProto ( tensor name: ",
-+        tensor_name,
-+        ") should be a relative path, but it is an absolute path: ",
-+        location);
-+  }
-+  auto relative_path = file_path.lexically_normal().make_preferred().wstring();
-+  // Check that normalized relative path contains ".." on Windows.
-+  if (relative_path.find(L"..", 0) != std::string::npos) {
-+    fail_check(
-+        "Data of TensorProto ( tensor name: ",
-+        tensor_name,
-+        ") should be file inside the ",
-+        base_dir,
-+        ", but the '",
-+        location,
-+        "' points outside the directory");
-+  }
-+  std::wstring data_path = path_join(utf8str_to_wstring(base_dir), relative_path);
-+  struct _stat64 buff;
-+  if (_wstat64(data_path.c_str(), &buff) != 0) {
-+    fail_check(
-+        "Data of TensorProto ( tensor name: ",
-+        tensor_name,
-+        ") should be stored in ",
-+        location,
-+        ", but it doesn't exist or is not accessible.");
-+  }
-+  return wstring_to_utf8str(data_path);
-+#else // POSIX
-+  if (location.empty()) {
-+    fail_check("Location of external TensorProto ( tensor name: ", tensor_name, ") should not be empty.");
-+  } else if (location[0] == '/') {
-+    fail_check(
-+        "Location of external TensorProto ( tensor name: ",
-+        tensor_name,
-+        ") should be a relative path, but it is an absolute path: ",
-+        location);
-+  }
-+  std::string relative_path = clean_relative_path(location);
-+  // Check that normalized relative path contains ".." on POSIX
-+  if (relative_path.find("..", 0) != std::string::npos) {
-+    fail_check(
-+        "Data of TensorProto ( tensor name: ",
-+        tensor_name,
-+        ") should be file inside the ",
-+        base_dir,
-+        ", but the '",
-+        location,
-+        "' points outside the directory");
-+  }
-+  std::string data_path = path_join(base_dir, relative_path);
-+  // use stat64 to check whether the file exists
-+#if defined(__APPLE__) || defined(__wasm__) || !defined(__GLIBC__)
-+  struct stat buffer; // APPLE, wasm and non-glic stdlibs do not have stat64
-+  if (stat((data_path).c_str(), &buffer) != 0) {
-+#else
-+  struct stat64 buffer; // All POSIX under glibc except APPLE and wasm have stat64
-+  if (stat64((data_path).c_str(), &buffer) != 0) {
-+#endif
-+    fail_check(
-+        "Data of TensorProto ( tensor name: ",
-+        tensor_name,
-+        ") should be stored in ",
-+        data_path,
-+        ", but it doesn't exist or is not accessible.");
-+  }
-+  // Do not allow symlinks or directories.
-+  if (!S_ISREG(buffer.st_mode)) {
-+    fail_check(
-+        "Data of TensorProto ( tensor name: ",
-+        tensor_name,
-+        ") should be stored in ",
-+        data_path,
-+        ", but it is not regular file.");
-+  }
-+  return data_path;
-+#endif
-+}
-+
- std::set<std::string> experimental_ops = {
-     "ATen",
-     "Affine",
-diff --git a/onnx/checker.h b/onnx/checker.h
-index 6796acab..83012213 100644
---- a/onnx/checker.h
-+++ b/onnx/checker.h
-@@ -160,7 +160,10 @@ void check_model_local_functions(
- 
- void check_model(const ModelProto& model, bool full_check = false, bool skip_opset_compatibility_check = false);
- void check_model(const std::string& model_path, bool full_check = false, bool skip_opset_compatibility_check = false);
--
-+std::string resolve_external_data_location(
-+    const std::string& base_dir,
-+    const std::string& location,
-+    const std::string& tensor_name);
- bool check_is_experimental_op(const NodeProto& node);
- 
- } // namespace checker
-diff --git a/onnx/common/path.h b/onnx/common/path.h
-index 6eaf5e67..09212747 100644
---- a/onnx/common/path.h
-+++ b/onnx/common/path.h
-@@ -31,11 +31,22 @@ inline std::wstring utf8str_to_wstring(const std::string& utf8str) {
-   if (utf8str.size() > INT_MAX) {
-     fail_check("utf8str_to_wstring: string is too long for converting to wstring.");
-   }
--  int size_required = MultiByteToWideChar(CP_UTF8, 0, utf8str.c_str(), (int)utf8str.size(), NULL, 0);
-+  int size_required = MultiByteToWideChar(CP_UTF8, 0, utf8str.c_str(), static_cast<int>(utf8str.size()), NULL, 0);
-   std::wstring ws_str(size_required, 0);
--  MultiByteToWideChar(CP_UTF8, 0, utf8str.c_str(), (int)utf8str.size(), &ws_str[0], size_required);
-+  MultiByteToWideChar(CP_UTF8, 0, utf8str.c_str(), static_cast<int>(utf8str.size()), &ws_str[0], size_required);
-   return ws_str;
- }
-+inline std::string wstring_to_utf8str(const std::wstring& ws_str) {
-+  if (ws_str.size() > INT_MAX) {
-+    fail_check("wstring_to_utf8str: string is too long for converting to UTF-8.");
-+  }
-+  int size_required =
-+      WideCharToMultiByte(CP_UTF8, 0, ws_str.c_str(), static_cast<int>(ws_str.size()), NULL, 0, NULL, NULL);
-+  std::string utf8str(size_required, 0);
-+  WideCharToMultiByte(
-+      CP_UTF8, 0, ws_str.c_str(), static_cast<int>(ws_str.size()), &utf8str[0], size_required, NULL, NULL);
-+  return utf8str;
-+}
- 
- #else
- std::string path_join(const std::string& origin, const std::string& append);
-diff --git a/onnx/cpp2py_export.cc b/onnx/cpp2py_export.cc
-index bc2594db..83cea68f 100644
---- a/onnx/cpp2py_export.cc
-+++ b/onnx/cpp2py_export.cc
-@@ -545,6 +545,8 @@ PYBIND11_MODULE(onnx_cpp2py_export, onnx_cpp2py_export) {
-       "full_check"_a = false,
-       "skip_opset_compatibility_check"_a = false);
- 
-+  checker.def("_resolve_external_data_location", &checker::resolve_external_data_location);
-+
-   // Submodule `version_converter`
-   auto version_converter = onnx_cpp2py_export.def_submodule("version_converter");
-   version_converter.doc() = "VersionConverter submodule";
-diff --git a/onnx/external_data_helper.py b/onnx/external_data_helper.py
-index bbc2717f..05c486c6 100644
---- a/onnx/external_data_helper.py
-+++ b/onnx/external_data_helper.py
-@@ -8,6 +8,7 @@ import uuid
- from itertools import chain
- from typing import Callable, Iterable, Optional
- 
-+import onnx.onnx_cpp2py_export.checker as c_checker
- from onnx.onnx_pb import AttributeProto, GraphProto, ModelProto, TensorProto
- 
- 
-@@ -39,9 +40,9 @@ def load_external_data_for_tensor(tensor: TensorProto, base_dir: str) -> None:
-         base_dir: directory that contains the external data.
-     """
-     info = ExternalDataInfo(tensor)
--    file_location = _sanitize_path(info.location)
--    external_data_file_path = os.path.join(base_dir, file_location)
--
-+    external_data_file_path = c_checker._resolve_external_data_location(  # type: ignore[attr-defined]
-+        base_dir, info.location, tensor.name
-+    )
-     with open(external_data_file_path, "rb") as data_file:
-         if info.offset:
-             data_file.seek(info.offset)
-@@ -259,14 +260,6 @@ def _get_attribute_tensors(onnx_model_proto: ModelProto) -> Iterable[TensorProto
-     yield from _get_attribute_tensors_from_graph(onnx_model_proto.graph)
- 
- 
--def _sanitize_path(path: str) -> str:
--    """Remove path components which would allow traversing up a directory tree from a base path.
--
--    Note: This method is currently very basic and should be expanded.
--    """
--    return path.lstrip("/.")
--
--
- def _is_valid_filename(filename: str) -> bool:
-     """Utility to check whether the provided filename is valid."""
-     exp = re.compile('^[^<>:;,?"*|/]+$')
-diff --git a/onnx/test/test_external_data.py b/onnx/test/test_external_data.py
-index 63f6b4ef..bb14d279 100644
---- a/onnx/test/test_external_data.py
-+++ b/onnx/test/test_external_data.py
-@@ -3,6 +3,7 @@
- # SPDX-License-Identifier: Apache-2.0
- from __future__ import annotations
- 
-+import itertools
- import os
- import pathlib
- import tempfile
-@@ -204,6 +205,52 @@ class TestLoadExternalDataSingleFile(TestLoadExternalDataBase):
-         attribute_tensor = new_model.graph.node[0].attribute[0].t
-         np.testing.assert_allclose(to_array(attribute_tensor), self.attribute_value)
- 
-+    @parameterized.parameterized.expand(itertools.product((True, False), (True, False)))
-+    def test_save_external_invalid_single_file_data_and_check(
-+        self, use_absolute_path: bool, use_model_path: bool
-+    ) -> None:
-+        model = onnx.load_model(self.model_filename, self.serialization_format)
-+
-+        model_dir = os.path.join(self.temp_dir, "save_copy")
-+        os.mkdir(model_dir)
-+
-+        traversal_external_data_dir = os.path.join(
-+            self.temp_dir, "invlid_external_data"
-+        )
-+        os.mkdir(traversal_external_data_dir)
-+
-+        if use_absolute_path:
-+            traversal_external_data_location = os.path.join(
-+                traversal_external_data_dir, "tensors.bin"
-+            )
-+        else:
-+            traversal_external_data_location = "../invlid_external_data/tensors.bin"
-+
-+        external_data_dir = os.path.join(self.temp_dir, "external_data")
-+        os.mkdir(external_data_dir)
-+        new_model_filepath = os.path.join(model_dir, "model.onnx")
-+
-+        def convert_model_to_external_data_no_check(model: ModelProto, location: str):
-+            for tensor in model.graph.initializer:
-+                if tensor.HasField("raw_data"):
-+                    set_external_data(tensor, location)
-+
-+        convert_model_to_external_data_no_check(
-+            model,
-+            location=traversal_external_data_location,
-+        )
-+
-+        onnx.save_model(model, new_model_filepath, self.serialization_format)
-+        if use_model_path:
-+            with self.assertRaises(onnx.checker.ValidationError):
-+                _ = onnx.load_model(new_model_filepath, self.serialization_format)
-+        else:
-+            onnx_model = onnx.load_model(
-+                new_model_filepath, self.serialization_format, load_external_data=False
-+            )
-+            with self.assertRaises(onnx.checker.ValidationError):
-+                load_external_data_for_model(onnx_model, external_data_dir)
-+
- 
- @parameterized.parameterized_class(
-     [
diff --git a/pkgs/development/python-modules/scikit-posthocs/0001-increased-abs-tolerance-for-wilcoxon-test.patch b/pkgs/development/python-modules/scikit-posthocs/0001-increased-abs-tolerance-for-wilcoxon-test.patch
deleted file mode 100644
index e3fa524e5a4f..000000000000
--- a/pkgs/development/python-modules/scikit-posthocs/0001-increased-abs-tolerance-for-wilcoxon-test.patch
+++ /dev/null
@@ -1,25 +0,0 @@
-From 02266a00ce0eb6a089e7efe07816da1aa5152fc9 Mon Sep 17 00:00:00 2001
-From: Maksim Terpilovskii <maximtrp@gmail.com>
-Date: Sun, 31 Jul 2022 12:25:14 +0300
-Subject: [PATCH] increased abs tolerance for wilcoxon test
-
----
- tests/test_posthocs.py | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/tests/test_posthocs.py b/tests/test_posthocs.py
-index 956d808..8cc65e4 100644
---- a/tests/test_posthocs.py
-+++ b/tests/test_posthocs.py
-@@ -471,7 +471,7 @@ class TestPosthocs(unittest.TestCase):
-                               [2.857818e-06, 1.230888e-05, 1]])
- 
-         results = sp.posthoc_wilcoxon(self.df.sort_index(), val_col = 'pulse', group_col = 'kind')
--        self.assertTrue(np.allclose(results, r_results))
-+        self.assertTrue(np.allclose(results, r_results, atol=1e-4))
- 
- 
-     def test_posthoc_scheffe(self):
--- 
-2.36.1
-
diff --git a/pkgs/development/python-modules/scikit-posthocs/0002-Update-test_posthocs.py.patch b/pkgs/development/python-modules/scikit-posthocs/0002-Update-test_posthocs.py.patch
deleted file mode 100644
index fa4d6d3ececf..000000000000
--- a/pkgs/development/python-modules/scikit-posthocs/0002-Update-test_posthocs.py.patch
+++ /dev/null
@@ -1,34 +0,0 @@
-From 5416ffba3ab01aebab3909400b5a9e847022898e Mon Sep 17 00:00:00 2001
-From: Maksim Terpilovskii <maximtrp@gmail.com>
-Date: Thu, 16 Mar 2023 00:20:02 +0300
-Subject: [PATCH] Update test_posthocs.py
-
----
- tests/test_posthocs.py | 4 ++--
- 1 file changed, 2 insertions(+), 2 deletions(-)
-
-diff --git a/tests/test_posthocs.py b/tests/test_posthocs.py
-index 8cc65e4..42ca5f3 100644
---- a/tests/test_posthocs.py
-+++ b/tests/test_posthocs.py
-@@ -71,7 +71,7 @@ class TestPosthocs(unittest.TestCase):
-         a = splt.sign_plot(x, flat=True, labels=False)
-         with self.assertRaises(ValueError):
-             splt.sign_plot(x.astype(float), flat=True, labels=False)
--        self.assertTrue(isinstance(a, ma._subplots.Axes))
-+        self.assertTrue(isinstance(a, ma._axes.Axes))
- 
-     def test_sign_plot_nonflat(self):
- 
-@@ -85,7 +85,7 @@ class TestPosthocs(unittest.TestCase):
-         with self.assertRaises(ValueError):
-             splt.sign_plot(x.astype(np.int64), labels=False)
- 
--        self.assertTrue(isinstance(a, ma._subplots.Axes) and isinstance(cbar, mpl.colorbar.ColorbarBase))
-+        self.assertTrue(isinstance(a, ma._axes.Axes) and isinstance(cbar, mpl.colorbar.ColorbarBase))
- 
-     # Outliers tests
-     def test_outliers_iqr(self):
--- 
-2.36.1
-
diff --git a/pkgs/os-specific/bsd/freebsd/patches/13.1/compat-fix-typedefs-locations.patch b/pkgs/os-specific/bsd/freebsd/patches/13.1/compat-fix-typedefs-locations.patch
deleted file mode 100644
index 3336a2504e58..000000000000
--- a/pkgs/os-specific/bsd/freebsd/patches/13.1/compat-fix-typedefs-locations.patch
+++ /dev/null
@@ -1,32 +0,0 @@
---- a/tools/build/cross-build/include/common/sys/_types.h
-+++ b/tools/build/cross-build/include/common/sys/_types.h
-@@ -47,3 +47,6 @@
-  * Neither GLibc nor macOS define __va_list but many FreeBSD headers require it.
-  */
- typedef __builtin_va_list __va_list;
-+
-+typedef __UINTPTR_TYPE__ __uintptr_t;
-+typedef __INTPTR_TYPE__ __intptr_t;
---- a/tools/build/cross-build/include/common/sys/types.h
-+++ b/tools/build/cross-build/include/common/sys/types.h
-@@ -49,9 +49,6 @@
- #include <sys/sysmacros.h>
- #endif
- 
--typedef __UINTPTR_TYPE__ __uintptr_t;
--typedef __INTPTR_TYPE__ __intptr_t;
--
- /* needed for gencat */
- typedef int __nl_item;
- 
---- a/tools/build/cross-build/include/linux/sys/types.h
-+++ b/tools/build/cross-build/include/linux/sys/types.h
-@@ -39,6 +39,8 @@
- 
- #include_next <sys/types.h>
- 
-+#include <sys/_types.h>
-+
- #ifndef __size_t
- typedef __SIZE_TYPE__ __size_t;
- #endif
diff --git a/pkgs/os-specific/bsd/freebsd/patches/13.1/compat-install-dirs.patch b/pkgs/os-specific/bsd/freebsd/patches/13.1/compat-install-dirs.patch
deleted file mode 100644
index 4bc21cf8eb14..000000000000
--- a/pkgs/os-specific/bsd/freebsd/patches/13.1/compat-install-dirs.patch
+++ /dev/null
@@ -1,40 +0,0 @@
-diff --git a/tools/build/Makefile b/tools/build/Makefile
-index 948a5f9dfdb..592af84eeae 100644
---- a/tools/build/Makefile
-+++ b/tools/build/Makefile
-@@ -327,14 +327,14 @@ host-symlinks:
- # and cross-tools stages. We do this here using mkdir since mtree may not exist
- # yet (this happens if we are crossbuilding from Linux/Mac).
- INSTALLDIR_LIST= \
--	bin \
--	lib/geom \
--	usr/include/casper \
--	usr/include/private/ucl \
--	usr/include/private/zstd \
--	usr/lib \
--	usr/libdata/pkgconfig \
--	usr/libexec
-+	${BINDIR} \
-+	${LIBDIR}/geom \
-+	${INCLUDEDIR}/casper \
-+	${INCLUDEDIR}/private/ucl \
-+	${INCLUDEDIR}/private/zstd \
-+	${LIBDIR} \
-+	${LIBDIR}/libdata/pkgconfig \
-+	${LIBEXECDIR}
- 
- installdirs:
- 	mkdir -p ${INSTALLDIR_LIST:S,^,${DESTDIR}/,}
-@@ -352,9 +352,9 @@ installdirs:
- 	    rm -rf "${DESTDIR}/${_dir}"; \
- 	fi
- .endfor
--	ln -sfn bin ${DESTDIR}/sbin
--	ln -sfn ../bin ${DESTDIR}/usr/bin
--	ln -sfn ../bin ${DESTDIR}/usr/sbin
-+	ln -sfn bin ${DESTDIR}/${SBINDIR}
-+	ln -sfn ../bin ${DESTDIR}/${BINDIR}
-+	ln -sfn ../bin ${DESTDIR}/${SBINDIR}
- .for _group in ${INCSGROUPS:NINCS}
- 	mkdir -p "${DESTDIR}/${${_group}DIR}"
- .endfor
diff --git a/pkgs/os-specific/bsd/freebsd/patches/13.1/libc-msun-arch-subdir.patch b/pkgs/os-specific/bsd/freebsd/patches/13.1/libc-msun-arch-subdir.patch
deleted file mode 100644
index 4a69e85a986a..000000000000
--- a/pkgs/os-specific/bsd/freebsd/patches/13.1/libc-msun-arch-subdir.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- a/lib/libc/Makefile
-+++ b/lib/libc/Makefile
-@@ -194,7 +194,7 @@ SUBDIR.${MK_TESTS}+= tests
- # recording a build dependency
- CFLAGS+= -I${SRCTOP}/lib/libutil
- # Same issue with libm
--MSUN_ARCH_SUBDIR != ${MAKE} -B -C ${SRCTOP}/lib/msun -V ARCH_SUBDIR
-+MSUN_ARCH_SUBDIR = ${MACHINE_CPUARCH:S/i386/i387/}
- # unfortunately msun/src contains both private and public headers
- CFLAGS+= -I${SRCTOP}/lib/msun/${MSUN_ARCH_SUBDIR}
- .if ${MACHINE_CPUARCH} == "i386" || ${MACHINE_CPUARCH} == "amd64"
diff --git a/pkgs/os-specific/bsd/freebsd/patches/13.1/libc-no-force--lcompiler-rt.patch b/pkgs/os-specific/bsd/freebsd/patches/13.1/libc-no-force--lcompiler-rt.patch
deleted file mode 100644
index 60176fb73cf7..000000000000
--- a/pkgs/os-specific/bsd/freebsd/patches/13.1/libc-no-force--lcompiler-rt.patch
+++ /dev/null
@@ -1,10 +0,0 @@
---- a/lib/libc/Makefile
-+++ b/lib/libc/Makefile
-@@ -58,7 +58,6 @@ CFLAGS+=${CANCELPOINTS_CFLAGS}
- # Link with static libcompiler_rt.a.
- #
- LDFLAGS+= -nodefaultlibs
--LIBADD+=	compiler_rt
- 
- .if ${MK_SSP} != "no" && \
-     (${LIBC_ARCH} == "i386" || ${MACHINE_ARCH:Mpower*} != "")
diff --git a/pkgs/os-specific/bsd/freebsd/patches/13.1/libnetbsd-do-install.patch b/pkgs/os-specific/bsd/freebsd/patches/13.1/libnetbsd-do-install.patch
deleted file mode 100644
index a7bd032d2be5..000000000000
--- a/pkgs/os-specific/bsd/freebsd/patches/13.1/libnetbsd-do-install.patch
+++ /dev/null
@@ -1,32 +0,0 @@
-diff --git a/Makefile b/Makefile
-index 22710f3d933..22effc848cf 100644
---- a/lib/libnetbsd/Makefile
-+++ b/lib/libnetbsd/Makefile
-@@ -9,6 +9,26 @@ CFLAGS+=	-I${.CURDIR}
- 
- SRCS+=	efun.c sockaddr_snprintf.c strsuftoll.c util.c util.h
- 
--INTERNALLIB=
-+INCSGROUPS= INCS SYSINCS NETINETINCS
-+
-+INCS+= \
-+	glob.h \
-+	pthread.h \
-+	rmd160.h \
-+	sha1.h \
-+	sha2.h \
-+	stdlib.h \
-+	util.h
-+
-+SYSINCSDIR= ${INCLUDEDIR}/sys
-+SYSINCS+= \
-+	sys/cdefs.h \
-+	sys/event.h \
-+	sys/types.h \
-+	sys/wait.h
-+
-+NETINETINCSDIR= ${INCLUDEDIR}/netinet
-+NETINETINCS+= \
-+	netinet/in.h
- 
- .include <bsd.lib.mk>
diff --git a/pkgs/os-specific/bsd/freebsd/patches/13.1/librpcsvc-include-subdir.patch b/pkgs/os-specific/bsd/freebsd/patches/13.1/librpcsvc-include-subdir.patch
deleted file mode 100644
index 38e06682869f..000000000000
--- a/pkgs/os-specific/bsd/freebsd/patches/13.1/librpcsvc-include-subdir.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- a/lib/librpcsvc/Makefile
-+++ b/lib/librpcsvc/Makefile
-@@ -20,7 +20,7 @@ OTHERSRCS+= yp_passwd.c yp_update.c
- 
- RPCCOM=	RPCGEN_CPP=${CPP:Q} rpcgen -C
- 
--INCDIRS= -I${SYSROOT:U${DESTDIR}}/usr/include/rpcsvc
-+INCDIRS= -I${INCLUDEDIR}/rpcsvc
- 
- CFLAGS+= -DYP ${INCDIRS}
- 
diff --git a/pkgs/os-specific/bsd/freebsd/patches/13.1/mtree-Makefile.patch b/pkgs/os-specific/bsd/freebsd/patches/13.1/mtree-Makefile.patch
deleted file mode 100644
index 2a6e560d1d28..000000000000
--- a/pkgs/os-specific/bsd/freebsd/patches/13.1/mtree-Makefile.patch
+++ /dev/null
@@ -1,13 +0,0 @@
---- a/contrib/mtree/Makefile	2023-12-04 23:02:13.919144141 -0700
-+++ b/contrib/mtree/Makefile		2023-12-04 23:02:58.371810109 -0700
-@@ -10,8 +10,8 @@
- SRCS=  compare.c crc.c create.c excludes.c misc.c mtree.c spec.c specspec.c \
-        verify.c getid.c pack_dev.c only.c
- .if (${HOSTPROG:U} == "")
--DPADD+= ${LIBUTIL}
--LDADD+= -lutil
-+LIBADD+= ${LIBUTIL}
-+#LIBADD+= -lutil
- .endif
-
- CPPFLAGS+=	-I${NETBSDSRCDIR}/sbin/mknod
diff --git a/pkgs/os-specific/bsd/freebsd/patches/13.1/no-perms-BSD.include.dist.patch b/pkgs/os-specific/bsd/freebsd/patches/13.1/no-perms-BSD.include.dist.patch
deleted file mode 100644
index 985617ee0f45..000000000000
--- a/pkgs/os-specific/bsd/freebsd/patches/13.1/no-perms-BSD.include.dist.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- a/etc/mtree/BSD.include.dist
-+++ b/etc/mtree/BSD.include.dist
-@@ -3,7 +3,7 @@
- # Please see the file src/etc/mtree/README before making changes to this file.
- #
- 
--/set type=dir uname=root gname=wheel mode=0755
-+/set type=dir
- .
-     arpa
-     ..
diff --git a/pkgs/os-specific/bsd/freebsd/patches/13.1/sys-gnu-date.patch b/pkgs/os-specific/bsd/freebsd/patches/13.1/sys-gnu-date.patch
deleted file mode 100644
index 2356446baf85..000000000000
--- a/pkgs/os-specific/bsd/freebsd/patches/13.1/sys-gnu-date.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/sys/conf/newvers.sh b/sys/conf/newvers.sh
-index c594724d814..d5287c7b992 100644
---- a/sys/conf/newvers.sh
-+++ b/sys/conf/newvers.sh
-@@ -177,7 +177,7 @@ u=${USER:-root}
- d=$(pwd)
- h=${HOSTNAME:-$(hostname)}
- if [ -n "$SOURCE_DATE_EPOCH" ]; then
--	if ! t=$(date -r $SOURCE_DATE_EPOCH 2>/dev/null); then
-+	if ! t=$(date -d @$SOURCE_DATE_EPOCH 2>/dev/null); then
- 		echo "Invalid SOURCE_DATE_EPOCH" >&2
- 		exit 1
- 	fi
diff --git a/pkgs/os-specific/bsd/freebsd/patches/13.1/sys-no-explicit-intrinsics-dep.patch b/pkgs/os-specific/bsd/freebsd/patches/13.1/sys-no-explicit-intrinsics-dep.patch
deleted file mode 100644
index edf44de5bb0d..000000000000
--- a/pkgs/os-specific/bsd/freebsd/patches/13.1/sys-no-explicit-intrinsics-dep.patch
+++ /dev/null
@@ -1,45 +0,0 @@
-diff --git a/sys/modules/aesni/Makefile b/sys/modules/aesni/Makefile
-index cb8c744adde..1c327331890 100644
---- a/sys/modules/aesni/Makefile
-+++ b/sys/modules/aesni/Makefile
-@@ -1,7 +1,6 @@
- # $FreeBSD$
- 
- .PATH: ${SRCTOP}/sys/crypto/aesni
--.PATH: ${SRCTOP}/contrib/llvm-project/clang/lib/Headers
- 
- KMOD=	aesni
- SRCS=	aesni.c
-@@ -40,8 +39,8 @@ intel_sha256.o: intel_sha256.c
- aesni_ghash.o: aesni.h
- aesni_wrap.o: aesni.h
- aesni_ccm.o: aesni.h
--intel_sha1.o: sha_sse.h immintrin.h shaintrin.h tmmintrin.h xmmintrin.h
--intel_sha256.o: sha_sse.h immintrin.h shaintrin.h tmmintrin.h xmmintrin.h
-+intel_sha1.o: sha_sse.h
-+intel_sha256.o: sha_sse.h
- 
- .include <bsd.kmod.mk>
- 
-diff --git a/sys/modules/blake2/Makefile b/sys/modules/blake2/Makefile
-index e4b3fb9f126..5bfd9c2ae02 100644
---- a/sys/modules/blake2/Makefile
-+++ b/sys/modules/blake2/Makefile
-@@ -3,7 +3,6 @@
- .PATH:	${SRCTOP}/sys/contrib/libb2
- .PATH:	${SRCTOP}/sys/crypto/blake2
- .PATH:	${SRCTOP}/sys/opencrypto
--.PATH:	${SRCTOP}/contrib/llvm-project/clang/lib/Headers
- 
- KMOD	= blake2
- 
-@@ -64,8 +63,7 @@ ${src:S/.c/.o/}: ${src}
- 	    -D_MM_MALLOC_H_INCLUDED -Wno-unused-function ${.IMPSRC}
- 	${CTFCONVERT_CMD}
- 
--${src:S/.c/.o/}: intrin.h emmintrin.h tmmintrin.h smmintrin.h immintrin.h \
--    x86intrin.h ${SRCS:M*.h}
-+${src:S/.c/.o/}: ${SRCS:M*.h}
- .endfor
- 
- # FreeBSD-specific sources:
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.0/bmake-no-compiler-rt.patch b/pkgs/os-specific/bsd/freebsd/patches/14.0/bmake-no-compiler-rt.patch
deleted file mode 100644
index f43d87c01e54..000000000000
--- a/pkgs/os-specific/bsd/freebsd/patches/14.0/bmake-no-compiler-rt.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- a/share/mk/src.libnames.mk	2023-12-21 23:56:50.767042385 -0800
-+++ b/share/mk/src.libnames.mk	2023-12-21 23:56:39.671089506 -0800
-@@ -392,7 +392,7 @@
- _DP_ztest=	geom m nvpair umem zpool pthread avl zfs_core spl zutil zfs uutil icp
- # The libc dependencies are not strictly needed but are defined to make the
- # assert happy.
--_DP_c=		compiler_rt
-+_DP_c=		
- # Use libssp_nonshared only on i386 and power*.  Other archs emit direct calls
- # to __stack_chk_fail, not __stack_chk_fail_local provided by libssp_nonshared.
- .if ${MK_SSP} != "no" && \
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.0/compat-fix-typedefs-locations.patch b/pkgs/os-specific/bsd/freebsd/patches/14.0/compat-fix-typedefs-locations.patch
deleted file mode 100644
index 3336a2504e58..000000000000
--- a/pkgs/os-specific/bsd/freebsd/patches/14.0/compat-fix-typedefs-locations.patch
+++ /dev/null
@@ -1,32 +0,0 @@
---- a/tools/build/cross-build/include/common/sys/_types.h
-+++ b/tools/build/cross-build/include/common/sys/_types.h
-@@ -47,3 +47,6 @@
-  * Neither GLibc nor macOS define __va_list but many FreeBSD headers require it.
-  */
- typedef __builtin_va_list __va_list;
-+
-+typedef __UINTPTR_TYPE__ __uintptr_t;
-+typedef __INTPTR_TYPE__ __intptr_t;
---- a/tools/build/cross-build/include/common/sys/types.h
-+++ b/tools/build/cross-build/include/common/sys/types.h
-@@ -49,9 +49,6 @@
- #include <sys/sysmacros.h>
- #endif
- 
--typedef __UINTPTR_TYPE__ __uintptr_t;
--typedef __INTPTR_TYPE__ __intptr_t;
--
- /* needed for gencat */
- typedef int __nl_item;
- 
---- a/tools/build/cross-build/include/linux/sys/types.h
-+++ b/tools/build/cross-build/include/linux/sys/types.h
-@@ -39,6 +39,8 @@
- 
- #include_next <sys/types.h>
- 
-+#include <sys/_types.h>
-+
- #ifndef __size_t
- typedef __SIZE_TYPE__ __size_t;
- #endif
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.0/compat-install-dirs.patch b/pkgs/os-specific/bsd/freebsd/patches/14.0/compat-install-dirs.patch
deleted file mode 100644
index 4bc21cf8eb14..000000000000
--- a/pkgs/os-specific/bsd/freebsd/patches/14.0/compat-install-dirs.patch
+++ /dev/null
@@ -1,40 +0,0 @@
-diff --git a/tools/build/Makefile b/tools/build/Makefile
-index 948a5f9dfdb..592af84eeae 100644
---- a/tools/build/Makefile
-+++ b/tools/build/Makefile
-@@ -327,14 +327,14 @@ host-symlinks:
- # and cross-tools stages. We do this here using mkdir since mtree may not exist
- # yet (this happens if we are crossbuilding from Linux/Mac).
- INSTALLDIR_LIST= \
--	bin \
--	lib/geom \
--	usr/include/casper \
--	usr/include/private/ucl \
--	usr/include/private/zstd \
--	usr/lib \
--	usr/libdata/pkgconfig \
--	usr/libexec
-+	${BINDIR} \
-+	${LIBDIR}/geom \
-+	${INCLUDEDIR}/casper \
-+	${INCLUDEDIR}/private/ucl \
-+	${INCLUDEDIR}/private/zstd \
-+	${LIBDIR} \
-+	${LIBDIR}/libdata/pkgconfig \
-+	${LIBEXECDIR}
- 
- installdirs:
- 	mkdir -p ${INSTALLDIR_LIST:S,^,${DESTDIR}/,}
-@@ -352,9 +352,9 @@ installdirs:
- 	    rm -rf "${DESTDIR}/${_dir}"; \
- 	fi
- .endfor
--	ln -sfn bin ${DESTDIR}/sbin
--	ln -sfn ../bin ${DESTDIR}/usr/bin
--	ln -sfn ../bin ${DESTDIR}/usr/sbin
-+	ln -sfn bin ${DESTDIR}/${SBINDIR}
-+	ln -sfn ../bin ${DESTDIR}/${BINDIR}
-+	ln -sfn ../bin ${DESTDIR}/${SBINDIR}
- .for _group in ${INCSGROUPS:NINCS}
- 	mkdir -p "${DESTDIR}/${${_group}DIR}"
- .endfor
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.0/install-bootstrap-Makefile.patch b/pkgs/os-specific/bsd/freebsd/patches/14.0/install-bootstrap-Makefile.patch
deleted file mode 100644
index a69c5501ddd1..000000000000
--- a/pkgs/os-specific/bsd/freebsd/patches/14.0/install-bootstrap-Makefile.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- a/usr.bin/xinstall/Makefile	2023-09-23 19:18:49.165192183 -0700
-+++ b/usr.bin/xinstall/Makefile	2023-12-06 17:06:57.836888028 -0700
-@@ -14,7 +14,7 @@
- CFLAGS+=	-I${SRCTOP}/lib/libnetbsd
- 
- LIBADD=		md
--CFLAGS+=	-DWITH_MD5 -DWITH_RIPEMD160
-+CFLAGS+=		-I${BSDSRCDIR}/contrib/libc-vis -I${BSDSRCDIR}/lib/libnetbsd
- 
- .ifdef BOOTSTRAPPING
- # For the bootstrap we disable copy_file_range()
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.0/libc-msun-arch-subdir.patch b/pkgs/os-specific/bsd/freebsd/patches/14.0/libc-msun-arch-subdir.patch
deleted file mode 100644
index 4a69e85a986a..000000000000
--- a/pkgs/os-specific/bsd/freebsd/patches/14.0/libc-msun-arch-subdir.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- a/lib/libc/Makefile
-+++ b/lib/libc/Makefile
-@@ -194,7 +194,7 @@ SUBDIR.${MK_TESTS}+= tests
- # recording a build dependency
- CFLAGS+= -I${SRCTOP}/lib/libutil
- # Same issue with libm
--MSUN_ARCH_SUBDIR != ${MAKE} -B -C ${SRCTOP}/lib/msun -V ARCH_SUBDIR
-+MSUN_ARCH_SUBDIR = ${MACHINE_CPUARCH:S/i386/i387/}
- # unfortunately msun/src contains both private and public headers
- CFLAGS+= -I${SRCTOP}/lib/msun/${MSUN_ARCH_SUBDIR}
- .if ${MACHINE_CPUARCH} == "i386" || ${MACHINE_CPUARCH} == "amd64"
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.0/libc-no-force--lcompiler-rt.patch b/pkgs/os-specific/bsd/freebsd/patches/14.0/libc-no-force--lcompiler-rt.patch
deleted file mode 100644
index 60176fb73cf7..000000000000
--- a/pkgs/os-specific/bsd/freebsd/patches/14.0/libc-no-force--lcompiler-rt.patch
+++ /dev/null
@@ -1,10 +0,0 @@
---- a/lib/libc/Makefile
-+++ b/lib/libc/Makefile
-@@ -58,7 +58,6 @@ CFLAGS+=${CANCELPOINTS_CFLAGS}
- # Link with static libcompiler_rt.a.
- #
- LDFLAGS+= -nodefaultlibs
--LIBADD+=	compiler_rt
- 
- .if ${MK_SSP} != "no" && \
-     (${LIBC_ARCH} == "i386" || ${MACHINE_ARCH:Mpower*} != "")
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.0/libcxxrt-headers.patch b/pkgs/os-specific/bsd/freebsd/patches/14.0/libcxxrt-headers.patch
deleted file mode 100644
index a1418bd49975..000000000000
--- a/pkgs/os-specific/bsd/freebsd/patches/14.0/libcxxrt-headers.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- freebsd/lib/libcxxrt/Makefile	2024-05-30 14:27:42.328086005 -0700
-+++ freebsd/lib/libcxxrt/Makefile.mod	2024-05-30 14:27:48.048014581 -0700
-@@ -19,6 +19,8 @@
- SRCS+=		terminate.cc
- SRCS+=		typeinfo.cc
- 
-+INCS+=cxxabi.h
-+
- WARNS?=		0
- CFLAGS+=	-isystem ${SRCDIR} -nostdinc++
- CXXSTD?=	c++14
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.0/libifconfig-no-internal.patch b/pkgs/os-specific/bsd/freebsd/patches/14.0/libifconfig-no-internal.patch
deleted file mode 100644
index a84ca0ff89ff..000000000000
--- a/pkgs/os-specific/bsd/freebsd/patches/14.0/libifconfig-no-internal.patch
+++ /dev/null
@@ -1,36 +0,0 @@
-diff --git a/lib/libifconfig/Makefile b/lib/libifconfig/Makefile
-index 6bdb202bec1d..ebc626901cfc 100644
---- a/lib/libifconfig/Makefile
-+++ b/lib/libifconfig/Makefile
-@@ -1,7 +1,6 @@
- 
- PACKAGE=	lib${LIB}
- LIB=		ifconfig
--INTERNALLIB=	true
- 
- LIBADD=		m
- 
-@@ -36,8 +35,8 @@ SRCS+=	${GEN}
- CLEANFILES+= ${GEN}
- 
- # If libifconfig become public uncomment those two lines
--#INCSDIR=	${INCLUDEDIR}
--#INCS=		libifconfig.h libifconfig_sfp.h libifconfig_sfp_tables.h
-+INCSDIR=	${INCLUDEDIR}
-+INCS=		libifconfig.h libifconfig_sfp.h libifconfig_sfp_tables.h
- 
- #MAN=		libifconfig.3
- 
-diff --git a/lib/libifconfig/Symbol.map b/lib/libifconfig/Symbol.map
-index 2d80fb31652a..8b08947112e5 100644
---- a/lib/libifconfig/Symbol.map
-+++ b/lib/libifconfig/Symbol.map
-@@ -2,6 +2,8 @@ FBSD_1.6 {
- 	ifconfig_bridge_get_bridge_status;
- 	ifconfig_bridge_free_bridge_status;
- 	ifconfig_carp_get_info;
-+	ifconfig_carp_get_vhid;
-+	ifconfig_carp_set_info;
- 	ifconfig_close;
- 	ifconfig_create_interface;
- 	ifconfig_create_interface_vlan;
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.0/libnetbsd-do-install.patch b/pkgs/os-specific/bsd/freebsd/patches/14.0/libnetbsd-do-install.patch
deleted file mode 100644
index a7bd032d2be5..000000000000
--- a/pkgs/os-specific/bsd/freebsd/patches/14.0/libnetbsd-do-install.patch
+++ /dev/null
@@ -1,32 +0,0 @@
-diff --git a/Makefile b/Makefile
-index 22710f3d933..22effc848cf 100644
---- a/lib/libnetbsd/Makefile
-+++ b/lib/libnetbsd/Makefile
-@@ -9,6 +9,26 @@ CFLAGS+=	-I${.CURDIR}
- 
- SRCS+=	efun.c sockaddr_snprintf.c strsuftoll.c util.c util.h
- 
--INTERNALLIB=
-+INCSGROUPS= INCS SYSINCS NETINETINCS
-+
-+INCS+= \
-+	glob.h \
-+	pthread.h \
-+	rmd160.h \
-+	sha1.h \
-+	sha2.h \
-+	stdlib.h \
-+	util.h
-+
-+SYSINCSDIR= ${INCLUDEDIR}/sys
-+SYSINCS+= \
-+	sys/cdefs.h \
-+	sys/event.h \
-+	sys/types.h \
-+	sys/wait.h
-+
-+NETINETINCSDIR= ${INCLUDEDIR}/netinet
-+NETINETINCS+= \
-+	netinet/in.h
- 
- .include <bsd.lib.mk>
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.0/librpcsvc-include-subdir.patch b/pkgs/os-specific/bsd/freebsd/patches/14.0/librpcsvc-include-subdir.patch
deleted file mode 100644
index 38e06682869f..000000000000
--- a/pkgs/os-specific/bsd/freebsd/patches/14.0/librpcsvc-include-subdir.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- a/lib/librpcsvc/Makefile
-+++ b/lib/librpcsvc/Makefile
-@@ -20,7 +20,7 @@ OTHERSRCS+= yp_passwd.c yp_update.c
- 
- RPCCOM=	RPCGEN_CPP=${CPP:Q} rpcgen -C
- 
--INCDIRS= -I${SYSROOT:U${DESTDIR}}/usr/include/rpcsvc
-+INCDIRS= -I${INCLUDEDIR}/rpcsvc
- 
- CFLAGS+= -DYP ${INCDIRS}
- 
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.0/localedef.patch b/pkgs/os-specific/bsd/freebsd/patches/14.0/localedef.patch
deleted file mode 100644
index 73a0341bd324..000000000000
--- a/pkgs/os-specific/bsd/freebsd/patches/14.0/localedef.patch
+++ /dev/null
@@ -1,158 +0,0 @@
-diff --git a/include/_ctype.h b/include/_ctype.h
-index 91e6b1d14f6b..a6896b598da3 100644
---- a/include/_ctype.h
-+++ b/include/_ctype.h
-@@ -44,7 +44,7 @@
- #define	__CTYPE_H_
- 
- #include <sys/cdefs.h>
--#include <sys/_types.h>
-+#include <sys/types.h>
- 
- #define	_CTYPE_A	0x00000100L		/* Alpha */
- #define	_CTYPE_C	0x00000200L		/* Control */
-diff --git a/lib/libc/locale/collate.h b/lib/libc/locale/collate.h
-index 2d3723b49f5b..6bbff732b9d7 100644
---- a/lib/libc/locale/collate.h
-+++ b/lib/libc/locale/collate.h
-@@ -36,6 +36,7 @@
- #ifndef _COLLATE_H_
- #define	_COLLATE_H_
- 
-+#include <stdint.h>
- #include <sys/cdefs.h>
- #include <sys/types.h>
- #include <limits.h>
-diff --git a/usr.bin/localedef/charmap.c b/usr.bin/localedef/charmap.c
-index 44b7e3292eae..79c30b7cf372 100644
---- a/usr.bin/localedef/charmap.c
-+++ b/usr.bin/localedef/charmap.c
-@@ -31,6 +31,7 @@
- /*
-  * CHARMAP file handling for localedef.
-  */
-+#include <stdint.h>
- #include <sys/cdefs.h>
- #include <sys/types.h>
- #include <sys/tree.h>
-diff --git a/usr.bin/localedef/collate.c b/usr.bin/localedef/collate.c
-index 2a080773a95e..3f0030c638f5 100644
---- a/usr.bin/localedef/collate.c
-+++ b/usr.bin/localedef/collate.c
-@@ -31,6 +31,7 @@
- /*
-  * LC_COLLATE database generation routines for localedef.
-  */
-+#include <stdint.h>
- #include <sys/cdefs.h>
- #include <sys/types.h>
- #include <sys/tree.h>
-diff --git a/usr.bin/localedef/ctype.c b/usr.bin/localedef/ctype.c
-index ab7b76e57b2d..846c6d6480a8 100644
---- a/usr.bin/localedef/ctype.c
-+++ b/usr.bin/localedef/ctype.c
-@@ -32,6 +32,7 @@
- /*
-  * LC_CTYPE database generation routines for localedef.
-  */
-+#include <stdint.h>
- #include <sys/cdefs.h>
- #include <sys/tree.h>
- 
-diff --git a/usr.bin/localedef/localedef.c b/usr.bin/localedef/localedef.c
-index 5ff146d6f655..ed69aa1f0c0e 100644
---- a/usr.bin/localedef/localedef.c
-+++ b/usr.bin/localedef/localedef.c
-@@ -32,7 +32,7 @@
-  * POSIX localedef.
-  */
- #include <sys/cdefs.h>
--#include <sys/endian.h>
-+#include <endian.h>
- #include <sys/stat.h>
- #include <sys/types.h>
- 
-diff --git a/usr.bin/localedef/messages.c b/usr.bin/localedef/messages.c
-index 6b8eb9d684dd..0155821d0e56 100644
---- a/usr.bin/localedef/messages.c
-+++ b/usr.bin/localedef/messages.c
-@@ -31,6 +31,7 @@
- /*
-  * LC_MESSAGES database generation routines for localedef.
-  */
-+#include <stdint.h>
- #include <sys/cdefs.h>
- #include <stdio.h>
- #include <stdlib.h>
-diff --git a/usr.bin/localedef/monetary.c b/usr.bin/localedef/monetary.c
-index 7a77ac7e256c..7636c4deca1f 100644
---- a/usr.bin/localedef/monetary.c
-+++ b/usr.bin/localedef/monetary.c
-@@ -31,6 +31,7 @@
- /*
-  * LC_MONETARY database generation routines for localedef.
-  */
-+#include <stdint.h>
- #include <sys/cdefs.h>
- #include <stdio.h>
- #include <stdlib.h>
-diff --git a/usr.bin/localedef/numeric.c b/usr.bin/localedef/numeric.c
-index 5533b7c10e1a..9c47494f815c 100644
---- a/usr.bin/localedef/numeric.c
-+++ b/usr.bin/localedef/numeric.c
-@@ -31,6 +31,7 @@
- /*
-  * LC_NUMERIC database generation routines for localedef.
-  */
-+#include <stdint.h>
- #include <sys/cdefs.h>
- #include <stdio.h>
- #include <stdlib.h>
-diff --git a/usr.bin/localedef/parser.y b/usr.bin/localedef/parser.y
-index 23b3b54f8a6e..e01330f0152d 100644
---- a/usr.bin/localedef/parser.y
-+++ b/usr.bin/localedef/parser.y
-@@ -33,6 +33,7 @@
-  * POSIX localedef grammar.
-  */
- 
-+#include <stdint.h>
- #include <wchar.h>
- #include <stdio.h>
- #include <limits.h>
-diff --git a/usr.bin/localedef/scanner.c b/usr.bin/localedef/scanner.c
-index c6d45a993f28..b17670ef4b4a 100644
---- a/usr.bin/localedef/scanner.c
-+++ b/usr.bin/localedef/scanner.c
-@@ -32,6 +32,7 @@
-  * This file contains the "scanner", which tokenizes the input files
-  * for localedef for processing by the higher level grammar processor.
-  */
-+#include <stdint.h>
- #include <sys/cdefs.h>
- #include <stdio.h>
- #include <stdlib.h>
-diff --git a/usr.bin/localedef/time.c b/usr.bin/localedef/time.c
-index 7a56e244c921..0e409a742d0a 100644
---- a/usr.bin/localedef/time.c
-+++ b/usr.bin/localedef/time.c
-@@ -31,6 +31,7 @@
- /*
-  * LC_TIME database generation routines for localedef.
-  */
-+#include <stdint.h>
- #include <sys/cdefs.h>
- #include <stdio.h>
- #include <stdlib.h>
-diff --git a/usr.bin/localedef/wide.c b/usr.bin/localedef/wide.c
-index 062e120e6912..a199cddb198d 100644
---- a/usr.bin/localedef/wide.c
-+++ b/usr.bin/localedef/wide.c
-@@ -34,6 +34,7 @@
-  * to the wide character forms used internally by libc.  Unfortunately,
-  * this approach means that we need a method for each and every encoding.
-  */
-+#include <stdint.h>
- #include <sys/cdefs.h>
- #include <ctype.h>
- #include <stdlib.h>
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.0/mount-use-path.patch b/pkgs/os-specific/bsd/freebsd/patches/14.0/mount-use-path.patch
deleted file mode 100644
index 614c327dda69..000000000000
--- a/pkgs/os-specific/bsd/freebsd/patches/14.0/mount-use-path.patch
+++ /dev/null
@@ -1,18 +0,0 @@
-diff --git a/sbin/mount/mount.c b/sbin/mount/mount.c
-index 2fcc94e40818..7de6da1bb20e 100644
---- a/sbin/mount/mount.c
-+++ b/sbin/mount/mount.c
-@@ -155,12 +155,9 @@ exec_mountprog(const char *name, const char *execname, char *const argv[])
- 		EXIT(1);
- 	case 0:					/* Child. */
- 		/* Go find an executable. */
--		execvP(execname, _PATH_SYSPATH, argv);
-+		execvp(execname, argv);
- 		if (errno == ENOENT) {
- 			xo_warn("exec %s not found", execname);
--			if (execname[0] != '/') {
--				xo_warnx("in path: %s", _PATH_SYSPATH);
--			}
- 		}
- 		EXIT(1);
- 	default:				/* Parent. */
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.0/mtree-Makefile.patch b/pkgs/os-specific/bsd/freebsd/patches/14.0/mtree-Makefile.patch
deleted file mode 100644
index 2a6e560d1d28..000000000000
--- a/pkgs/os-specific/bsd/freebsd/patches/14.0/mtree-Makefile.patch
+++ /dev/null
@@ -1,13 +0,0 @@
---- a/contrib/mtree/Makefile	2023-12-04 23:02:13.919144141 -0700
-+++ b/contrib/mtree/Makefile		2023-12-04 23:02:58.371810109 -0700
-@@ -10,8 +10,8 @@
- SRCS=  compare.c crc.c create.c excludes.c misc.c mtree.c spec.c specspec.c \
-        verify.c getid.c pack_dev.c only.c
- .if (${HOSTPROG:U} == "")
--DPADD+= ${LIBUTIL}
--LDADD+= -lutil
-+LIBADD+= ${LIBUTIL}
-+#LIBADD+= -lutil
- .endif
-
- CPPFLAGS+=	-I${NETBSDSRCDIR}/sbin/mknod
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.0/no-perms-BSD.include.dist.patch b/pkgs/os-specific/bsd/freebsd/patches/14.0/no-perms-BSD.include.dist.patch
deleted file mode 100644
index 985617ee0f45..000000000000
--- a/pkgs/os-specific/bsd/freebsd/patches/14.0/no-perms-BSD.include.dist.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- a/etc/mtree/BSD.include.dist
-+++ b/etc/mtree/BSD.include.dist
-@@ -3,7 +3,7 @@
- # Please see the file src/etc/mtree/README before making changes to this file.
- #
- 
--/set type=dir uname=root gname=wheel mode=0755
-+/set type=dir
- .
-     arpa
-     ..
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.0/rc-user.patch b/pkgs/os-specific/bsd/freebsd/patches/14.0/rc-user.patch
deleted file mode 100644
index 27e8f9a13f21..000000000000
--- a/pkgs/os-specific/bsd/freebsd/patches/14.0/rc-user.patch
+++ /dev/null
@@ -1,17 +0,0 @@
-diff --git a/libexec/rc/rc b/libexec/rc/rc
-index 0ea61a4b2c0a..d9bfb228224c 100644
---- a/libexec/rc/rc
-+++ b/libexec/rc/rc
-@@ -87,6 +87,12 @@ if ! [ -e ${firstboot_sentinel} ]; then
- 	skip_firstboot="-s firstboot"
- fi
- 
-+if [ -z "$USER_LOGIN" ]; then
-+        skip="$skip -s user"
-+else
-+        skip="$skip -k user"
-+fi
-+
- # Do a first pass to get everything up to $early_late_divider so that
- # we can do a second pass that includes $local_startup directories
- #
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.0/rtld-no-force--lcompiler-rt.patch b/pkgs/os-specific/bsd/freebsd/patches/14.0/rtld-no-force--lcompiler-rt.patch
deleted file mode 100644
index 45f0d0c51eec..000000000000
--- a/pkgs/os-specific/bsd/freebsd/patches/14.0/rtld-no-force--lcompiler-rt.patch
+++ /dev/null
@@ -1,10 +0,0 @@
---- a/libexec/rtld-elf/Makefile
-+++ b/libexec/rtld-elf/Makefile
-@@ -86,7 +86,6 @@ 
- 
- # Some of the required math functions (div & mod) are implemented in
- # libcompiler_rt on some architectures.
--LIBADD+=	compiler_rt
- 
- .include <bsd.prog.mk>
- ${PROG_FULL}:  ${VERSION_MAP}
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.0/sys-gnu-date.patch b/pkgs/os-specific/bsd/freebsd/patches/14.0/sys-gnu-date.patch
deleted file mode 100644
index 2356446baf85..000000000000
--- a/pkgs/os-specific/bsd/freebsd/patches/14.0/sys-gnu-date.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/sys/conf/newvers.sh b/sys/conf/newvers.sh
-index c594724d814..d5287c7b992 100644
---- a/sys/conf/newvers.sh
-+++ b/sys/conf/newvers.sh
-@@ -177,7 +177,7 @@ u=${USER:-root}
- d=$(pwd)
- h=${HOSTNAME:-$(hostname)}
- if [ -n "$SOURCE_DATE_EPOCH" ]; then
--	if ! t=$(date -r $SOURCE_DATE_EPOCH 2>/dev/null); then
-+	if ! t=$(date -d @$SOURCE_DATE_EPOCH 2>/dev/null); then
- 		echo "Invalid SOURCE_DATE_EPOCH" >&2
- 		exit 1
- 	fi
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.0/sys-no-explicit-intrinsics-dep.patch b/pkgs/os-specific/bsd/freebsd/patches/14.0/sys-no-explicit-intrinsics-dep.patch
deleted file mode 100644
index 5cf926d4519b..000000000000
--- a/pkgs/os-specific/bsd/freebsd/patches/14.0/sys-no-explicit-intrinsics-dep.patch
+++ /dev/null
@@ -1,42 +0,0 @@
---- a/sys/modules/aesni/Makefile	2023-12-16 09:19:28.454892154 -0700
-+++ b/sys/Modules/aesni/Makefile	2023-12-16 09:19:41.975047684 -0700
-@@ -1,6 +1,5 @@
- 
- .PATH: ${SRCTOP}/sys/crypto/aesni
--.PATH: ${SRCTOP}/contrib/llvm-project/clang/lib/Headers
- 
- KMOD=	aesni
- SRCS=	aesni.c
-@@ -39,8 +38,8 @@
- aesni_ghash.o: aesni.h
- aesni_wrap.o: aesni.h
- aesni_ccm.o: aesni.h
--intel_sha1.o: sha_sse.h immintrin.h shaintrin.h tmmintrin.h xmmintrin.h
--intel_sha256.o: sha_sse.h immintrin.h shaintrin.h tmmintrin.h xmmintrin.h
-+intel_sha1.o: sha_sse.h
-+intel_sha256.o: sha_sse.h
- 
- .include <bsd.kmod.mk>
- 
-diff --git a/sys/modules/blake2/Makefile b/sys/modules/blake2/Makefile
-index e4b3fb9f126..5bfd9c2ae02 100644
---- a/sys/modules/blake2/Makefile
-+++ b/sys/modules/blake2/Makefile
-@@ -3,7 +3,6 @@
- .PATH:	${SRCTOP}/sys/contrib/libb2
- .PATH:	${SRCTOP}/sys/crypto/blake2
- .PATH:	${SRCTOP}/sys/opencrypto
--.PATH:	${SRCTOP}/contrib/llvm-project/clang/lib/Headers
- 
- KMOD	= blake2
- 
-@@ -64,8 +63,7 @@ ${src:S/.c/.o/}: ${src}
- 	    -D_MM_MALLOC_H_INCLUDED -Wno-unused-function ${.IMPSRC}
- 	${CTFCONVERT_CMD}
- 
--${src:S/.c/.o/}: intrin.h emmintrin.h tmmintrin.h smmintrin.h immintrin.h \
--    x86intrin.h ${SRCS:M*.h}
-+${src:S/.c/.o/}: ${SRCS:M*.h}
- .endfor
- 
- # FreeBSD-specific sources:
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.0/tinfo-host-cc.patch b/pkgs/os-specific/bsd/freebsd/patches/14.0/tinfo-host-cc.patch
deleted file mode 100644
index 6446322a8a0a..000000000000
--- a/pkgs/os-specific/bsd/freebsd/patches/14.0/tinfo-host-cc.patch
+++ /dev/null
@@ -1,15 +0,0 @@
---- a/lib/ncurses/tinfo/Makefile	2023-12-26 23:02:07.827892619 -0800
-+++ b/lib/ncurses/tinfo/Makefile	2023-12-26 23:01:24.175546100 -0800
-@@ -282,10 +282,10 @@
- build-tools: make_hash make_keys
- 
- make_keys: make_keys.c names.c ncurses_def.h ${HEADERS} ${BUILD_TOOLS_META}
--	${CC:N${CCACHE_BIN}} -o $@ ${CFLAGS} ${NCURSES_DIR}/ncurses/tinfo/make_keys.c
-+	${CC_HOST:N${CCACHE_BIN}} -o $@ ${CFLAGS} ${NCURSES_DIR}/ncurses/tinfo/make_keys.c
- 
- make_hash: make_hash.c hashsize.h ncurses_def.h ${HEADERS} ${BUILD_TOOLS_META}
--	${CC:N${CCACHE_BIN}} -o $@ ${CFLAGS} -DMAIN_PROGRAM \
-+	${CC_HOST:N${CCACHE_BIN}} -o $@ ${CFLAGS} -DMAIN_PROGRAM \
- 		${NCURSES_DIR}/ncurses/tinfo/make_hash.c
- .endif
- .if ${MK_DIRDEPS_BUILD} == "yes" && ${MACHINE} != "host"
