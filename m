From: "amadejkastelic" <amadejkastelic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gst-python: fix darwin build
Date: Thu, 08 May 2025 15:17:37 +0000
Message-ID: <405195.c2863431099@nixpkgs.nixlore.dev>
In-Reply-To: <405195@nixpkgs.nixlore.dev>
References: <405195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405195#issuecomment-2863431099
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar I can reproduce this locally on master:

```bash
➜  nixpkgs git:(master) nix build .#python3Packages.gst-python                          
error: builder for '/nix/store/6sxdryxnjqbyhj1if9hxazxsmxl3a06w-python3.12-gst-python-1.26.0.drv' failed with exit code 4;
       last 25 log lines:
       > >>> MSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 GST_OVERRIDE_SRC_PATH=/private/tmp/nix-build-python3.12-gst-python-1.26.0.drv-0/gst-python-1.26.0/testsuite/../gi/overrides GST_PLUGIN_LOADING_WHITELIST=gstreamer:gst-plugins-base:gst-python@/private/tmp/nix-build-python3.12-gst-python-1.26.0.drv-0/gst-python-1.26.0/build DYLD_LIBRARY_PATH=/private/tmp/nix-build-python3.12-gst-python-1.26.0.drv-0/gst-python-1.26.0/build/../gst-plugins-bad/gst-libs/gst/analytics:/nix/store/j7m61zllj4az8vgdj0dwfn5iakq1h8n6-gstreamer-1.26.0/lib:/nix/store/5s7hjsg5r5c4xywm6x9hif9v32i63ynx-gst-plugins-base-1.26.0/lib:/nix/store/5s7hjsg5r5c4xywm6x9hif9v32i63ynx-gst-plugins-base-1.26.0/lib:/nix/store/j7m61zllj4az8vgdj0dwfn5iakq1h8n6-gstreamer-1.26.0/lib:/nix/store/j7m61zllj4az8vgdj0dwfn5iakq1h8n6-gstreamer-1.26.0/lib:/nix/store/5s7hjsg5r5c4xywm6x9hif9v32i63ynx-gst-plugins-base-1.26.0/lib:/nix/store/j7m61zllj4az8vgdj0dwfn5iakq1h8n6-gstreamer-1.26.0/lib:/nix/store/5s7hjsg5r5c4xywm6x9hif9v32i63ynx-gst-plugins-base-1.26.0/lib:/nix/store/5s7hjsg5r5c4xywm6x9hif9v32i63ynx-gst-plugins-base-1.26.0/lib:/nix/store/5s7hjsg5r5c4xywm6x9hif9v32i63ynx-gst-plugins-base-1.26.0/lib:/nix/store/5s7hjsg5r5c4xywm6x9hif9v32i63ynx-gst-plugins-base-1.26.0/lib:/nix/store/5s7hjsg5r5c4xywm6x9hif9v32i63ynx-gst-plugins-base-1.26.0/lib:/nix/store/5s7hjsg5r5c4xywm6x9hif9v32i63ynx-gst-plugins-base-1.26.0/lib:/nix/store/5s7hjsg5r5c4xywm6x9hif9v32i63ynx-gst-plugins-base-1.26.0/lib:/nix/store/hv9igvbzrmhmj264zglglp5c0yqzmc0x-gst-plugins-bad-1.26.0/lib:/nix/store/8xcvadbsbdqgc1901lzfqmcgbzj7lbqv-gst-rtsp-server-1.26.0/lib:/private/tmp/nix-build-python3.12-gst-python-1.26.0.drv-0/gst-python-1.26.0/build/../gst-plugins-base/gst-libs/gst/video:/nix/store/j7m61zllj4az8vgdj0dwfn5iakq1h8n6-gstreamer-1.26.0/lib:/nix/store/5s7hjsg5r5c4xywm6x9hif9v32i63ynx-gst-plugins-base-1.26.0/lib:/nix/store/5s7hjsg5r5c4xywm6x9hif9v32i63ynx-gst-plugins-base-1.26.0/lib:/nix/store/j7m61zllj4az8vgdj0dwfn5iakq1h8n6-gstreamer-1.26.0/lib:/nix/store/j7m61zllj4az8vgdj0dwfn5iakq1h8n6-gstreamer-1.26.0/lib:/nix/store/5s7hjsg5r5c4xywm6x9hif9v32i63ynx-gst-plugins-base-1.26.0/lib:/nix/store/j7m61zllj4az8vgdj0dwfn5iakq1h8n6-gstreamer-1.26.0/lib:/nix/store/5s7hjsg5r5c4xywm6x9hif9v32i63ynx-gst-plugins-base-1.26.0/lib:/nix/store/5s7hjsg5r5c4xywm6x9hif9v32i63ynx-gst-plugins-base-1.26.0/lib:/nix/store/5s7hjsg5r5c4xywm6x9hif9v32i63ynx-gst-plugins-base-1.26.0/lib:/nix/store/5s7hjsg5r5c4xywm6x9hif9v32i63ynx-gst-plugins-base-1.26.0/lib:/nix/store/5s7hjsg5r5c4xywm6x9hif9v32i63ynx-gst-plugins-base-1.26.0/lib:/nix/store/5s7hjsg5r5c4xywm6x9hif9v32i63ynx-gst-plugins-base-1.26.0/lib:/nix/store/5s7hjsg5r5c4xywm6x9hif9v32i63ynx-gst-plugins-base-1.26.0/lib:/nix/store/hv9igvbzrmhmj264zglglp5c0yqzmc0x-gst-plugins-bad-1.26.0/lib:/nix/store/8xcvadbsbdqgc1901lzfqmcgbzj7lbqv-gst-rtsp-server-1.26.0/lib MESON_TEST_ITERATION=1 GST_OVERRIDE_BUILD_PATH=/private/tmp/nix-build-python3.12-gst-python-1.26.0.drv-0/gst-python-1.26.0/build/testsuite/../gi/overrides GI_TYPELIB_PATH=/nix/store/gqn2vxh8d478b628smiqg9mb4frv83yd-glib-2.82.5/lib/girepository-1.0:/nix/store/mxm4iyksx36bylc1y7a2h909g4qlwsz4-gobject-introspection-1.82.0/lib/girepository-1.0:/nix/store/hv9igvbzrmhmj264zglglp5c0yqzmc0x-gst-plugins-bad-1.26.0/lib/girepository-1.0:/nix/store/8xcvadbsbdqgc1901lzfqmcgbzj7lbqv-gst-rtsp-server-1.26.0/lib/girepository-1.0:/nix/store/j7m61zllj4az8vgdj0dwfn5iakq1h8n6-gstreamer-1.26.0/lib/girepository-1.0:/nix/store/5s7hjsg5r5c4xywm6x9hif9v32i63ynx-gst-plugins-base-1.26.0/lib/girepository-1.0:/nix/store/0a6j36sijxl2v556iccs3q9n016lh0i4-gobject-introspection-wrapped-1.82.0/lib/girepository-1.0:/private/tmp/nix-build-python3.12-gst-python-1.26.0.drv-0/gst-python-1.26.0/build/../gst-plugins-bad/gst-libs/gst/analytics:/private/tmp/nix-build-python3.12-gst-python-1.26.0.drv-0/gst-python-1.26.0/build/../gst-plugins-base/gst-libs/gst/video GST_REGISTRY='/private/tmp/nix-build-python3.12-gst-python-1.26.0.drv-0/gst-python-1.26.0/build/testsuite/Test analytics.registry' GST_PLUGIN_PATH_1_0=/private/tmp/nix-build-python3.12-gst-python-1.26.0.drv-0/gst-python-1.26.0/build:/nix/store/j7m61zllj4az8vgdj0dwfn5iakq1h8n6-gstreamer-1.26.0/lib/gstreamer-1.0:/nix/store/5s7hjsg5r5c4xywm6x9hif9v32i63ynx-gst-plugins-base-1.26.0/lib/gstreamer-1.0:/private/tmp/nix-build-python3.12-gst-python-1.26.0.drv-0/gst-python-1.26.0/build/plugin:/private/tmp/nix-build-python3.12-gst-python-1.26.0.drv-0/gst-python-1.26.0/testsuite ASAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1 MALLOC_PERTURB_=132 UBSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 /nix/store/vfdk6q81hdjqjfiqz8f92hibdck3kmn6-python3-3.12.10/bin/python3.12 /private/tmp/nix-build-python3.12-gst-python-1.26.0.drv-0/gst-python-1.26.0/build/../testsuite/runtests.py test_analytics.py
       >  ✀
       > stderr:
       >
       > (gst-plugin-scanner:85151): GStreamer-WARNING **: 15:16:55.353: Failed to load plugin '/private/tmp/nix-build-python3.12-gst-python-1.26.0.drv-0/gst-python-1.26.0/build/gi/overrides/_gi_gst.cpython-312-darwin.so': dlopen(/private/tmp/nix-build-python3.12-gst-python-1.26.0.drv-0/gst-python-1.26.0/build/gi/overrides/_gi_gst.cpython-312-darwin.so, 0x0006): symbol not found in flat namespace '_PyBool_Type'
       >
       > (gst-plugin-scanner:85151): GStreamer-WARNING **: 15:16:55.363: Failed to load plugin '/private/tmp/nix-build-python3.12-gst-python-1.26.0.drv-0/gst-python-1.26.0/build/gi/overrides/_gi_gst_analytics.cpython-312-darwin.so': dlopen(/private/tmp/nix-build-python3.12-gst-python-1.26.0.drv-0/gst-python-1.26.0/build/gi/overrides/_gi_gst_analytics.cpython-312-darwin.so, 0x0006): symbol not found in flat namespace '_PyCapsule_Type'
       >
       >
       >
       > Summary of Failures:
       >
       > 1/4 Test gst          TIMEOUT        30.10s   killed by signal 15 SIGTERM
       > 2/4 Test fundamentals TIMEOUT        30.08s   killed by signal 15 SIGTERM
       > 3/4 Test plugins      TIMEOUT        30.07s   killed by signal 15 SIGTERM
       > 4/4 Test analytics    TIMEOUT        30.06s   killed by signal 15 SIGTERM
       >
       > Ok:                 0
       > Expected Fail:      0
       > Fail:               0
       > Unexpected Pass:    0
       > Skipped:            0
       > Timeout:            4
       >
       > Full log written to /private/tmp/nix-build-python3.12-gst-python-1.26.0.drv-0/gst-python-1.26.0/build/meson-logs/testlog.txt
       For full logs, run:
         nix-store -l /nix/store/6sxdryxnjqbyhj1if9hxazxsmxl3a06w-python3.12-gst-python-1.26.0.drv
```

Strangely enough, if I run the same command again, it builds fine.
