From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_47_=E2=86=92_48?=
Date: Fri, 14 Mar 2025 20:47:16 +0000
Message-ID: <386514.c2725714800@nixpkgs.nixlore.dev>
In-Reply-To: <386514@nixpkgs.nixlore.dev>
References: <386514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386514#issuecomment-2725714800
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [patch](https://gitlab.gnome.org/GNOME/pygobject/-/commit/cf88f6ecdd8d3510658cd38f8e8c7a8385f0a478) resolved the `gst-python` error but there is still another issue:

Details
```
1/3 Test plugins             FAIL            0.85s   exit status 1
>>> MSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 GST_OVERRIDE_SRC_PATH=/build/gst-python-1.24.10/testsuite/../gi/overrides GST_PLUGIN_PATH_1_0=/build/gst-python-1.24.10/build:/nix/store/kz4f7bhsigg38ni0qxb26z6j1vh1f2ar-gstreamer-1.24.10/lib/gstreamer-1.0:/nix/store/rri22shhl364wfgx2d8q09b04030vymj-gst-plugins-base-1.24.10/lib/gstreamer-1.0:/build/gst-python-1.24.10/build/plugin:/build/gst-python-1.24.10/testsuite GST_PLUGIN_LOADING_WHITELIST=gstreamer:gst-plugins-base:gst-python@/build/gst-python-1.24.10/build MESON_TEST_ITERATION=1 MALLOC_PERTURB_=55 GST_OVERRIDE_BUILD_PATH=/build/gst-python-1.24.10/build/testsuite/../gi/overrides ASAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1 GST_REGISTRY='/build/gst-python-1.24.10/build/testsuite/Test plugins.registry' UBSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 /nix/store/26yi95240650jxp5dj78xzch70i1kzlz-python3-3.12.9/bin/python3.12 /build/gst-python-1.24.10/build/../testsuite/runtests.py test_plugin.py
 ✀  
stderr:

(gst-plugin-scanner:313): GStreamer-WARNING **: 20:27:42.985: Failed to load plugin '/build/gst-python-1.24.10/build/gi/overrides/_gi_gst.cpython-312-x86_64-linux-gnu.so': /build/gst-python-1.24.10/build/gi/overrides/_gi_gst.cpython-312-x86_64-linux-gnu.so: undefined symbol: PyExc_ValueError

ERROR: Caught a segmentation fault while loading plugin file:
/build/gst-python-1.24.10/build/plugin/libgstpython.so

Please either:
- remove it and restart.
- run with --gst-disable-segtrap --gst-disable-registry-fork and debug.

(gst-plugin-scanner:317): GStreamer-WARNING **: 20:27:43.123: Failed to load plugin '/build/gst-python-1.24.10/build/gi/overrides/_gi_gst.cpython-312-x86_64-linux-gnu.so': /build/gst-python-1.24.10/build/gi/overrides/_gi_gst.cpython-312-x86_64-linux-gnu.so: undefined symbol: PyExc_ValueError

ERROR: Caught a segmentation fault while loading plugin file:
/build/gst-python-1.24.10/build/plugin/libgstpython.so

Please either:
- remove it and restart.
- run with --gst-disable-segtrap --gst-disable-registry-fork and debug.

ERROR: Caught a segmentation fault while loading plugin file:
/build/gst-python-1.24.10/build/plugin/libgstpython.so

Please either:
- remove it and restart.
- run with --gst-disable-segtrap --gst-disable-registry-fork and debug.

ERROR: Caught a segmentation fault while loading plugin file:
/build/gst-python-1.24.10/build/plugin/libgstpython.so

Please either:
- remove it and restart.
- run with --gst-disable-segtrap --gst-disable-registry-fork and debug.
E
======================================================================
ERROR: testLoad (test_plugin.TestPlugin.testLoad)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/gst-python-1.24.10/testsuite/test_plugin.py", line 34, in testLoad
    p = Gst.parse_launch ("fakesrc ! test_identity_py name=id ! fakesink")
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
gi.repository.GLib.GError: gst_parse_error: no element "test_identity_py" (1)

----------------------------------------------------------------------
Ran 1 test in 0.646s

FAILED (errors=1)


2/3 Test gst                 FAIL            1.07s   exit status 1
>>> MSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 MALLOC_PERTURB_=64 GST_OVERRIDE_SRC_PATH=/build/gst-python-1.24.10/testsuite/../gi/overrides GST_PLUGIN_PATH_1_0=/build/gst-python-1.24.10/build:/nix/store/kz4f7bhsigg38ni0qxb26z6j1vh1f2ar-gstreamer-1.24.10/lib/gstreamer-1.0:/nix/store/rri22shhl364wfgx2d8q09b04030vymj-gst-plugins-base-1.24.10/lib/gstreamer-1.0:/build/gst-python-1.24.10/build/plugin:/build/gst-python-1.24.10/testsuite GST_PLUGIN_LOADING_WHITELIST=gstreamer:gst-plugins-base:gst-python@/build/gst-python-1.24.10/build MESON_TEST_ITERATION=1 GST_OVERRIDE_BUILD_PATH=/build/gst-python-1.24.10/build/testsuite/../gi/overrides ASAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1 GST_REGISTRY='/build/gst-python-1.24.10/build/testsuite/Test gst.registry' UBSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 /nix/store/26yi95240650jxp5dj78xzch70i1kzlz-python3-3.12.9/bin/python3.12 /build/gst-python-1.24.10/build/../testsuite/runtests.py test_gst.py
 ✀  
stderr:

(gst-plugin-scanner:314): GStreamer-WARNING **: 20:27:42.988: Failed to load plugin '/build/gst-python-1.24.10/build/gi/overrides/_gi_gst.cpython-312-x86_64-linux-gnu.so': /build/gst-python-1.24.10/build/gi/overrides/_gi_gst.cpython-312-x86_64-linux-gnu.so: undefined symbol: PyExc_ValueError

ERROR: Caught a segmentation fault while loading plugin file:
/build/gst-python-1.24.10/build/plugin/libgstpython.so

Please either:
- remove it and restart.
- run with --gst-disable-segtrap --gst-disable-registry-fork and debug.

(gst-plugin-scanner:316): GStreamer-WARNING **: 20:27:43.116: Failed to load plugin '/build/gst-python-1.24.10/build/gi/overrides/_gi_gst.cpython-312-x86_64-linux-gnu.so': /build/gst-python-1.24.10/build/gi/overrides/_gi_gst.cpython-312-x86_64-linux-gnu.so: undefined symbol: PyExc_ValueError

ERROR: Caught a segmentation fault while loading plugin file:
/build/gst-python-1.24.10/build/plugin/libgstpython.so

Please either:
- remove it and restart.
- run with --gst-disable-segtrap --gst-disable-registry-fork and debug.

ERROR: Caught a segmentation fault while loading plugin file:
/build/gst-python-1.24.10/build/plugin/libgstpython.so

Please either:
- remove it and restart.
- run with --gst-disable-segtrap --gst-disable-registry-fork and debug.

ERROR: Caught a segmentation fault while loading plugin file:
/build/gst-python-1.24.10/build/plugin/libgstpython.so

Please either:
- remove it and restart.
- run with --gst-disable-segtrap --gst-disable-registry-fork and debug.
...FF.....
======================================================================
FAIL: testNotDeinitialized (test_gst.TestNotInitialized.testNotDeinitialized)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/gst-python-1.24.10/testsuite/test_gst.py", line 70, in testNotDeinitialized
    with self.assertRaises(assert_type):
         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
AssertionError: NotInitialized not raised

======================================================================
FAIL: testNotInitialized (test_gst.TestNotInitialized.testNotInitialized)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/gst-python-1.24.10/testsuite/test_gst.py", line 48, in testNotInitialized
    with self.assertRaises(assert_type):
         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
AssertionError: NotInitialized not raised

----------------------------------------------------------------------
Ran 10 tests in 0.856s

FAILED (failures=2)


3/3 Test fundamentals        OK              1.92s

Summary of Failures:

1/3 Test plugins      FAIL            0.85s   exit status 1
2/3 Test gst          FAIL            1.07s   exit status 1

Ok:                 1   
Expected Fail:      0   
Fail:               2   
Unexpected Pass:    0   
Skipped:            0   
Timeout:            0   

Full log written to /build/gst-python-1.24.10/build/meson-logs/testlog.txt
```
**Edit:** Hoping GStreamer bump will fix it: #390268

**Edit:** It does not. Applying https://gitlab.freedesktop.org/gstreamer/gstreamer/-/merge_requests/8653 fixes one of the tests. Opened https://gitlab.freedesktop.org/gstreamer/gstreamer/-/issues/4322 for the latter.
