From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.gpuctypes: remove duplicated patch file
Date: Mon, 03 Jun 2024 14:27:24 +0000
Message-ID: <316931.patch.e55a4dcb7396@nixpkgs.nixlore.dev>
In-Reply-To: <316931@nixpkgs.nixlore.dev>
References: <316931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316931/commits/e55a4dcb7396ba44f36c1d14e1e7c12b39add859
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gpuctypes/fix-dlopen-cuda.patch           | 32 -------------------
 1 file changed, 32 deletions(-)
 delete mode 100644 pkgs/development/python-modules/gpuctypes/fix-dlopen-cuda.patch

diff --git a/pkgs/development/python-modules/gpuctypes/fix-dlopen-cuda.patch b/pkgs/development/python-modules/gpuctypes/fix-dlopen-cuda.patch
deleted file mode 100644
index 8d3b69e35e11..000000000000
--- a/pkgs/development/python-modules/gpuctypes/fix-dlopen-cuda.patch
+++ /dev/null
@@ -1,32 +0,0 @@
-diff --git a/gpuctypes/cuda.py b/gpuctypes/cuda.py
-index acba81c..aac5fc7 100644
---- a/gpuctypes/cuda.py
-+++ b/gpuctypes/cuda.py
-@@ -143,9 +143,25 @@ def char_pointer_cast(string, encoding='utf-8'):
- 
- 
- 
-+NAME_TO_PATHS = {
-+    "libcuda.so": ["@driverLink@/lib/libcuda.so"],
-+    "libnvrtc.so": ["@libnvrtc@"],
-+}
-+def _try_dlopen(name):
-+    try:
-+        return ctypes.CDLL(name)
-+    except OSError:
-+        pass
-+    for candidate in NAME_TO_PATHS.get(name, []):
-+        try:
-+            return ctypes.CDLL(candidate)
-+        except OSError:
-+	     pass
-+    raise RuntimeError(f"{name} not found")
-+
- _libraries = {}
--_libraries['libcuda.so'] = ctypes.CDLL(ctypes.util.find_library('cuda'))
--_libraries['libnvrtc.so'] = ctypes.CDLL(ctypes.util.find_library('nvrtc'))
-+_libraries['libcuda.so'] = _try_dlopen('libcuda.so')
-+_libraries['libnvrtc.so'] = _try_dlopen('libnvrtc.so')
- 
- 
- cuuint32_t = ctypes.c_uint32
