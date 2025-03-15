From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_47_=E2=86=92_48?=
Date: Sat, 15 Mar 2025 00:45:45 +0000
Message-ID: <386514.c2726069964@nixpkgs.nixlore.dev>
In-Reply-To: <386514@nixpkgs.nixlore.dev>
References: <386514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386514#issuecomment-2726069964
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are still two test failures in `gjs`:

1.
	Details```
	test:         gjs:JS / Gtk3
	start time:   00:28:00
	duration:     0.37s
	result:       exit status 0
	command:      ENABLE_GTK=yes TOP_BUILDDIR=/build/gjs-1.83.90/build G_FILENAME_ENCODING=latin1 UBSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 LD_LIBRARY_PATH=/build/gjs-1.83.90/build/:/build/gjs-1.83.90/b
	uild:/build/gjs-1.83.90/build/subprojects/gobject-introspection-tests:/build/gjs-1.83.90/build/installed-tests/js:/build/gjs-1.83.90/build/installed-tests/js/libgjstesttools TSAN_OPTIONS=history_size=5,force_seq_cst_atomics=1,suppressions
	=/build/gjs-1.83.90/installed-tests/extra/tsan.supp GJS_PATH='' G_SLICE=always-malloc GSETTINGS_BACKEND=memory GJS_DEBUG_OUTPUT=stderr ASAN_OPTIONS=intercept_tls_get_addr=0 DYLD_LIBRARY_PATH=/build/gjs-1.83.90/build:/build/gjs-1.83.90/bui
	ld/subprojects/gobject-introspection-tests:/build/gjs-1.83.90/build/installed-tests/js:/build/gjs-1.83.90/build/installed-tests/js/libgjstesttools GI_TYPELIB_PATH=/build/gjs-1.83.90/build:/build/gjs-1.83.90/build/subprojects/gobject-intro
	spection-tests:/build/gjs-1.83.90/build/installed-tests/js:/build/gjs-1.83.90/build/installed-tests/js/libgjstesttools:/nix/store/50057srf0sz09f3klcras78867wk3sfz-glib-2.84.0/lib/girepository-1.0:/nix/store/x47f69xz73vqbf56ndmwxwbvlifjs5n
	d-gobject-introspection-wrapped-1.83.4/lib/girepository-1.0:/nix/store/g37x9xqbwhipp0pbpx805shdw2c901ak-at-spi2-core-2.55.90/lib/girepository-1.0:/nix/store/241sliwr2sp490h58n8jcl2fh69rd5f9-gdk-pixbuf-2.42.12/lib/girepository-1.0:/nix/sto
	re/5mn6z8bfqk76ca83a1rdb6rhmbzsj6c2-gsettings-desktop-schemas-48.rc/lib/girepository-1.0:/nix/store/sv5fk7d85drx86bnymrn7di2y0lfxzb4-harfbuzz-10.2.0/lib/girepository-1.0:/nix/store/8r4psnr5fk66z4l8ms47iqz0i4gfpb65-pango-1.56.2/lib/girepos
	itory-1.0:/nix/store/3yascbh82by508rbg9rnqx7rl4s12fb6-gtk+3-3.24.49/lib/girepository-1.0:/nix/store/w33j43hpxdwzrz9mbscrrp5z2brafm6h-gobject-introspection-1.83.4/lib/girepository-1.0 GSETTINGS_SCHEMA_DIR=/build/gjs-1.83.90/build/installed
	-tests/js GJS_DEBUG_TOPICS='' MSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 GJS_USE_UNINSTALLED_FILES=1 MESON_TEST_ITERATION=1 MALLOC_PERTURB_=149 LC_ALL=C.utf8 NO_AT_BRIDGE=1 G_DEBUG=fatal-warnings,fata
	l-criticals LSAN_OPTIONS=fast_unwind_on_malloc=0,exitcode=23,suppressions=/build/gjs-1.83.90/installed-tests/extra/lsan.supp /build/gjs-1.83.90/build/installed-tests/js/minijasmine /build/gjs-1.83.90/build/../installed-tests/js/testGtk3.j
	s
	----------------------------------- stdout -----------------------------------
	1..33
	ok 1 Gtk overrides UI template sets up internal and public template children
	ok 2 Gtk overrides UI template sets up public template children with the correct widgets
	ok 3 Gtk overrides UI template sets up internal template children with the correct widgets
	ok 4 Gtk overrides UI template connects template callbacks to the correct handler
	ok 5 Gtk overrides UI template binds template callbacks to the correct object
	ok 6 Gtk overrides UI template from resource sets up internal and public template children
	ok 7 Gtk overrides UI template from resource sets up public template children with the correct widgets
	ok 8 Gtk overrides UI template from resource sets up internal template children with the correct widgets
	ok 9 Gtk overrides UI template from resource connects template callbacks to the correct handler
	ok 10 Gtk overrides UI template from resource binds template callbacks to the correct object
	ok 11 Gtk overrides UI template from file sets up internal and public template children
	ok 12 Gtk overrides UI template from file sets up public template children with the correct widgets
	ok 13 Gtk overrides UI template from file sets up internal template children with the correct widgets
	ok 14 Gtk overrides UI template from file connects template callbacks to the correct handler
	ok 15 Gtk overrides UI template from file binds template callbacks to the correct object
	ok 16 Gtk overrides Class inheriting from template class sets up internal and public template children # SKIP pending
	ok 17 Gtk overrides Class inheriting from template class sets up public template children with the correct widgets # SKIP pending
	ok 18 Gtk overrides Class inheriting from template class sets up internal template children with the correct widgets # SKIP pending
	ok 19 Gtk overrides Class inheriting from template class connects template callbacks to the correct handler # SKIP pending
	ok 20 Gtk overrides Class inheriting from template class binds template callbacks to the correct object # SKIP pending
	ok 21 Gtk overrides sets CSS names on classes
	ok 22 Gtk overrides static inheritance works
	ok 23 Gtk overrides avoid crashing when GTK vfuncs are called in garbage collection
	ok 24 Gtk overrides GTK vfuncs are not called if the object is disposed
	ok 25 Gtk overrides destroy signal is emitted while disposing objects
	ok 26 Gtk overrides destroy signal is not emitted when objects are garbage collected
	ok 27 Gtk overrides accepts string in place of GdkAtom
	ok 28 Gtk overrides accepts null in place of GdkAtom as GDK_NONE
	ok 29 Gtk overrides uses the correct GType for null child properties
	ok 30 Gtk overrides can create a Gtk.TreeIter with accessible stamp field
	ok 31 Gtk overrides can get style properties using GObject.Value
	not ok 32 Gtk overrides can pass a parent object to a child at construction
	# Message: Expected false to be true.
	# Stack:
	#   error properties: Object({ matches: Function })
	#   <Jasmine>
	#   @/build/gjs-1.83.90/build/../installed-tests/js/testGtk3.js:320:36
	#   <Jasmine>
	#   setTimeout/source<@resource:///org/gnome/gjs/modules/esm/_timers.js:72:9
	#   _init/GLib.MainLoop.prototype.runAsync/</<@resource:///org/gnome/gjs/modules/core/overrides/GLib.js:263:34
	ok 33 Gtk overrides does not leak instance when connecting template signal
	```
	Upstream issue: https://gitlab.gnome.org/GNOME/gjs/-/issues/681#note_2377099

2. :heavy_check_mark:
	Details```
	test:         gjs:Scripts / Warnings
	start time:   00:27:58
	duration:     1.02s
	result:       exit status 0
	command:      MALLOC_PERTURB_=215 ENABLE_GTK=yes TOP_BUILDDIR=/build/gjs-1.83.90/build G_FILENAME_ENCODING=latin1 UBSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 LD_LIBRARY_PATH=/build/gjs-1.83.90/build/:
	/build/gjs-1.83.90/build:/build/gjs-1.83.90/build/subprojects/gobject-introspection-tests:/build/gjs-1.83.90/build/installed-tests/js:/build/gjs-1.83.90/build/installed-tests/js/libgjstesttools TSAN_OPTIONS=history_size=5,force_seq_cst_at
	omics=1,suppressions=/build/gjs-1.83.90/installed-tests/extra/tsan.supp GJS_PATH='' G_SLICE=always-malloc GSETTINGS_BACKEND=memory GJS_DEBUG_OUTPUT=stderr ASAN_OPTIONS=intercept_tls_get_addr=0 DYLD_LIBRARY_PATH=/build/gjs-1.83.90/build:/b
	uild/gjs-1.83.90/build/subprojects/gobject-introspection-tests:/build/gjs-1.83.90/build/installed-tests/js:/build/gjs-1.83.90/build/installed-tests/js/libgjstesttools GI_TYPELIB_PATH=/build/gjs-1.83.90/build:/build/gjs-1.83.90/build/subpr
	ojects/gobject-introspection-tests:/build/gjs-1.83.90/build/installed-tests/js:/build/gjs-1.83.90/build/installed-tests/js/libgjstesttools:/nix/store/50057srf0sz09f3klcras78867wk3sfz-glib-2.84.0/lib/girepository-1.0:/nix/store/x47f69xz73v
	qbf56ndmwxwbvlifjs5nd-gobject-introspection-wrapped-1.83.4/lib/girepository-1.0:/nix/store/g37x9xqbwhipp0pbpx805shdw2c901ak-at-spi2-core-2.55.90/lib/girepository-1.0:/nix/store/241sliwr2sp490h58n8jcl2fh69rd5f9-gdk-pixbuf-2.42.12/lib/girep
	ository-1.0:/nix/store/5mn6z8bfqk76ca83a1rdb6rhmbzsj6c2-gsettings-desktop-schemas-48.rc/lib/girepository-1.0:/nix/store/sv5fk7d85drx86bnymrn7di2y0lfxzb4-harfbuzz-10.2.0/lib/girepository-1.0:/nix/store/8r4psnr5fk66z4l8ms47iqz0i4gfpb65-pang
	o-1.56.2/lib/girepository-1.0:/nix/store/3yascbh82by508rbg9rnqx7rl4s12fb6-gtk+3-3.24.49/lib/girepository-1.0:/nix/store/w33j43hpxdwzrz9mbscrrp5z2brafm6h-gobject-introspection-1.83.4/lib/girepository-1.0 GSETTINGS_SCHEMA_DIR=/build/gjs-1.8
	3.90/build/installed-tests/js GJS_DEBUG_TOPICS='' MSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 GJS_USE_UNINSTALLED_FILES=1 MESON_TEST_ITERATION=1 LC_ALL=C.utf8 NO_AT_BRIDGE=1 G_DEBUG=fatal-warnings,fata
	l-criticals LSAN_OPTIONS=fast_unwind_on_malloc=0,exitcode=23,suppressions=/build/gjs-1.83.90/installed-tests/extra/lsan.supp /build/gjs-1.83.90/installed-tests/scripts/testWarnings.sh
	----------------------------------- stdout -----------------------------------
	ok 1 - overwriting method with Signals.addSignalMethods() should warn
	ok 2 - passing too many arguments to a GI function should warn
	ok 3 - file and line number are logged for syntax errors
	not ok 4 - Issue 443 GObject wrapper disposed warning
	1..4
	----------------------------------- stderr -----------------------------------
	Trace/breakpoint trap (core dumped)
	Trace/breakpoint trap (core dumped)
	==============================================================================
	```
	**Edit:** After adding [libsegfault](https://github.com/NixOS/nixpkgs/pull/200971) and patching `gjs`:

	```patch
	--- a/installed-tests/scripts/testWarnings.sh
	+++ b/installed-tests/scripts/testWarnings.sh
	@@ -115,7 +115,7 @@ EOF
	 
	 # Avoid "Unable to connect to the accessibility bus.." errors in test runner
	 export GTK_A11Y=none
	-$gjs -m gcWrapperWarning.js 2>&1 | \
	+$gjs -m gcWrapperWarning.js 2>&1 | tee crash.log | \
	     grep -q 'Wrapper for GObject.*was disposed, cannot set property string-object'
	 test $? -eq 0
	 report "Issue 443 GObject wrapper disposed warning"
	```
	I found that we were missing GTK 4 requirement:

	```
	(gjs-console:1449): Gjs-CRITICAL **: 01:37:59.965: JS ERROR: Error: Requiring Gtk, version 4.0: Typelib file for namespace 'Gtk', version '4.0' not found
	require@resource:///org/gnome/gjs/modules/esm/gi.js:16:28
	@gi://Gtk:3:25
	 0# (anonymous namespace)::segabort_handler(int) in /nix/store/ijz7v5ll833wd3clbhia600jjgxah4nr-libsegfault-0-unstable-2022-11-13/lib/libsegfault.so
	 1# 0x00007FFFF7640F30 in /nix/store/6q2mknq81cyscjmkv72fpcsvan56qhmg-glibc-2.40-66/lib/libc.so.6
	 2# g_logv in /nix/store/50057srf0sz09f3klcras78867wk3sfz-glib-2.84.0/lib/libglib-2.0.so.0
	 3# g_log in /nix/store/50057srf0sz09f3klcras78867wk3sfz-glib-2.84.0/lib/libglib-2.0.so.0
	 4# gjs_log_exception_full(JSContext*, JS::Handle<JS::Value>, JS::Handle<JSString*>, GLogLevelFlags) at ../gjs/jsapi-util.cpp:537
	 5# on_context_module_rejected_log_exception(JSContext*, unsigned int, JS::Value*) at ../gjs/context.cpp:587
	 6# js::InternalCallOrConstruct(JSContext*, JS::CallArgs const&, js::MaybeConstruct, js::CallReason) in /nix/store/1r27gn9v5gwdaskw951y568hvwg5n7vy-spidermonkey-128.5.0/lib/libmozjs-128.so
	 7# js::Call(JSContext*, JS::Handle<JS::Value>, JS::Handle<JS::Value>, js::AnyInvokeArgs const&, JS::MutableHandle<JS::Value>, js::CallReason) in /nix/store/1r27gn9v5gwdaskw951y568hvwg5n7vy-spidermonkey-128.5.0/lib/libmozjs-128.so
	 8# PromiseReactionJob(JSContext*, unsigned int, JS::Value*) in /nix/store/1r27gn9v5gwdaskw951y568hvwg5n7vy-spidermonkey-128.5.0/lib/libmozjs-128.so
	 9# js::InternalCallOrConstruct(JSContext*, JS::CallArgs const&, js::MaybeConstruct, js::CallReason) in /nix/store/1r27gn9v5gwdaskw951y568hvwg5n7vy-spidermonkey-128.5.0/lib/libmozjs-128.so
	10# js::Call(JSContext*, JS::Handle<JS::Value>, JS::Handle<JS::Value>, js::AnyInvokeArgs const&, JS::MutableHandle<JS::Value>, js::CallReason) in /nix/store/1r27gn9v5gwdaskw951y568hvwg5n7vy-spidermonkey-128.5.0/lib/libmozjs-128.so
	11# JS::Call(JSContext*, JS::Handle<JS::Value>, JS::Handle<JS::Value>, JS::HandleValueArray const&, JS::MutableHandle<JS::Value>) in /nix/store/1r27gn9v5gwdaskw951y568hvwg5n7vy-spidermonkey-128.5.0/lib/libmozjs-128.so
	12# GjsContextPrivate::run_jobs_fallible() [clone .part.0] at ../gjs/context.cpp:1104
	13# GjsContextPrivate::runJobs(JSContext*) [clone .localalias] at ../gjs/context.cpp:1043
	14# js::RunJobs(JSContext*) in /nix/store/1r27gn9v5gwdaskw951y568hvwg5n7vy-spidermonkey-128.5.0/lib/libmozjs-128.so
	15# Gjs::PromiseJobDispatcher::Source::{lambda(_GSource*, int (*)(void*), void*)#1}::_FUN(_GSource*, int (*)(void*), void*) at ../gjs/promise.cpp:159
	16# g_main_context_dispatch_unlocked in /nix/store/50057srf0sz09f3klcras78867wk3sfz-glib-2.84.0/lib/libglib-2.0.so.0
	17# g_main_context_iterate_unlocked.isra.0 in /nix/store/50057srf0sz09f3klcras78867wk3sfz-glib-2.84.0/lib/libglib-2.0.so.0
	18# g_main_context_iteration in /nix/store/50057srf0sz09f3klcras78867wk3sfz-glib-2.84.0/lib/libglib-2.0.so.0
	19# Gjs::MainLoop::spin(GjsContextPrivate*) at ../gjs/mainloop.cpp:40
	20# GjsContextPrivate::eval_module(char const*, unsigned char*) at ../gjs/context.cpp:1625
	21# gjs_context_eval_module.localalias at ../gjs/context.cpp:1353
	22# define_argv_and_eval_script(_GjsContext*, int, char* const*, char const*, unsigned long, char const*) [clone .localalias] at ../gjs/console.cpp:206
	23# main at ../gjs/console.cpp:403
	24# __libc_start_call_main in /nix/store/6q2mknq81cyscjmkv72fpcsvan56qhmg-glibc-2.40-66/lib/libc.so.6
	25# __libc_start_main@GLIBC_2.2.5 in /nix/store/6q2mknq81cyscjmkv72fpcsvan56qhmg-glibc-2.40-66/lib/libc.so.6
	26# _start in /build/gjs/build/gjs-console
	```
	After adding it, to `buildInputs` the test was fixed.

	But another one broke in the presence of GTK 4: `gjs:dbus / Gtk4`:

	```
	Gtk-WARNING **: 01:40:27.885: Unable to acquire the address of the accessibility bus: GDBus.Error:org.a11y.Bus.Error: Failed to spawn child process “/run/current-system/sw/bin/dbus-daemon” (No such file or directory). If you are attempting to run GTK without a11y support, GTK_A11Y should be set to 'none'.
	```
	Thankfully, this one was well explained in the `testlog.txt`.
