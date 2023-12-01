From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Resizing Rio window crashes GNOME
Date: Fri, 01 Dec 2023 07:18:18 +0000
Message-ID: <271214.c1835598670@nixpkgs.nixlore.dev>
In-Reply-To: <271214@nixpkgs.nixlore.dev>
References: <271214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271214#issuecomment-1835598670
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bt output:
```
(gdb) bt
#0  0x00006d3f260a4d7c in __pthread_kill_implementation () from /nix/store/qn3ggz5sf3hkjs2c797xf7nan3amdxmp-glibc-2.38-27/lib/libc.so.6
#1  0x00006d3f260559c6 in raise () from /nix/store/qn3ggz5sf3hkjs2c797xf7nan3amdxmp-glibc-2.38-27/lib/libc.so.6
#2  0x00000000004040e2 in dump_gjs_stack_on_signal_handler ()
#3  <signal handler called>
#4  0x00006d3f260a4d7c in __pthread_kill_implementation () from /nix/store/qn3ggz5sf3hkjs2c797xf7nan3amdxmp-glibc-2.38-27/lib/libc.so.6
#5  0x00006d3f260559c6 in raise () from /nix/store/qn3ggz5sf3hkjs2c797xf7nan3amdxmp-glibc-2.38-27/lib/libc.so.6
#6  0x00006d3f2603e8fa in abort () from /nix/store/qn3ggz5sf3hkjs2c797xf7nan3amdxmp-glibc-2.38-27/lib/libc.so.6
#7  0x00006d3f2603e819 in __assert_fail_base.cold () from /nix/store/qn3ggz5sf3hkjs2c797xf7nan3amdxmp-glibc-2.38-27/lib/libc.so.6
#8  0x00006d3f2604e3c6 in __assert_fail () from /nix/store/qn3ggz5sf3hkjs2c797xf7nan3amdxmp-glibc-2.38-27/lib/libc.so.6
#9  0x00006d3f1c5628df in nouveau_pushbuf_data () from /nix/store/bvg3cgclpcz6qa8p4l3pj8paqwikiksq-libdrm-2.4.117/lib/libdrm_nouveau.so.2
#10 0x00006d3f1c562843 in nouveau_pushbuf_data () from /nix/store/bvg3cgclpcz6qa8p4l3pj8paqwikiksq-libdrm-2.4.117/lib/libdrm_nouveau.so.2
#11 0x00006d3f1c56295c in pushbuf_submit () from /nix/store/bvg3cgclpcz6qa8p4l3pj8paqwikiksq-libdrm-2.4.117/lib/libdrm_nouveau.so.2
#12 0x00006d3f1c562bd7 in pushbuf_flush.isra () from /nix/store/bvg3cgclpcz6qa8p4l3pj8paqwikiksq-libdrm-2.4.117/lib/libdrm_nouveau.so.2
#13 0x00006d3f1c563639 in pushbuf_refn () from /nix/store/bvg3cgclpcz6qa8p4l3pj8paqwikiksq-libdrm-2.4.117/lib/libdrm_nouveau.so.2
#14 0x00006d3f061a0e79 in nvc0_cb_bo_push () from /run/opengl-driver/lib/dri/nouveau_dri.so
#15 0x00006d3f06205233 in nvc0_constbufs_validate () from /run/opengl-driver/lib/dri/nouveau_dri.so
#16 0x00006d3f06209956 in nvc0_state_validate () from /run/opengl-driver/lib/dri/nouveau_dri.so
#17 0x00006d3f06209b27 in nvc0_state_validate_3d () from /run/opengl-driver/lib/dri/nouveau_dri.so
#18 0x00006d3f0620b789 in nvc0_draw_vbo () from /run/opengl-driver/lib/dri/nouveau_dri.so
#19 0x00006d3f05aed350 in _mesa_validated_drawrangeelements () from /run/opengl-driver/lib/dri/nouveau_dri.so
#20 0x00006d3f05aeec3c in _mesa_DrawElements () from /run/opengl-driver/lib/dri/nouveau_dri.so
#21 0x00006d3f25d19902 in cogl_gl_framebuffer_draw_indexed_attributes () from /nix/store/va5f217q38wl0ci23syf0jdc3cgfv970-mutter-45.1/lib/mutter-13/libmutter-cogl-13.so.0
#22 0x00006d3f25d4b867 in _cogl_journal_flush_modelview_and_entries () from /nix/store/va5f217q38wl0ci23syf0jdc3cgfv970-mutter-45.1/lib/mutter-13/libmutter-cogl-13.so.0
#23 0x00006d3f25d4c501 in _cogl_journal_flush_texcoord_vbo_offsets_and_entries ()
   from /nix/store/va5f217q38wl0ci23syf0jdc3cgfv970-mutter-45.1/lib/mutter-13/libmutter-cogl-13.so.0
#24 0x00006d3f25d4c73f in _cogl_journal_flush_vbo_offsets_and_entries () from /nix/store/va5f217q38wl0ci23syf0jdc3cgfv970-mutter-45.1/lib/mutter-13/libmutter-cogl-13.so.0
#25 0x00006d3f25d4cd83 in _cogl_journal_flush_viewport_and_entries () from /nix/store/va5f217q38wl0ci23syf0jdc3cgfv970-mutter-45.1/lib/mutter-13/libmutter-cogl-13.so.0
#26 0x00006d3f25d4d3b3 in _cogl_journal_flush.part.0 () from /nix/store/va5f217q38wl0ci23syf0jdc3cgfv970-mutter-45.1/lib/mutter-13/libmutter-cogl-13.so.0
#27 0x00006d3f25d51920 in cogl_onscreen_swap_buffers_with_damage () from /nix/store/va5f217q38wl0ci23syf0jdc3cgfv970-mutter-45.1/lib/mutter-13/libmutter-cogl-13.so.0
#28 0x00006d3f262bcf30 in swap_framebuffer () from /nix/store/va5f217q38wl0ci23syf0jdc3cgfv970-mutter-45.1/lib/libmutter-13.so.0
#29 0x00006d3f262bd803 in meta_stage_impl_redraw_view () from /nix/store/va5f217q38wl0ci23syf0jdc3cgfv970-mutter-45.1/lib/libmutter-13.so.0
#30 0x00006d3f263b3e0b in meta_stage_native_redraw_view () from /nix/store/va5f217q38wl0ci23syf0jdc3cgfv970-mutter-45.1/lib/libmutter-13.so.0
#31 0x00006d3f2665dba4 in handle_frame_clock_frame () from /nix/store/va5f217q38wl0ci23syf0jdc3cgfv970-mutter-45.1/lib/mutter-13/libmutter-clutter-13.so.0
#32 0x00006d3f2662ebfc in frame_clock_source_dispatch () from /nix/store/va5f217q38wl0ci23syf0jdc3cgfv970-mutter-45.1/lib/mutter-13/libmutter-clutter-13.so.0
#33 0x00006d3f268c10d7 in g_main_dispatch () from /nix/store/5qxy21wbd1n391y8wrf2djyjkiz1bs16-glib-2.78.1/lib/libglib-2.0.so.0
#34 0x00006d3f268c3ff7 in g_main_context_iterate_unlocked.constprop () from /nix/store/5qxy21wbd1n391y8wrf2djyjkiz1bs16-glib-2.78.1/lib/libglib-2.0.so.0
#35 0x00006d3f268c47ef in g_main_loop_run () from /nix/store/5qxy21wbd1n391y8wrf2djyjkiz1bs16-glib-2.78.1/lib/libglib-2.0.so.0
--Type <RET> for more, q to quit, c to continue without paging--
#36 0x00006d3f262ebe65 in meta_context_run_main_loop () from /nix/store/va5f217q38wl0ci23syf0jdc3cgfv970-mutter-45.1/lib/libmutter-13.so.0
#37 0x00006d3f2577e052 in ffi_call_unix64 () from /nix/store/9kd4bc8fpclpvf1vdwlbila71svyb6w1-libffi-3.4.4/lib/libffi.so.8
#38 0x00006d3f2577be95 in ffi_call_int () from /nix/store/9kd4bc8fpclpvf1vdwlbila71svyb6w1-libffi-3.4.4/lib/libffi.so.8
#39 0x00006d3f2577ca78 in ffi_call () from /nix/store/9kd4bc8fpclpvf1vdwlbila71svyb6w1-libffi-3.4.4/lib/libffi.so.8
#40 0x00006d3f2672094a in Gjs::Function::invoke(JSContext*, JS::CallArgs const&, JS::Handle<JSObject*>, _GIArgument*) [clone .localalias] ()
   from /nix/store/mf2ysx55psrgsi8bpxq3xj5zsn3z74cf-gjs-1.78.0/lib/libgjs.so.0
#41 0x00006d3f26721222 in Gjs::Function::call(JSContext*, unsigned int, JS::Value*) () from /nix/store/mf2ysx55psrgsi8bpxq3xj5zsn3z74cf-gjs-1.78.0/lib/libgjs.so.0
#42 0x00006d3f2474b9ee in js::InternalCallOrConstruct(JSContext*, JS::CallArgs const&, js::MaybeConstruct, js::CallReason) ()
   from /nix/store/hr9v1i3g9x6w8n9gcv67v96vs89kardz-spidermonkey-115.2.0/lib/libmozjs-115.so
#43 0x00006d3f2473d428 in js::Interpret(JSContext*, js::RunState&) () from /nix/store/hr9v1i3g9x6w8n9gcv67v96vs89kardz-spidermonkey-115.2.0/lib/libmozjs-115.so
#44 0x00006d3f2474b702 in js::RunScript(JSContext*, js::RunState&) () from /nix/store/hr9v1i3g9x6w8n9gcv67v96vs89kardz-spidermonkey-115.2.0/lib/libmozjs-115.so
#45 0x00006d3f2474bb1d in js::InternalCallOrConstruct(JSContext*, JS::CallArgs const&, js::MaybeConstruct, js::CallReason) ()
   from /nix/store/hr9v1i3g9x6w8n9gcv67v96vs89kardz-spidermonkey-115.2.0/lib/libmozjs-115.so
#46 0x00006d3f2474bf99 in js::Call(JSContext*, JS::Handle<JS::Value>, JS::Handle<JS::Value>, js::AnyInvokeArgs const&, JS::MutableHandle<JS::Value>, js::CallReason) ()
   from /nix/store/hr9v1i3g9x6w8n9gcv67v96vs89kardz-spidermonkey-115.2.0/lib/libmozjs-115.so
#47 0x00006d3f247d11eb in JS::Call(JSContext*, JS::Handle<JS::Value>, JS::Handle<JS::Value>, JS::HandleValueArray const&, JS::MutableHandle<JS::Value>) ()
   from /nix/store/hr9v1i3g9x6w8n9gcv67v96vs89kardz-spidermonkey-115.2.0/lib/libmozjs-115.so
#48 0x00006d3f267552b0 in GjsContextPrivate::run_main_loop_hook() [clone .localalias] () from /nix/store/mf2ysx55psrgsi8bpxq3xj5zsn3z74cf-gjs-1.78.0/lib/libgjs.so.0
#49 0x00006d3f267581af in GjsContextPrivate::eval_module(char const*, unsigned char*, _GError**) [clone .localalias] ()
   from /nix/store/mf2ysx55psrgsi8bpxq3xj5zsn3z74cf-gjs-1.78.0/lib/libgjs.so.0
#50 0x00006d3f267582ee in gjs_context_eval_module () from /nix/store/mf2ysx55psrgsi8bpxq3xj5zsn3z74cf-gjs-1.78.0/lib/libgjs.so.0
#51 0x00006d3f26758409 in gjs_context_eval_module_file () from /nix/store/mf2ysx55psrgsi8bpxq3xj5zsn3z74cf-gjs-1.78.0/lib/libgjs.so.0
#52 0x0000000000403a03 in main ()
```
