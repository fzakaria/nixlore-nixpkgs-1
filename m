From: "Henner Zeller" <h.zeller@acm.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openroad: Use recommended swig SWIG_Python_AppendOutput() workaround
Date: Fri, 03 Jan 2025 11:27:20 +0000
Message-ID: <370563.patch.6865042ec34b@nixpkgs.nixlore.dev>
In-Reply-To: <370563@nixpkgs.nixlore.dev>
References: <370563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370563/commits/6865042ec34b46de27a1e5649f622cde49c67af7
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update patch to use recommended swit update workaround
according to https://www.swig.org/Release/CHANGES.current (2024-06-15)
---
 .../science/electronics/openroad/swig43-compat.patch      | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/science/electronics/openroad/swig43-compat.patch b/pkgs/applications/science/electronics/openroad/swig43-compat.patch
index 97456f84d4d5..9bc49991e8e6 100644
--- a/pkgs/applications/science/electronics/openroad/swig43-compat.patch
+++ b/pkgs/applications/science/electronics/openroad/swig43-compat.patch
@@ -1,5 +1,3 @@
-diff --git a/src/odb/src/swig/python/dbtypes.i b/src/odb/src/swig/python/dbtypes.i
-index 37305d55e..d85f2915e 100644
 --- a/src/odb/src/swig/python/dbtypes.i
 +++ b/src/odb/src/swig/python/dbtypes.i
 @@ -271,7 +271,7 @@ WRAP_OBJECT_RETURN_REF(odb::dbViaParams, params_return)
@@ -7,7 +5,7 @@ index 37305d55e..d85f2915e 100644
    for(std::vector<odb::dbShape>::iterator it = $1->begin(); it != $1->end(); it++) {
      PyObject *o = SWIG_NewInstanceObj(&(*it), tf, 0);
 -    $result = SWIG_Python_AppendOutput($result, o);
-+    $result = SWIG_Python_AppendOutput($result, o, 0);
++    $result = SWIG_AppendOutput($result, o);
    }
  }
  
@@ -16,7 +14,7 @@ index 37305d55e..d85f2915e 100644
      PyObject *layer_swig = SWIG_NewInstanceObj(layer, tf, 0);
      PyObject *tuple = PyTuple_Pack(2, PyFloat_FromDouble(value), layer_swig);
 -    $result = SWIG_Python_AppendOutput($result, tuple);
-+    $result = SWIG_Python_AppendOutput($result, tuple, 0);
++    $result = SWIG_AppendOutput($result, tuple);
    }
  }
  
@@ -24,7 +22,7 @@ index 37305d55e..d85f2915e 100644
    for(auto it = $1->begin(); it != $1->end(); it++) {
      PyObject *obj = PyInt_FromLong((long)*it);
 -    $result = SWIG_Python_AppendOutput($result, obj);
-+    $result = SWIG_Python_AppendOutput($result, obj, 0);
++    $result = SWIG_AppendOutput($result, obj);
    }
  }
  
