From: "stegrams" <stegrams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/installation-cd-graphical-gnome.nix: GNOME mousekeys crash Wayland on login.
Date: Wed, 05 Mar 2025 23:06:30 +0000
Message-ID: <387435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387435
X-GitHub-Login: stegrams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

I don't know if this is the right place, but I have to document it somewhere in public.

When I enable the mouse keys, even if they function as expected, when I log out or restart, I'm unable to log in to the Wayland session.


### Steps to reproduce

1. Enable the Settings -> Accessibility -> Pointing & Clicking -> Mouse Keys, or write in Home Manager's home.nix the line: dconf.settings."org/gnome/desktop/a11y/keyboard".mousekeys-enable = true; and execute home-manager switch.
2. Try to  log out and log in Gnome.

### Expected behaviour

Log in Wayland session.

### Screenshots

_No response_

### Relevant log output

```console
18:02:51 systemd: Failed to start Application launched by gnome-session-binary.
18:02:49 systemd-coredum: Process 1182 (.gnome-shell-wr) of user 1000 dumped core.

Module libdconfsettings.so without build-id.
Module libpciaccess.so.0 without build-id.
Module liblzma.so.5 without build-id.
Module libbrotlicommon.so.1 without build-id.
Module libxcb-dri2.so.0 without build-id.
Module libdrm_intel.so.1 without build-id.
Module libdrm_amdgpu.so.1 without build-id.
Module libdrm_radeon.so.1 without build-id.
Module libsensors.so.5 without build-id.
Module libxshmfence.so.1 without build-id.
Module libxcb-sync.so.1 without build-id.
Module libxcb-xfixes.so.0 without build-id.
Module libxcb-present.so.0 without build-id.
Module libxcb-dri3.so.0 without build-id.
Module libzstd.so.1 without build-id.
Module libogg.so.0 without build-id.
Module libvorbis.so.0 without build-id.
Module libdatrie.so.1 without build-id.
Module libxml2.so.2 without build-id.
Module libgmp.so.10 without build-id.
Module libhogweed.so.6 without build-id.
Module libnettle.so.8 without build-id.
Module libtasn1.so.6 without build-id.
Module libunistring.so.5 without build-id.
Module libidn2.so.0 without build-id.
Module libgpg-error.so.0 without build-id.
Module libbrotlidec.so.1 without build-id.
Module libbz2.so.1 without build-id.
Module libexpat.so.1 without build-id.
Module libmtdev.so.1 without build-id.
Module libxcb-xkb.so.1 without build-id.
Module libXdmcp.so.6 without build-id.
Module libevdev.so.2 without build-id.
Module libxcb-util.so.1 without build-id.
Module libltdl.so.7 without build-id.
Module libvorbisfile.so.3 without build-id.
Module libGLX.so.0 without build-id.
Module libGLdispatch.so.0 without build-id.
Module libpangoft2-1.0.so.0 without build-id.
Module libgraphite2.so.3 without build-id.
Module libthai.so.0 without build-id.
Module libncursesw.so.6 without build-id.
Module libgcc_s.so.1 without build-id.
Module libnspr4.so without build-id.
Module libplc4.so without build-id.
Module libplds4.so without build-id.
Module libicudata.so.74 without build-id.
Module libicuuc.so.74 without build-id.
Module libicui18n.so.74 without build-id.
Module libseccomp.so.2 without build-id.
Module libxkbregistry.so.0 without build-id.
Module libgnutls.so.30 without build-id.
Module libcap.so.2 without build-id.
Module libgcrypt.so.20 without build-id.
Module libp11-kit.so.0 without build-id.
Module libgck-2.so.2 without build-id.
Module libxcb-shm.so.0 without build-id.
Module libxcb-render.so.0 without build-id.
Module libXrender.so.1 without build-id.
Module libfreetype.so.6 without build-id.
Module libfontconfig.so.1 without build-id.
Module libjpeg.so.62 without build-id.
Module libpng16.so.16 without build-id.
Module libGLESv2.so.2 without build-id.
Module libdrm.so.2 without build-id.
Module libinput.so.10 without build-id.
Module libSM.so.6 without build-id.
Module libXtst.so.6 without build-id.
Module libxkbcommon-x11.so.0 without build-id.
Module libxkbfile.so.1 without build-id.
Module libxcb-randr.so.0 without build-id.
Module libICE.so.6 without build-id.
Module libXau.so.6 without build-id.
Module libxcb-res.so.0 without build-id.
Module libxcb.so.1 without build-id.
Module libX11-xcb.so.1 without build-id.
Module libXcursor.so.1 without build-id.
Module libXcomposite.so.1 without build-id.
Module libXinerama.so.1 without build-id.
Module libwacom.so.9 without build-id.
Module libstartup-notification-1.so.0 without build-id.
Module libgudev-1.0.so.0 without build-id.
Module libcanberra.so.0 without build-id.
Module libdisplay-info.so.2 without build-id.
Module libeis.so.1 without build-id.
Module libxkbcommon.so.0 without build-id.
Module liblcms2.so.2 without build-id.
Module libcolord.so.2 without build-id.
Module libXi.so.6 without build-id.
Module libXrandr.so.2 without build-id.
Module libXdamage.so.1 without build-id.
Module libXext.so.6 without build-id.
Module libGL.so.1 without build-id.
Module libEGL.so.1 without build-id.
Module libpangocairo-1.0.so.0 without build-id.
Module libfribidi.so.0 without build-id.
Module libharfbuzz.so.0 without build-id.
Module libpango-1.0.so.0 without build-id.
Module libstdc++.so.6 without build-id.
Module libreadline.so.8 without build-id.
Module libpcre2-8.so.0 without build-id.
Module libffi.so.8 without build-id.
Module libselinux.so.1 without build-id.
Module libz.so.1 without build-id.
Module libXfixes.so.3 without build-id.
Module libnm.so.0 without build-id.
Module libpipewire-0.3.so.0 without build-id.
Module libgcr-4.so.4 without build-id.
Module libpolkit-gobject-1.so.0 without build-id.
Module libpolkit-agent-1.so.0 without build-id.
Module libX11.so.6 without build-id.
Module libgraphene-1.0.so.0 without build-id.
Module libgirepository-1.0.so.1 without build-id.
Stack trace of thread 1234:
#0  0x00007f49959de935 meta_seat_impl_run_input_task (libmutter-15.so.0 + 0x1de935)
#1  0x00007f49959e8eb2 meta_virtual_input_device_native_constructed (libmutter-15.so.0 + 0x1e8eb2)
#2  0x00007f4996586fa6 g_object_new_internal.part.0 (libgobject-2.0.so.0 + 0x1dfa6)
#3  0x00007f4996589893 g_object_new_valist (libgobject-2.0.so.0 + 0x20893)
#4  0x00007f4996589be9 g_object_new (libgobject-2.0.so.0 + 0x20be9)
#5  0x00007f49959e376c meta_seat_native_create_virtual_device (libmutter-15.so.0 + 0x1e376c)
#6  0x00007f49959b7b12 meta_input_device_native_apply_kbd_a11y_settings_in_impl (libmutter-15.so.0 + 0x1b7b12)
#7  0x00007f49959dec11 meta_seat_impl_take_device (libmutter-15.so.0 + 0x1dec11)
#8  0x00007f49959e0f09 process_events (libmutter-15.so.0 + 0x1e0f09)
#9  0x00007f49959e2311 input_thread (libmutter-15.so.0 + 0x1e2311)
#10 0x00007f499613debe g_thread_proxy (libglib-2.0.so.0 + 0x92ebe)
#11 0x00007f4995698af3 start_thread (libc.so.6 + 0x90af3)
#12 0x00007f4995717f4c __clone3 (libc.so.6 + 0x10ff4c)

Stack trace of thread 1206:
#0  0x00007f499569513e __futex_abstimed_wait_common (libc.so.6 + 0x8d13e)
#1  0x00007f4995697c90 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8fc90)
#2  0x00007f499459dbf7 _ZN7mozilla6detail21ConditionVariableImpl4waitERNS0_9MutexImplE (libmozjs-128.so + 0xb9dbf7)
#3  0x00007f4993c47945 _ZN2js12HelperThread10threadLoopEPNS_18InternalThreadPoolE (libmozjs-128.so + 0x247945)
#4  0x00007f4993c479f1 _ZN2js12HelperThread10ThreadMainEPNS_18InternalThreadPoolEPS0_ (libmozjs-128.so + 0x2479f1)
#5  0x00007f4993c465d7 _ZN2js6detail16ThreadTrampolineIRFvPNS_18InternalThreadPoolEPNS_12HelperThreadEEJRS3_S5_EE5StartEPv (libmozjs-128.so + 0x2465d7)
#6  0x00007f4995698af3 start_thread (libc.so.6 + 0x90af3)
#7  0x00007f4995717f4c __clone3 (libc.so.6 + 0x10ff4c)

Stack trace of thread 1204:
#0  0x00007f499570a256 ppoll (libc.so.6 + 0x102256)
#1  0x00007f499610d763 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x62763)
#2  0x00007f499610de9c g_main_context_iteration (libglib-2.0.so.0 + 0x62e9c)
#3  0x00007f49825edd9d dconf_gdbus_worker_thread (libdconfsettings.so + 0xcd9d)
#4  0x00007f499613debe g_thread_proxy (libglib-2.0.so.0 + 0x92ebe)
#5  0x00007f4995698af3 start_thread (libc.so.6 + 0x90af3)
#6  0x00007f4995717f4c __clone3 (libc.so.6 + 0x10ff4c)

Stack trace of thread 1187:
#0  0x00007f4995715cdd syscall (libc.so.6 + 0x10dcdd)
#1  0x00007f499613d760 g_cond_wait (libglib-2.0.so.0 + 0x92760)
#2  0x00007f49960d470b g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2970b)
#3  0x00007f499613e1b2 g_thread_pool_spawn_thread (libglib-2.0.so.0 + 0x931b2)
#4  0x00007f499613debe g_thread_proxy (libglib-2.0.so.0 + 0x92ebe)
#5  0x00007f4995698af3 start_thread (libc.so.6 + 0x90af3)
#6  0x00007f4995717f4c __clone3 (libc.so.6 + 0x10ff4c)

Stack trace of thread 1188:
#0  0x00007f499570a256 ppoll (libc.so.6 + 0x102256)
#1  0x00007f499610d763 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x62763)
#2  0x00007f499610de9c g_main_context_iteration (libglib-2.0.so.0 + 0x62e9c)
#3  0x00007f499610def1 glib_worker_main (libglib-2.0.so.0 + 0x62ef1)
#4  0x00007f499613debe g_thread_proxy (libglib-2.0.so.0 + 0x92ebe)
#5  0x00007f4995698af3 start_thread (libc.so.6 + 0x90af3)
#6  0x00007f4995717f4c __clone3 (libc.so.6 + 0x10ff4c)

Stack trace of thread 1182:
#0  0x00007f4995715cdd syscall (libc.so.6 + 0x10dcdd)
#1  0x00007f499613d760 g_cond_wait (libglib-2.0.so.0 + 0x92760)
#2  0x00007f49959dd42b meta_seat_impl_initable_init (libmutter-15.so.0 + 0x1dd42b)
#3  0x00007f4995e891ff g_initable_new_valist (libgio-2.0.so.0 + 0x891ff)
#4  0x00007f4995e892e9 g_initable_new (libgio-2.0.so.0 + 0x892e9)
#5  0x00007f49959e302e meta_seat_impl_new (libmutter-15.so.0 + 0x1e302e)
#6  0x00007f49959e3e50 meta_seat_native_constructed (libmutter-15.so.0 + 0x1e3e50)
#7  0x00007f4996586fa6 g_object_new_internal.part.0 (libgobject-2.0.so.0 + 0x1dfa6)
#8  0x00007f4996589893 g_object_new_valist (libgobject-2.0.so.0 + 0x20893)
#9  0x00007f4996589be9 g_object_new (libgobject-2.0.so.0 + 0x20be9)
#10 0x00007f49959acfe9 meta_backend_native_create_default_seat (libmutter-15.so.0 + 0x1acfe9)
#11 0x00007f499589f1d4 meta_backend_initable_init (libmutter-15.so.0 + 0x9f1d4)
#12 0x00007f4995e891ff g_initable_new_valist (libgio-2.0.so.0 + 0x891ff)
#13 0x00007f4995e892e9 g_initable_new (libgio-2.0.so.0 + 0x892e9)
#14 0x00007f49958f8b75 meta_context_real_setup (libmutter-15.so.0 + 0xf8b75)
#15 0x00007f49958f7d4d meta_context_main_setup (libmutter-15.so.0 + 0xf7d4d)
#16 0x00007f49958f9ff2 meta_context_setup (libmutter-15.so.0 + 0xf9ff2)
#17 0x0000000000403727 main (.gnome-shell-wrapped + 0x3727)
#18 0x00007f499563227e __libc_start_call_main (libc.so.6 + 0x2a27e)
#19 0x00007f4995632339 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2a339)
#20 0x0000000000403ce5 _start (.gnome-shell-wrapped + 0x3ce5)

Stack trace of thread 1190:
#0  0x00007f499570a256 ppoll (libc.so.6 + 0x102256)
#1  0x00007f499610d763 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x62763)
#2  0x00007f499610e0df g_main_loop_run (libglib-2.0.so.0 + 0x630df)
#3  0x00007f4995f331a6 gdbus_shared_thread_func (libgio-2.0.so.0 + 0x1331a6)
#4  0x00007f499613debe g_thread_proxy (libglib-2.0.so.0 + 0x92ebe)
#5  0x00007f4995698af3 start_thread (libc.so.6 + 0x90af3)
#6  0x00007f4995717f4c __clone3 (libc.so.6 + 0x10ff4c)

Stack trace of thread 1189:
#0  0x00007f4995715cdd syscall (libc.so.6 + 0x10dcdd)
#1  0x00007f499613dc00 g_cond_wait_until (libglib-2.0.so.0 + 0x92c00)
#2  0x00007f49960d46db g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x296db)
#3  0x00007f499613e532 g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x93532)
#4  0x00007f499613debe g_thread_proxy (libglib-2.0.so.0 + 0x92ebe)
#5  0x00007f4995698af3 start_thread (libc.so.6 + 0x90af3)
#6  0x00007f4995717f4c __clone3 (libc.so.6 + 0x10ff4c)

Stack trace of thread 1207:
#0  0x00007f499569513e __futex_abstimed_wait_common (libc.so.6 + 0x8d13e)
#1  0x00007f4995697c90 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8fc90)
#2  0x00007f499459dbf7 _ZN7mozilla6detail21ConditionVariableImpl4waitERNS0_9MutexImplE (libmozjs-128.so + 0xb9dbf7)
#3  0x00007f4993c47945 _ZN2js12HelperThread10threadLoopEPNS_18InternalThreadPoolE (libmozjs-128.so + 0x247945)
#4  0x00007f4993c479f1 _ZN2js12HelperThread10ThreadMainEPNS_18InternalThreadPoolEPS0_ (libmozjs-128.so + 0x2479f1)
#5  0x00007f4993c465d7 _ZN2js6detail16ThreadTrampolineIRFvPNS_18InternalThreadPoolEPNS_12HelperThreadEEJRS3_S5_EE5StartEPv (libmozjs-128.so + 0x2465d7)
#6  0x00007f4995698af3 start_thread (libc.so.6 + 0x90af3)
#7  0x00007f4995717f4c __clone3 (libc.so.6 + 0x10ff4c)

Stack trace of thread 1229:
#0  0x00007f499569513e __futex_abstimed_wait_common (libc.so.6 + 0x8d13e)
#1  0x00007f4995697c90 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8fc90)
#2  0x00007f498d9546a9 cnd_wait (libgallium-24.2.8.so + 0x1546a9)
#3  0x00007f498d93218b util_queue_thread_func (libgallium-24.2.8.so + 0x13218b)
#4  0x00007f498d9545d7 impl_thrd_routine (libgallium-24.2.8.so + 0x1545d7)
#5  0x00007f4995698af3 start_thread (libc.so.6 + 0x90af3)
#6  0x00007f4995717f4c __clone3 (libc.so.6 + 0x10ff4c)

Stack trace of thread 1209:
#0  0x00007f499569513e __futex_abstimed_wait_common (libc.so.6 + 0x8d13e)
#1  0x00007f4995697c90 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8fc90)
#2  0x00007f499459dbf7 _ZN7mozilla6detail21ConditionVariableImpl4waitERNS0_9MutexImplE (libmozjs-128.so + 0xb9dbf7)
#3  0x00007f4993c47945 _ZN2js12HelperThread10threadLoopEPNS_18InternalThreadPoolE (libmozjs-128.so + 0x247945)
#4  0x00007f4993c479f1 _ZN2js12HelperThread10ThreadMainEPNS_18InternalThreadPoolEPS0_ (libmozjs-128.so + 0x2479f1)
#5  0x00007f4993c465d7 _ZN2js6detail16ThreadTrampolineIRFvPNS_18InternalThreadPoolEPNS_12HelperThreadEEJRS3_S5_EE5StartEPv (libmozjs-128.so + 0x2465d7)
#6  0x00007f4995698af3 start_thread (libc.so.6 + 0x90af3)
#7  0x00007f4995717f4c __clone3 (libc.so.6 + 0x10ff4c)

Stack trace of thread 1233:
#0  0x00007f499569513e __futex_abstimed_wait_common (libc.so.6 + 0x8d13e)
#1  0x00007f4995697c90 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8fc90)
#2  0x00007f498d9546a9 cnd_wait (libgallium-24.2.8.so + 0x1546a9)
#3  0x00007f498d93218b util_queue_thread_func (libgallium-24.2.8.so + 0x13218b)
#4  0x00007f498d9545d7 impl_thrd_routine (libgallium-24.2.8.so + 0x1545d7)
#5  0x00007f4995698af3 start_thread (libc.so.6 + 0x90af3)
#6  0x00007f4995717f4c __clone3 (libc.so.6 + 0x10ff4c)

Stack trace of thread 1220:
#0  0x00007f499569513e __futex_abstimed_wait_common (libc.so.6 + 0x8d13e)
#1  0x00007f4995697c90 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8fc90)
#2  0x00007f498d9546a9 cnd_wait (libgallium-24.2.8.so + 0x1546a9)
#3  0x00007f498d93218b util_queue_thread_func (libgallium-24.2.8.so + 0x13218b)
#4  0x00007f498d9545d7 impl_thrd_routine (libgallium-24.2.8.so + 0x1545d7)
#5  0x00007f4995698af3 start_thread (libc.so.6 + 0x90af3)
#6  0x00007f4995717f4c __clone3 (libc.so.6 + 0x10ff4c)

Stack trace of thread 1212:
#0  0x00007f499569513e __futex_abstimed_wait_common (libc.so.6 + 0x8d13e)
#1  0x00007f4995697c90 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8fc90)
#2  0x00007f499459dbf7 _ZN7mozilla6detail21ConditionVariableImpl4waitERNS0_9MutexImplE (libmozjs-128.so + 0xb9dbf7)
#3  0x00007f4993c47945 _ZN2js12HelperThread10threadLoopEPNS_18InternalThreadPoolE (libmozjs-128.so + 0x247945)
#4  0x00007f4993c479f1 _ZN2js12HelperThread10ThreadMainEPNS_18InternalThreadPoolEPS0_ (libmozjs-128.so + 0x2479f1)
#5  0x00007f4993c465d7 _ZN2js6detail16ThreadTrampolineIRFvPNS_18InternalThreadPoolEPNS_12HelperThreadEEJRS3_S5_EE5StartEPv (libmozjs-128.so + 0x2465d7)
#6  0x00007f4995698af3 start_thread (libc.so.6 + 0x90af3)
#7  0x00007f4995717f4c __clone3 (libc.so.6 + 0x10ff4c)

Stack trace of thread 1216:
#0  0x00007f499569513e __futex_abstimed_wait_common (libc.so.6 + 0x8d13e)
#1  0x00007f4995697c90 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8fc90)
#2  0x00007f498d9546a9 cnd_wait (libgallium-24.2.8.so + 0x1546a9)
#3  0x00007f498d93218b util_queue_thread_func (libgallium-24.2.8.so + 0x13218b)
#4  0x00007f498d9545d7 impl_thrd_routine (libgallium-24.2.8.so + 0x1545d7)
#5  0x00007f4995698af3 start_thread (libc.so.6 + 0x90af3)
#6  0x00007f4995717f4c __clone3 (libc.so.6 + 0x10ff4c)

Stack trace of thread 1214:
#0  0x00007f499570a256 ppoll (libc.so.6 + 0x102256)
#1  0x00007f499610d763 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x62763)
#2  0x00007f499610e0df g_main_loop_run (libglib-2.0.so.0 + 0x630df)
#3  0x00007f49959e66e2 thread_impl_func (libmutter-15.so.0 + 0x1e66e2)
#4  0x00007f499613debe g_thread_proxy (libglib-2.0.so.0 + 0x92ebe)
#5  0x00007f4995698af3 start_thread (libc.so.6 + 0x90af3)
#6  0x00007f4995717f4c __clone3 (libc.so.6 + 0x10ff4c)

Stack trace of thread 1232:
#0  0x00007f499569513e __futex_abstimed_wait_common (libc.so.6 + 0x8d13e)
#1  0x00007f4995697c90 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8fc90)
#2  0x00007f498d9546a9 cnd_wait (libgallium-24.2.8.so + 0x1546a9)
#3  0x00007f498d93218b util_queue_thread_func (libgallium-24.2.8.so + 0x13218b)
#4  0x00007f498d9545d7 impl_thrd_routine (libgallium-24.2.8.so + 0x1545d7)
#5  0x00007f4995698af3 start_thread (libc.so.6 + 0x90af3)
#6  0x00007f4995717f4c __clone3 (libc.so.6 + 0x10ff4c)

Stack trace of thread 1211:
#0  0x00007f499569513e __futex_abstimed_wait_common (libc.so.6 + 0x8d13e)
#1  0x00007f4995697c90 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8fc90)
#2  0x00007f499459dbf7 _ZN7mozilla6detail21ConditionVariableImpl4waitERNS0_9MutexImplE (libmozjs-128.so + 0xb9dbf7)
#3  0x00007f4993c47945 _ZN2js12HelperThread10threadLoopEPNS_18InternalThreadPoolE (libmozjs-128.so + 0x247945)
#4  0x00007f4993c479f1 _ZN2js12HelperThread10ThreadMainEPNS_18InternalThreadPoolEPS0_ (libmozjs-128.so + 0x2479f1)
#5  0x00007f4993c465d7 _ZN2js6detail16ThreadTrampolineIRFvPNS_18InternalThreadPoolEPNS_12HelperThreadEEJRS3_S5_EE5StartEPv (libmozjs-128.so + 0x2465d7)
#6  0x00007f4995698af3 start_thread (libc.so.6 + 0x90af3)
#7  0x00007f4995717f4c __clone3 (libc.so.6 + 0x10ff4c)

Stack trace of thread 1223:
#0  0x00007f499569513e __futex_abstimed_wait_common (libc.so.6 + 0x8d13e)
#1  0x00007f4995697c90 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8fc90)
#2  0x00007f498d9546a9 cnd_wait (libgallium-24.2.8.so + 0x1546a9)
#3  0x00007f498d93218b util_queue_thread_func (libgallium-24.2.8.so + 0x13218b)
#4  0x00007f498d9545d7 impl_thrd_routine (libgallium-24.2.8.so + 0x1545d7)
#5  0x00007f4995698af3 start_thread (libc.so.6 + 0x90af3)
#6  0x00007f4995717f4c __clone3 (libc.so.6 + 0x10ff4c)

Stack trace of thread 1208:
#0  0x00007f499569513e __futex_abstimed_wait_common (libc.so.6 + 0x8d13e)
#1  0x00007f4995697c90 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8fc90)
#2  0x00007f499459dbf7 _ZN7mozilla6detail21ConditionVariableImpl4waitERNS0_9MutexImplE (libmozjs-128.so + 0xb9dbf7)
#3  0x00007f4993c47945 _ZN2js12HelperThread10threadLoopEPNS_18InternalThreadPoolE (libmozjs-128.so + 0x247945)
#4  0x00007f4993c479f1 _ZN2js12HelperThread10ThreadMainEPNS_18InternalThreadPoolEPS0_ (libmozjs-128.so + 0x2479f1)
#5  0x00007f4993c465d7 _ZN2js6detail16ThreadTrampolineIRFvPNS_18InternalThreadPoolEPNS_12HelperThreadEEJRS3_S5_EE5StartEPv (libmozjs-128.so + 0x2465d7)
#6  0x00007f4995698af3 start_thread (libc.so.6 + 0x90af3)
#7  0x00007f4995717f4c __clone3 (libc.so.6 + 0x10ff4c)

Stack trace of thread 1228:
#0  0x00007f499569513e __futex_abstimed_wait_common (libc.so.6 + 0x8d13e)
#1  0x00007f4995697c90 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8fc90)
#2  0x00007f498d9546a9 cnd_wait (libgallium-24.2.8.so + 0x1546a9)
#3  0x00007f498d93218b util_queue_thread_func (libgallium-24.2.8.so + 0x13218b)
#4  0x00007f498d9545d7 impl_thrd_routine (libgallium-24.2.8.so + 0x1545d7)
#5  0x00007f4995698af3 start_thread (libc.so.6 + 0x90af3)
#6  0x00007f4995717f4c __clone3 (libc.so.6 + 0x10ff4c)

Stack trace of thread 1213:
#0  0x00007f499569513e __futex_abstimed_wait_common (libc.so.6 + 0x8d13e)
#1  0x00007f4995697c90 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8fc90)
#2  0x00007f499459dbf7 _ZN7mozilla6detail21ConditionVariableImpl4waitERNS0_9MutexImplE (libmozjs-128.so + 0xb9dbf7)
#3  0x00007f4993c47945 _ZN2js12HelperThread10threadLoopEPNS_18InternalThreadPoolE (libmozjs-128.so + 0x247945)
#4  0x00007f4993c479f1 _ZN2js12HelperThread10ThreadMainEPNS_18InternalThreadPoolEPS0_ (libmozjs-128.so + 0x2479f1)
#5  0x00007f4993c465d7 _ZN2js6detail16ThreadTrampolineIRFvPNS_18InternalThreadPoolEPNS_12HelperThreadEEJRS3_S5_EE5StartEPv (libmozjs-128.so + 0x2465d7)
#6  0x00007f4995698af3 start_thread (libc.so.6 + 0x90af3)
#7  0x00007f4995717f4c __clone3 (libc.so.6 + 0x10ff4c)

Stack trace of thread 1221:
#0  0x00007f499569513e __futex_abstimed_wait_common (libc.so.6 + 0x8d13e)
#1  0x00007f4995697c90 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8fc90)
#2  0x00007f498d9546a9 cnd_wait (libgallium-24.2.8.so + 0x1546a9)
#3  0x00007f498d93218b util_queue_thread_func (libgallium-24.2.8.so + 0x13218b)
#4  0x00007f498d9545d7 impl_thrd_routine (libgallium-24.2.8.so + 0x1545d7)
#5  0x00007f4995698af3 start_thread (libc.so.6 + 0x90af3)
#6  0x00007f4995717f4c __clone3 (libc.so.6 + 0x10ff4c)

Stack trace of thread 1230:
#0  0x00007f499569513e __futex_abstimed_wait_common (libc.so.6 + 0x8d13e)
#1  0x00007f4995697c90 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8fc90)
#2  0x00007f498d9546a9 cnd_wait (libgallium-24.2.8.so + 0x1546a9)
#3  0x00007f498d93218b util_queue_thread_func (libgallium-24.2.8.so + 0x13218b)
#4  0x00007f498d9545d7 impl_thrd_routine (libgallium-24.2.8.so + 0x1545d7)
#5  0x00007f4995698af3 start_thread (libc.so.6 + 0x90af3)
#6  0x00007f4995717f4c __clone3 (libc.so.6 + 0x10ff4c)

Stack trace of thread 1224:
#0  0x00007f499569513e __futex_abstimed_wait_common (libc.so.6 + 0x8d13e)
#1  0x00007f4995697c90 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8fc90)
#2  0x00007f498d9546a9 cnd_wait (libgallium-24.2.8.so + 0x1546a9)
#3  0x00007f498d93218b util_queue_thread_func (libgallium-24.2.8.so + 0x13218b)
#4  0x00007f498d9545d7 impl_thrd_routine (libgallium-24.2.8.so + 0x1545d7)
#5  0x00007f4995698af3 start_thread (libc.so.6 + 0x90af3)
#6  0x00007f4995717f4c __clone3 (libc.so.6 + 0x10ff4c)

Stack trace of thread 1210:
#0  0x00007f499569513e __futex_abstimed_wait_common (libc.so.6 + 0x8d13e)
#1  0x00007f4995697c90 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8fc90)
#2  0x00007f499459dbf7 _ZN7mozilla6detail21ConditionVariableImpl4waitERNS0_9MutexImplE (libmozjs-128.so + 0xb9dbf7)
#3  0x00007f4993c47945 _ZN2js12HelperThread10threadLoopEPNS_18InternalThreadPoolE (libmozjs-128.so + 0x247945)
#4  0x00007f4993c479f1 _ZN2js12HelperThread10ThreadMainEPNS_18InternalThreadPoolEPS0_ (libmozjs-128.so + 0x2479f1)
#5  0x00007f4993c465d7 _ZN2js6detail16ThreadTrampolineIRFvPNS_18InternalThreadPoolEPNS_12HelperThreadEEJRS3_S5_EE5StartEPv (libmozjs-128.so + 0x2465d7)
#6  0x00007f4995698af3 start_thread (libc.so.6 + 0x90af3)
#7  0x00007f4995717f4c __clone3 (libc.so.6 + 0x10ff4c)

Stack trace of thread 1219:
#0  0x00007f499569513e __futex_abstimed_wait_common (libc.so.6 + 0x8d13e)
#1  0x00007f4995697c90 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8fc90)
#2  0x00007f498d9546a9 cnd_wait (libgallium-24.2.8.so + 0x1546a9)
#3  0x00007f498d93218b util_queue_thread_func (libgallium-24.2.8.so + 0x13218b)
#4  0x00007f498d9545d7 impl_thrd_routine (libgallium-24.2.8.so + 0x1545d7)
#5  0x00007f4995698af3 start_thread (libc.so.6 + 0x90af3)
#6  0x00007f4995717f4c __clone3 (libc.so.6 + 0x10ff4c)

Stack trace of thread 1231:
#0  0x00007f499569513e __futex_abstimed_wait_common (libc.so.6 + 0x8d13e)
#1  0x00007f4995697c90 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8fc90)
#2  0x00007f498d9546a9 cnd_wait (libgallium-24.2.8.so + 0x1546a9)
#3  0x00007f498d93218b util_queue_thread_func (libgallium-24.2.8.so + 0x13218b)
#4  0x00007f498d9545d7 impl_thrd_routine (libgallium-24.2.8.so + 0x1545d7)
#5  0x00007f4995698af3 start_thread (libc.so.6 + 0x90af3)
#6  0x00007f4995717f4c __clone3 (libc.so.6 + 0x10ff4c)
ELF object binary architecture: AMD x86-64

18:02:48 systemd: Failed to start Application launched by gnome-session-binary.
18:02:43 kernel: mt7921e 0000:02:00.0: sar cnt = 0
18:02:42 kernel: hub 6-0:1.0: config failed, hub doesn't have any ports! (err -19)
18:02:42 kernel: ACPI Error: AE_ALREADY_EXISTS, During name lookup/catalog (20240827/psobject-220)
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.5, NixOS, 24.11 (Vicuna), 24.11.20250302.1546c45`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/store/070ny7v4l1lbwx44ac3bsagzwx9mjdcy-source`

### Notify maintainers

@bobby285271 @hedning @jtojnar @dasj19 
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/387435
