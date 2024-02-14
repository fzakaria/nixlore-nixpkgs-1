From: "hashelq" <105644136+hashelq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update libsndfile.py.patch
Date: Wed, 14 Feb 2024 04:52:34 +0000
Message-ID: <288721.patch.d105957b3876@nixpkgs.nixlore.dev>
In-Reply-To: <288721@nixpkgs.nixlore.dev>
References: <288721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288721/commits/d105957b3876adae0d65d30f8114364acb1111bf
X-GitHub-Login: hashelq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../wavefile/libsndfile.py.patch              | 36 +++++++++++--------
 1 file changed, 22 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/wavefile/libsndfile.py.patch b/pkgs/development/python-modules/wavefile/libsndfile.py.patch
index 6e10e6b6c03c..807221c48a3e 100644
--- a/pkgs/development/python-modules/wavefile/libsndfile.py.patch
+++ b/pkgs/development/python-modules/wavefile/libsndfile.py.patch
@@ -1,18 +1,26 @@
 diff --git a/wavefile/libsndfile.py b/wavefile/libsndfile.py
-index 67f0a46..ce066ee 100644
+index 89c670f..fa19e1d 100644
 --- a/wavefile/libsndfile.py
 +++ b/wavefile/libsndfile.py
-@@ -19,11 +19,11 @@ import numpy as np
- if sys.platform == "win32":
-     dllName = 'libsndfile-1'
- elif "linux" in sys.platform:
--    dllName = 'libsndfile.so.1'
-+    dllName = '@libsndfile@'
- elif "cygwin" in sys.platform:
-     dllName = 'libsndfile-1.dll'
- elif "darwin" in sys.platform:
--    dllName = 'libsndfile.dylib'
-+    dllName = '@libsndfile@'
- else:
-     dllName = 'libsndfile'
+@@ -17,20 +17,7 @@ import ctypes as ct
+ import numpy as np
  
+ def _libfilename():
+-    for system, libname in [
+-        ('win32', 'libsndfile-1'),
+-        ('cygwin', 'libsndfile-1.dll'),
+-        ('darwin', 'libsndfile.dylib'),
+-        ('linux', 'libsndfile.so.1'),
+-        ('freebsd', 'libsndfile.so.1'),
+-        ('', 'libsndfile'),
+-    ]:
+-        if system in sys.platform:
+-            return libname
+-    raise Exception(
+-        'No libsndfile dll name mapping for platform {}.'
+-        .format(sys.platform)
+-    )
++    return "@libsndfile@"
+ 
+ dllName = _libfilename()
+ _lib=None
