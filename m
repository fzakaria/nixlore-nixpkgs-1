From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_47_=E2=86=92_48?=
Date: Wed, 05 Mar 2025 04:28:21 +0000
Message-ID: <386514.c2699781561@nixpkgs.nixlore.dev>
In-Reply-To: <386514@nixpkgs.nixlore.dev>
References: <386514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386514#issuecomment-2699781561
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python3.pkgs.gst-python` test fails with:
```
1/3 Test plugins             FAIL            0.07s   exit status 1
>>> MSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 GST_PLUGIN_PATH_1_0=/build/gst-python-1.24.10/build:/nix/store/8gm168ia7ic20zkjdg64ky53whd0lrh6-gstreamer-1.24.10/lib/gstreamer-1.0:/nix/store/pbpz09wj08ahjrp8b4hy1xf6vbipmwq8-gst-plugins-base-1.24.10/lib/gstreamer-1.0:/build/gst-python-1.24.10/build/plugin:/build/gst-python-1.24.10/testsuite GST_OVERRIDE_SRC_PATH=/build/gst-python-1.24.10/testsuite/../gi/overrides GST_PLUGIN_LOADING_WHITELIST=gstreamer:gst-plugins-base:gst-python@/build/gst-python-1.24.10/build MESON_TEST_ITERATION=1 GST_OVERRIDE_BUILD_PATH=/build/gst-python-1.24.10/build/testsuite/../gi/overrides ASAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1 GST_REGISTRY='/build/gst-python-1.24.10/build/testsuite/Test plugins.registry' UBSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 MALLOC_PERTURB_=114 /nix/store/26yi95240650jxp5dj78xzch70i1kzlz-python3-3.12.9/bin/python3.12 /build/gst-python-1.24.10/build/../testsuite/runtests.py test_plugin.py
 ✀  
stderr:
Traceback (most recent call last):
  File "/build/gst-python-1.24.10/build/../testsuite/runtests.py", line 61, in <module>
    suite = _tests_suite()
            ^^^^^^^^^^^^^^
  File "/build/gst-python-1.24.10/build/../testsuite/runtests.py", line 44, in _tests_suite
    return loader.loadTestsFromNames(testcases)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/26yi95240650jxp5dj78xzch70i1kzlz-python3-3.12.9/lib/python3.12/unittest/loader.py", line 207, in loadTestsFromNames
    suites = [self.loadTestsFromName(name, module) for name in names]
              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/26yi95240650jxp5dj78xzch70i1kzlz-python3-3.12.9/lib/python3.12/unittest/loader.py", line 137, in loadTestsFromName
    module = __import__(module_name)
             ^^^^^^^^^^^^^^^^^^^^^^^
  File "/build/gst-python-1.24.10/testsuite/test_plugin.py", line 24, in <module>
    from common import TestCase, unittest
  File "/build/gst-python-1.24.10/testsuite/common.py", line 36, in <module>
    from gi.repository import Gst
  File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 921, in _load_unlocked
  File "<frozen importlib._bootstrap>", line 813, in module_from_spec
  File "/nix/store/v3b0vpdpz9vsc445amrw0j1gpdj0wgb3-python3.12-pygobject-3.51.0/lib/python3.12/site-packages/gi/importer.py", line 147, in create_module
    dynamic_module = load_overrides(introspection_module)
                     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/v3b0vpdpz9vsc445amrw0j1gpdj0wgb3-python3.12-pygobject-3.51.0/lib/python3.12/site-packages/gi/overrides/__init__.py", line 98, in load_overrides
    override_mod = importlib.import_module(override_package_name)
                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/26yi95240650jxp5dj78xzch70i1kzlz-python3-3.12.9/lib/python3.12/importlib/__init__.py", line 90, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/build/gst-python-1.24.10/testsuite/../gi/overrides/Gst.py", line 798, in <module>
    real_functions = [o for o in inspect.getmembers(Gst) if isinstance(o[1], type(Gst.init))]
                                 ^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/26yi95240650jxp5dj78xzch70i1kzlz-python3-3.12.9/lib/python3.12/inspect.py", line 614, in getmembers
    return _getmembers(object, predicate, getattr)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/26yi95240650jxp5dj78xzch70i1kzlz-python3-3.12.9/lib/python3.12/inspect.py", line 592, in _getmembers
    value = getter(object, key)
            ^^^^^^^^^^^^^^^^^^^
  File "/nix/store/v3b0vpdpz9vsc445amrw0j1gpdj0wgb3-python3.12-pygobject-3.51.0/lib/python3.12/site-packages/gi/module.py", line 204, in __getattr__
    wrapper = info.get_value()
              ^^^^^^^^^^^^^^^^
RuntimeError: unable to get value


2/3 Test fundamentals        FAIL            0.07s   exit status 1
>>> MSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 GST_PLUGIN_PATH_1_0=/build/gst-python-1.24.10/build:/nix/store/8gm168ia7ic20zkjdg64ky53whd0lrh6-gstreamer-1.24.10/lib/gstreamer-1.0:/nix/store/pbpz09wj08ahjrp8b4hy1xf6vbipmwq8-gst-plugins-base-1.24.10/lib/gstreamer-1.0:/build/gst-python-1.24.10/build/plugin:/build/gst-python-1.24.10/testsuite GST_REGISTRY='/build/gst-python-1.24.10/build/testsuite/Test fundamentals.registry' GST_OVERRIDE_SRC_PATH=/build/gst-python-1.24.10/testsuite/../gi/overrides GST_PLUGIN_LOADING_WHITELIST=gstreamer:gst-plugins-base:gst-python@/build/gst-python-1.24.10/build MESON_TEST_ITERATION=1 GST_OVERRIDE_BUILD_PATH=/build/gst-python-1.24.10/build/testsuite/../gi/overrides UBSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 ASAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1 MALLOC_PERTURB_=190 /nix/store/26yi95240650jxp5dj78xzch70i1kzlz-python3-3.12.9/bin/python3.12 /build/gst-python-1.24.10/build/../testsuite/runtests.py test_types.py
 ✀  
stderr:
Traceback (most recent call last):
  File "/build/gst-python-1.24.10/build/../testsuite/runtests.py", line 61, in <module>
    suite = _tests_suite()
            ^^^^^^^^^^^^^^
  File "/build/gst-python-1.24.10/build/../testsuite/runtests.py", line 44, in _tests_suite
    return loader.loadTestsFromNames(testcases)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/26yi95240650jxp5dj78xzch70i1kzlz-python3-3.12.9/lib/python3.12/unittest/loader.py", line 207, in loadTestsFromNames
    suites = [self.loadTestsFromName(name, module) for name in names]
              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/26yi95240650jxp5dj78xzch70i1kzlz-python3-3.12.9/lib/python3.12/unittest/loader.py", line 137, in loadTestsFromName
    module = __import__(module_name)
             ^^^^^^^^^^^^^^^^^^^^^^^
  File "/build/gst-python-1.24.10/testsuite/test_types.py", line 24, in <module>
    from common import TestCase
  File "/build/gst-python-1.24.10/testsuite/common.py", line 36, in <module>
    from gi.repository import Gst
  File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 921, in _load_unlocked
  File "<frozen importlib._bootstrap>", line 813, in module_from_spec
  File "/nix/store/v3b0vpdpz9vsc445amrw0j1gpdj0wgb3-python3.12-pygobject-3.51.0/lib/python3.12/site-packages/gi/importer.py", line 147, in create_module
    dynamic_module = load_overrides(introspection_module)
                     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/v3b0vpdpz9vsc445amrw0j1gpdj0wgb3-python3.12-pygobject-3.51.0/lib/python3.12/site-packages/gi/overrides/__init__.py", line 98, in load_overrides
    override_mod = importlib.import_module(override_package_name)
                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/26yi95240650jxp5dj78xzch70i1kzlz-python3-3.12.9/lib/python3.12/importlib/__init__.py", line 90, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/build/gst-python-1.24.10/testsuite/../gi/overrides/Gst.py", line 798, in <module>
    real_functions = [o for o in inspect.getmembers(Gst) if isinstance(o[1], type(Gst.init))]
                                 ^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/26yi95240650jxp5dj78xzch70i1kzlz-python3-3.12.9/lib/python3.12/inspect.py", line 614, in getmembers
    return _getmembers(object, predicate, getattr)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/26yi95240650jxp5dj78xzch70i1kzlz-python3-3.12.9/lib/python3.12/inspect.py", line 592, in _getmembers
    value = getter(object, key)
            ^^^^^^^^^^^^^^^^^^^
  File "/nix/store/v3b0vpdpz9vsc445amrw0j1gpdj0wgb3-python3.12-pygobject-3.51.0/lib/python3.12/site-packages/gi/module.py", line 204, in __getattr__
    wrapper = info.get_value()
              ^^^^^^^^^^^^^^^^
RuntimeError: unable to get value


3/3 Test gst                 FAIL            0.08s   exit status 1
>>> MSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 GST_PLUGIN_PATH_1_0=/build/gst-python-1.24.10/build:/nix/store/8gm168ia7ic20zkjdg64ky53whd0lrh6-gstreamer-1.24.10/lib/gstreamer-1.0:/nix/store/pbpz09wj08ahjrp8b4hy1xf6vbipmwq8-gst-plugins-base-1.24.10/lib/gstreamer-1.0:/build/gst-python-1.24.10/build/plugin:/build/gst-python-1.24.10/testsuite GST_OVERRIDE_SRC_PATH=/build/gst-python-1.24.10/testsuite/../gi/overrides GST_PLUGIN_LOADING_WHITELIST=gstreamer:gst-plugins-base:gst-python@/build/gst-python-1.24.10/build MESON_TEST_ITERATION=1 GST_OVERRIDE_BUILD_PATH=/build/gst-python-1.24.10/build/testsuite/../gi/overrides ASAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1 GST_REGISTRY='/build/gst-python-1.24.10/build/testsuite/Test gst.registry' MALLOC_PERTURB_=19 UBSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 /nix/store/26yi95240650jxp5dj78xzch70i1kzlz-python3-3.12.9/bin/python3.12 /build/gst-python-1.24.10/build/../testsuite/runtests.py test_gst.py
 ✀  
stderr:
Traceback (most recent call last):
  File "/build/gst-python-1.24.10/build/../testsuite/runtests.py", line 61, in <module>
    suite = _tests_suite()
            ^^^^^^^^^^^^^^
  File "/build/gst-python-1.24.10/build/../testsuite/runtests.py", line 44, in _tests_suite
    return loader.loadTestsFromNames(testcases)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/26yi95240650jxp5dj78xzch70i1kzlz-python3-3.12.9/lib/python3.12/unittest/loader.py", line 207, in loadTestsFromNames
    suites = [self.loadTestsFromName(name, module) for name in names]
              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/26yi95240650jxp5dj78xzch70i1kzlz-python3-3.12.9/lib/python3.12/unittest/loader.py", line 137, in loadTestsFromName
    module = __import__(module_name)
             ^^^^^^^^^^^^^^^^^^^^^^^
  File "/build/gst-python-1.24.10/testsuite/test_gst.py", line 23, in <module>
    from common import TestCase, unittest
  File "/build/gst-python-1.24.10/testsuite/common.py", line 36, in <module>
    from gi.repository import Gst
  File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 921, in _load_unlocked
  File "<frozen importlib._bootstrap>", line 813, in module_from_spec
  File "/nix/store/v3b0vpdpz9vsc445amrw0j1gpdj0wgb3-python3.12-pygobject-3.51.0/lib/python3.12/site-packages/gi/importer.py", line 147, in create_module
    dynamic_module = load_overrides(introspection_module)
                     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/v3b0vpdpz9vsc445amrw0j1gpdj0wgb3-python3.12-pygobject-3.51.0/lib/python3.12/site-packages/gi/overrides/__init__.py", line 98, in load_overrides
    override_mod = importlib.import_module(override_package_name)
                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/26yi95240650jxp5dj78xzch70i1kzlz-python3-3.12.9/lib/python3.12/importlib/__init__.py", line 90, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/build/gst-python-1.24.10/testsuite/../gi/overrides/Gst.py", line 798, in <module>
    real_functions = [o for o in inspect.getmembers(Gst) if isinstance(o[1], type(Gst.init))]
                                 ^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/26yi95240650jxp5dj78xzch70i1kzlz-python3-3.12.9/lib/python3.12/inspect.py", line 614, in getmembers
    return _getmembers(object, predicate, getattr)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/26yi95240650jxp5dj78xzch70i1kzlz-python3-3.12.9/lib/python3.12/inspect.py", line 592, in _getmembers
    value = getter(object, key)
            ^^^^^^^^^^^^^^^^^^^
  File "/nix/store/v3b0vpdpz9vsc445amrw0j1gpdj0wgb3-python3.12-pygobject-3.51.0/lib/python3.12/site-packages/gi/module.py", line 204, in __getattr__
    wrapper = info.get_value()
              ^^^^^^^^^^^^^^^^
RuntimeError: unable to get value



Summary of Failures:

1/3 Test plugins      FAIL            0.07s   exit status 1
2/3 Test fundamentals FAIL            0.07s   exit status 1
3/3 Test gst          FAIL            0.08s   exit status 1

Ok:                 0   
Expected Fail:      0   
Fail:               3   
Unexpected Pass:    0   
Skipped:            0   
Timeout:            0   
```
https://github.com/GNOME/pygobject/compare/3.50.0...3.51.0 starts requiring `girepository-2.0` but I haven't done any bisection.

**Edit(jtojnar):** It fails at runtime too: https://gitlab.freedesktop.org/gstreamer/gstreamer/-/issues/4301
