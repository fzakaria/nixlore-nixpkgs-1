From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages: get rid of uses of nose
Date: Mon, 29 Jul 2024 16:21:06 +0000
Message-ID: <326513.c2256369701@nixpkgs.nixlore.dev>
In-Reply-To: <326513@nixpkgs.nixlore.dev>
References: <326513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326513#issuecomment-2256369701
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried to make a patch for `pydy`:
```diff
diff --git a/pydy/codegen/tests/test_c_code.py b/pydy/codegen/tests/test_c_code.py
index 24b6784..5af9287 100644
--- a/pydy/codegen/tests/test_c_code.py
+++ b/pydy/codegen/tests/test_c_code.py
@@ -2,9 +2,10 @@
 
 import os
 
+import pytest
+
 from pkg_resources import parse_version
 import sympy as sm
-from nose.tools import assert_raises
 
 from ...models import multi_mass_spring_damper
 from ..c_code import CMatrixGenerator
@@ -40,7 +41,8 @@ class TestCMatrixGenerator():
         # Make sure an error is risen if not enough arguments are provided.
         arguments = self.arguments[:-1]
 
-        assert_raises(ValueError, CMatrixGenerator, arguments, self.matrices)
+        with pytest.raises(ValueError):
+            CMatrixGenerator(arguments, self.matrices)
 
     def test_generate_cse(self):
 
diff --git a/pydy/tests/test_utils.py b/pydy/tests/test_utils.py
index cc27c81..4b2bf9f 100644
--- a/pydy/tests/test_utils.py
+++ b/pydy/tests/test_utils.py
@@ -1,8 +1,9 @@
 #!/usr/bin/env python
 
+import pytest
+
 from pkg_resources import parse_version
 from setuptools import __version__ as SETUPTOOLS_VERSION
-from nose.tools import assert_raises
 
 from sympy import cos, sin, tan, sqrt, Matrix
 from sympy.physics.mechanics import dynamicsymbols
@@ -20,7 +21,7 @@ def test_sympy_equal_to_or_newer_than():
     assert sympy_equal_to_or_newer_than('0.6.5', '0.7.6.dev')
     assert not sympy_equal_to_or_newer_than('0.7.7', '0.7.6.dev')
     if parse_version(SETUPTOOLS_VERSION) >= parse_version('8.0'):
-        with assert_raises(ValueError):
+        with pytest.raises(ValueError):
             sympy_equal_to_or_newer_than('0.7.7', '0.7.6-git')
 
 
diff --git a/pydy/viz/tests/test_scene.py b/pydy/viz/tests/test_scene.py
index 9bb4c83..1673a64 100644
--- a/pydy/viz/tests/test_scene.py
+++ b/pydy/viz/tests/test_scene.py
@@ -4,11 +4,12 @@ import os
 import shutil
 import glob
 
+import pytest
+
 import numpy as np
 from numpy.testing import assert_allclose
 from sympy import symbols
 import sympy.physics.mechanics as me
-from nose.tools import assert_raises
 
 from ...system import System
 from ..shapes import Sphere
@@ -129,13 +130,13 @@ class TestScene(object):
         scene = Scene(self.ref_frame, self.origin, self.viz_frame,
                       times=self.sys.times)
 
-        with assert_raises(ValueError):
+        with pytest.raises(ValueError):
             scene.system = self.sys
 
         scene = Scene(self.ref_frame, self.origin, self.viz_frame,
                       system=self.sys)
 
-        with assert_raises(ValueError):
+        with pytest.raises(ValueError):
             scene.times = self.sys.times
 
     def test_clear_trajectories(self):
diff --git a/pydy/viz/tests/test_shapes.py b/pydy/viz/tests/test_shapes.py
index 767e0ce..487e061 100644
--- a/pydy/viz/tests/test_shapes.py
+++ b/pydy/viz/tests/test_shapes.py
@@ -2,9 +2,11 @@
 
 # external
 import numpy as np
+import pytest
+
 from sympy import symbols
 from numpy.testing import assert_allclose
-from nose.tools import assert_raises
+
 try:
     import pythreejs as p3js
 except ImportError:
@@ -29,19 +31,19 @@ def test_shape():
 
     shape.name = 'shape1'
     assert shape.name == 'shape1'
-    with assert_raises(TypeError):
+    with pytest.raises(TypeError):
         shape.name = 1
 
     shape.color = 'red'
     assert shape.color == 'red'
-    with assert_raises(ValueError):
+    with pytest.raises(ValueError):
         shape.color = 'puke'
 
     shape.material = "water"
     assert shape.material == "water"
     shape.material = "WATER"
     assert shape.material == "WATER"
-    with assert_raises(ValueError):
+    with pytest.raises(ValueError):
         shape.material = 'fluffy cloth'
 
     assert shape.generate_dict() == {"color": "red",
diff --git a/setup.py b/setup.py
index 0e230d6..5aeaacf 100644
--- a/setup.py
+++ b/setup.py
@@ -50,7 +50,7 @@ setup(
     packages=find_packages(),
     install_requires=install_requires,
     extras_require=extras_require,
-    tests_require=['nose>=1.3.7'],
+    tests_require=['pytest'],
     test_suite='nose.collector',
     include_package_data=True,
     classifiers=[
```

However there is many failling tests: 
```
=================================== test session starts ===================================
platform linux -- Python 3.12.4, pytest-8.2.2, pluggy-1.5.0
rootdir: /home/sigmanificient/pydy
collected 71 items                                                                        

pydy/codegen/tests/test_c_code.py FFFFFFFFF                                         [ 12%]
pydy/codegen/tests/test_cython_code.py FFFF.                                        [ 19%]
pydy/codegen/tests/test_octave_code.py .                                            [ 21%]
pydy/codegen/tests/test_ode_function_generator.py ...FFFF..FFF...                   [ 42%]
pydy/tests/test_models.py ...                                                       [ 46%]
pydy/tests/test_system.py FFFFFFFFFFF.                                              [ 63%]
pydy/tests/test_utils.py ...                                                        [ 67%]
pydy/viz/tests/test_scene.py FFFFFFFF                                               [ 78%]
pydy/viz/tests/test_shapes.py ...............                                       [100%]

======================================== FAILURES =========================================
...
======================= 39 failed, 32 passed, 3 warnings in 35.88s ========================
```



https://github.com/pydy/pydy/issues/490
