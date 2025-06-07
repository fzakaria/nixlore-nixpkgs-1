From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] root5: fix building with python 3.13
Date: Sat, 07 Jun 2025 17:41:33 +0000
Message-ID: <414801.patch.f39ad37ed150@nixpkgs.nixlore.dev>
In-Reply-To: <414801@nixpkgs.nixlore.dev>
References: <414801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414801/commits/f39ad37ed1503e7392675e2e3dad04e10c1e7e93
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/root5/package.nix                  |  4 ++++
 .../ro/root5/python313-PyCFunction_Call.patch      | 14 ++++++++++++++
 2 files changed, 18 insertions(+)
 create mode 100644 pkgs/by-name/ro/root5/python313-PyCFunction_Call.patch

diff --git a/pkgs/by-name/ro/root5/package.nix b/pkgs/by-name/ro/root5/package.nix
index 760eda7bb7e8..abffe178a93f 100644
--- a/pkgs/by-name/ro/root5/package.nix
+++ b/pkgs/by-name/ro/root5/package.nix
@@ -85,6 +85,10 @@ stdenv.mkDerivation rec {
     # Backport Python 3.11 fix to v5 from v6.26
     # https://github.com/root-project/root/commit/484deb056dacf768aba4954073b41105c431bffc
     ./root5-python311-fix.patch
+
+    # Backport Python 3.13 fix to v5 from v6.25
+    # https://github.com/root-project/root/commit/9aa67a863482eef8cf50850b9ac3724e35f58781
+    ./python313-PyCFunction_Call.patch
   ];
 
   # https://github.com/root-project/root/issues/13216
diff --git a/pkgs/by-name/ro/root5/python313-PyCFunction_Call.patch b/pkgs/by-name/ro/root5/python313-PyCFunction_Call.patch
new file mode 100644
index 000000000000..a447b4760d0d
--- /dev/null
+++ b/pkgs/by-name/ro/root5/python313-PyCFunction_Call.patch
@@ -0,0 +1,14 @@
+--- a/bindings/pyroot/src/TCustomPyTypes.cxx
++++ b/bindings/pyroot/src/TCustomPyTypes.cxx
+@@ -240,7 +240,11 @@
+ // the function is globally shared, so set and reset its "self" (ok, b/c of GIL)
+    Py_INCREF( self );
+    func->m_self = self;
++#if PY_VERSION_HEX >= 0x03090000
++   PyObject* result = PyObject_Call( (PyObject*)func, args, kw );
++#else
+    PyObject* result = PyCFunction_Call( (PyObject*)func, args, kw );
++#endif
+    func->m_self = 0;
+    Py_DECREF( self );
+    Py_DECREF( args );
