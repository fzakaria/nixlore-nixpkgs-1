From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nwjs 0.85: process_memory_range.cc(75) read out of range
Date: Fri, 03 May 2024 11:22:52 +0000
Message-ID: <308565.c2092809430@nixpkgs.nixlore.dev>
In-Reply-To: <308565@nixpkgs.nixlore.dev>
References: <308565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308565#issuecomment-2092809430
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I should have said that it coredumps, not segfaults.

Here's the standard out and standard error output I see on Xorg with the bspwm window manager:

```
[7340:7340:0503/071847.675110:ERROR:policy_logger.cc(157)] :components/enterprise/browser/controller/chrome_browser_cloud_management_controller.cc(161) Cloud management controller initialization aborted as CBCM is not enabled. Please use the `--enable-chrome-browser-cloud-management` command line flag to enable it if you are not using the official Google Chrome build.
[0503/071847.702252:ERROR:process_memory_range.cc(75)] read out of range
[7368:7368:0503/071847.705461:ERROR:angle_platform_impl.cc(44)] Display.cpp:1052 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
ERR: Display.cpp:1052 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[7368:7368:0503/071847.705523:ERROR:gl_display.cc(515)] EGL Driver message (Critical) eglInitialize: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[7368:7368:0503/071847.705531:ERROR:gl_display.cc(786)] eglInitialize OpenGL failed with error EGL_NOT_INITIALIZED, trying next display type
[7368:7368:0503/071847.705586:ERROR:angle_platform_impl.cc(44)] Display.cpp:1052 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
ERR: Display.cpp:1052 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[7368:7368:0503/071847.705598:ERROR:gl_display.cc(515)] EGL Driver message (Critical) eglInitialize: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[7368:7368:0503/071847.705605:ERROR:gl_display.cc(786)] eglInitialize OpenGLES failed with error EGL_NOT_INITIALIZED
[7368:7368:0503/071847.705612:ERROR:gl_display.cc(820)] Initialization of all EGL display types failed.
[7368:7368:0503/071847.705622:ERROR:gl_ozone_egl.cc(26)] GLDisplayEGL::Initialize failed.
[7368:7368:0503/071847.707370:ERROR:angle_platform_impl.cc(44)] Display.cpp:1052 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
ERR: Display.cpp:1052 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[7368:7368:0503/071847.707399:ERROR:gl_display.cc(515)] EGL Driver message (Critical) eglInitialize: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[7368:7368:0503/071847.707405:ERROR:gl_display.cc(786)] eglInitialize OpenGL failed with error EGL_NOT_INITIALIZED, trying next display type
[7368:7368:0503/071847.707446:ERROR:angle_platform_impl.cc(44)] Display.cpp:1052 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
ERR: Display.cpp:1052 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[7368:7368:0503/071847.707459:ERROR:gl_display.cc(515)] EGL Driver message (Critical) eglInitialize: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[7368:7368:0503/071847.707465:ERROR:gl_display.cc(786)] eglInitialize OpenGLES failed with error EGL_NOT_INITIALIZED
[7368:7368:0503/071847.707473:ERROR:gl_display.cc(820)] Initialization of all EGL display types failed.
[7368:7368:0503/071847.707480:ERROR:gl_ozone_egl.cc(26)] GLDisplayEGL::Initialize failed.
[7368:7368:0503/071847.709030:ERROR:viz_main_impl.cc(196)] Exiting GPU process due to errors during initialization
[7340:7398:0503/071847.718101:ERROR:object_proxy.cc(576)] Failed to call method: org.freedesktop.DBus.Properties.Get: object_path= /org/freedesktop/UPower: org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.UPower was not provided by any .service files
[7340:7398:0503/071847.718610:ERROR:object_proxy.cc(576)] Failed to call method: org.freedesktop.UPower.GetDisplayDevice: object_path= /org/freedesktop/UPower: org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.UPower was not provided by any .service files
[7340:7398:0503/071847.719087:ERROR:object_proxy.cc(576)] Failed to call method: org.freedesktop.UPower.EnumerateDevices: object_path= /org/freedesktop/UPower: org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.UPower was not provided by any .service files
[7399:7399:0503/071847.754808:ERROR:angle_platform_impl.cc(44)] Display.cpp:1052 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
ERR: Display.cpp:1052 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[7399:7399:0503/071847.754862:ERROR:gl_display.cc(515)] EGL Driver message (Critical) eglInitialize: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[7399:7399:0503/071847.754868:ERROR:gl_display.cc(786)] eglInitialize OpenGL failed with error EGL_NOT_INITIALIZED, trying next display type
[7399:7399:0503/071847.754907:ERROR:angle_platform_impl.cc(44)] Display.cpp:1052 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
ERR: Display.cpp:1052 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[7399:7399:0503/071847.754917:ERROR:gl_display.cc(515)] EGL Driver message (Critical) eglInitialize: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[7399:7399:0503/071847.754923:ERROR:gl_display.cc(786)] eglInitialize OpenGLES failed with error EGL_NOT_INITIALIZED
[7399:7399:0503/071847.754928:ERROR:gl_display.cc(820)] Initialization of all EGL display types failed.
[7399:7399:0503/071847.754936:ERROR:gl_ozone_egl.cc(26)] GLDisplayEGL::Initialize failed.
[7399:7399:0503/071847.756252:ERROR:angle_platform_impl.cc(44)] Display.cpp:1052 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
ERR: Display.cpp:1052 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[7399:7399:0503/071847.756276:ERROR:gl_display.cc(515)] EGL Driver message (Critical) eglInitialize: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[7399:7399:0503/071847.756282:ERROR:gl_display.cc(786)] eglInitialize OpenGL failed with error EGL_NOT_INITIALIZED, trying next display type
[7399:7399:0503/071847.756311:ERROR:angle_platform_impl.cc(44)] Display.cpp:1052 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
ERR: Display.cpp:1052 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[7399:7399:0503/071847.756320:ERROR:gl_display.cc(515)] EGL Driver message (Critical) eglInitialize: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[7399:7399:0503/071847.756325:ERROR:gl_display.cc(786)] eglInitialize OpenGLES failed with error EGL_NOT_INITIALIZED
[7399:7399:0503/071847.756330:ERROR:gl_display.cc(820)] Initialization of all EGL display types failed.
[7399:7399:0503/071847.756336:ERROR:gl_ozone_egl.cc(26)] GLDisplayEGL::Initialize failed.
[7399:7399:0503/071847.757653:ERROR:viz_main_impl.cc(196)] Exiting GPU process due to errors during initialization
[7414:7458:0503/071847.901919:FATAL:resource_bundle.cc(362)] Check failed: g_shared_instance_ != nullptr. 
#0 0x7f1b0e44f073 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c4f072)
#1 0x7f1b0e3ae824 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6bae823)
#2 0x7f1b0e3ae6fd (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6bae6fc)
#3 0x7f1b0e398bbe (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6b98bbd)
#4 0x7f1b0e398c5e (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6b98c5d)
#5 0x7f1b0e3988e7 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6b988e6)
#6 0x7f1b0fa2200a (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x8222009)
#7 0x7f1b0fa11086 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x8211085)
#8 0x7f1b0fad7750 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x82d774f)
#9 0x7f1b0fad90f5 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x82d90f4)
#10 0x7f1b0fae2b05 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x82e2b04)
#11 0x7f1b0fae29ec (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x82e29eb)
#12 0x7f1b140ac6bd (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0xc8ac6bc)
#13 0x7f1b140749dc (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0xc8749db)
#14 0x7f1b14048868 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0xc848867)
#15 0x7f1b14057cca (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0xc857cc9)
#16 0x7f1b14056f36 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0xc856f35)
#17 0x7f1b14057fa4 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0xc857fa3)
#18 0x7f1b140597a0 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0xc85979f)
#19 0x7f1b0fc61be3 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x8461be2)
#20 0x7f1b0fc62f51 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x8462f50)
#21 0x7f1b0fc631df (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x84631de)
#22 0x7f1b0e436529 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c36528)
#23 0x7f1b0e3fa80f (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6bfa80e)
#24 0x7f1b0e411a35 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c11a34)
#25 0x7f1b0e4114b2 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c114b1)
#26 0x7f1b0e411e85 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c11e84)
#27 0x7f1b0e470fbc (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c70fbb)
#28 0x7f1b0e412217 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c12216)
#29 0x7f1b0e3dcbdf (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6bdcbde)
#30 0x7f1b0e431748 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c31747)
#31 0x7f1b0e43188f (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c3188e)
#32 0x7f1b0e44418f (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c4418e)
#33 0x7f1b076a1272 start_thread
Task trace:
#0 0x7f1b0fc66492 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x8466491)
#1 0x7f1b0eb34e4c (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x7334e4b)
#2 0x7f1b0eb51c48 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x7351c47)
Crash keys:
  "gpu-gl-context-is-virtual" = "0"
  "gpu-url-chunk-chrome" = "chrome://gpu/RenderThreadImpl::CreateOffscreenContext/RenderWorker"
  "gr-context-type" = "0"
  "variations" = "f38ef081-ca7d8d80,d69d967d-3695c92e,"
  "num-experiments" = "2"
  "egl-display-type" = "angle:SwANGLE"
  "gpu-gl-renderer" = "ANGLE (Google, Vulkan 1.3.0 (SwiftShader Device (Subzero) (0x0000C0DE)), SwiftShader driver-5.0.0)"
  "gpu-gl-vendor" = "Google Inc. (Google)"
  "gpu-generation-intel" = "0"
  "gpu-vsver" = "1.00"
  "gpu-psver" = "1.00"
  "gpu-driver" = "5.0.0"
  "gpu_count" = "0"
  "gpu-devid" = "0xffff"
  "gpu-venid" = "0xffff"
  "reentry_guard_tls_slot" = "unused"
  "switch-12" = "--user-data-dir=/home/emmanuel/.config/nwjs-hello"
  "switch-11" = "--variations-seed-version"
  "switch-10" = "--field-trial-handle=0,i,3959839324539446032,1056671050688396370"
  "switch-9" = "--shared-files"
  "switch-8" = "--use-angle=swiftshader-webgl"
  "switch-7" = "--use-gl=angle"
  "switch-6" = "--change-stack-guard-on-fork=enable"
  "switch-5" = "--nwapp-path=/nix/store/spvydz9fhpfyhk26rkhcjba4f3yaqpjh-hello-n"
  "switch-4" = "--user-data-dir=/home/emmanuel/.config/nwjs-hello"
  "switch-3" = "--enable-crash-reporter=,"
  "switch-2" = "--crashpad-handler-pid=7342"
  "switch-1" = "--no-sandbox"
  "num-switches" = "14"
  "osarch" = "x86_64"
  "pid" = "7414"
  "ptype" = "gpu-process"

[0503/071847.919968:ERROR:process_memory_range.cc(75)] read out of range
[7340:7340:0503/071848.588247:ERROR:gpu_process_host.cc(993)] GPU process exited unexpectedly: exit_code=133
[7469:7502:0503/071848.690428:FATAL:resource_bundle.cc(362)] Check failed: g_shared_instance_ != nullptr. 
#0 0x7f591f24f073 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c4f072)
#1 0x7f591f1ae824 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6bae823)
#2 0x7f591f1ae6fd (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6bae6fc)
#3 0x7f591f198bbe (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6b98bbd)
#4 0x7f591f198c5e (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6b98c5d)
#5 0x7f591f1988e7 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6b988e6)
#6 0x7f592082200a (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x8222009)
#7 0x7f5920811086 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x8211085)
#8 0x7f59208d7750 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x82d774f)
#9 0x7f59208d90f5 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x82d90f4)
#10 0x7f59208e2b05 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x82e2b04)
#11 0x7f59208e29ec (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x82e29eb)
#12 0x7f5924eac6bd (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0xc8ac6bc)
#13 0x7f5924e749dc (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0xc8749db)
#14 0x7f5924e48868 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0xc848867)
#15 0x7f5924e57cca (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0xc857cc9)
#16 0x7f5924e56f36 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0xc856f35)
#17 0x7f591aa513ab (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x24513aa)
#18 0x7f591f236529 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c36528)
#19 0x7f591f1fa80f (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6bfa80e)
#20 0x7f591f211a35 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c11a34)
#21 0x7f591f2114b2 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c114b1)
#22 0x7f591f211e85 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c11e84)
#23 0x7f591f270fbc (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c70fbb)
#24 0x7f591f212217 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c12216)
#25 0x7f591f1dcbdf (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6bdcbde)
#26 0x7f591f231748 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c31747)
#27 0x7f591f23188f (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c3188e)
#28 0x7f591f24418f (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c4418e)
#29 0x7f59184a1272 start_thread
Task trace:
#0 0x7f5924e5877b (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0xc85877a)
#1 0x7f591f951c48 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x7351c47)
Crash keys:
  "variations" = "f38ef081-ca7d8d80,d69d967d-3695c92e,"
  "num-experiments" = "2"
  "egl-display-type" = "angle:SwANGLE"
  "gpu-gl-renderer" = "ANGLE (Google, Vulkan 1.3.0 (SwiftShader Device (Subzero) (0x0000C0DE)), SwiftShader driver-5.0.0)"
  "gpu-gl-vendor" = "Google Inc. (Google)"
  "gpu-generation-intel" = "0"
  "gpu-vsver" = "1.00"
  "gpu-psver" = "1.00"
  "gpu-driver" = "5.0.0"
  "gpu_count" = "0"
  "gpu-devid" = "0xffff"
  "gpu-venid" = "0xffff"
  "reentry_guard_tls_slot" = "unused"
  "switch-12" = "--user-data-dir=/home/emmanuel/.config/nwjs-hello"
  "switch-11" = "--variations-seed-version"
  "switch-10" = "--field-trial-handle=0,i,3959839324539446032,1056671050688396370"
  "switch-9" = "--shared-files"
  "switch-8" = "--use-angle=swiftshader-webgl"
  "switch-7" = "--use-gl=angle"
  "switch-6" = "--change-stack-guard-on-fork=enable"
  "switch-5" = "--nwapp-path=/nix/store/spvydz9fhpfyhk26rkhcjba4f3yaqpjh-hello-n"
  "switch-4" = "--user-data-dir=/home/emmanuel/.config/nwjs-hello"
  "switch-3" = "--enable-crash-reporter=,"
  "switch-2" = "--crashpad-handler-pid=7342"
  "switch-1" = "--no-sandbox"
  "num-switches" = "14"
  "osarch" = "x86_64"
  "pid" = "7469"
  "ptype" = "gpu-process"

[0503/071848.703651:ERROR:process_memory_range.cc(75)] read out of range
[7340:7340:0503/071849.363506:ERROR:gpu_process_host.cc(993)] GPU process exited unexpectedly: exit_code=133
[7513:7546:0503/071849.491393:FATAL:resource_bundle.cc(362)] Check failed: g_shared_instance_ != nullptr. 
#0 0x7fee3384f073 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c4f072)
#1 0x7fee337ae824 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6bae823)
#2 0x7fee337ae6fd (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6bae6fc)
#3 0x7fee33798bbe (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6b98bbd)
#4 0x7fee33798c5e (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6b98c5d)
#5 0x7fee337988e7 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6b988e6)
#6 0x7fee34e2200a (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x8222009)
#7 0x7fee34e11086 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x8211085)
#8 0x7fee34ed7750 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x82d774f)
#9 0x7fee34ed90f5 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x82d90f4)
#10 0x7fee34ee2b05 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x82e2b04)
#11 0x7fee34ee29ec (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x82e29eb)
#12 0x7fee394ac6bd (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0xc8ac6bc)
#13 0x7fee394749dc (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0xc8749db)
#14 0x7fee39448868 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0xc848867)
#15 0x7fee39457cca (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0xc857cc9)
#16 0x7fee39456f36 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0xc856f35)
#17 0x7fee2f0513ab (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x24513aa)
#18 0x7fee33836529 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c36528)
#19 0x7fee337fa80f (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6bfa80e)
#20 0x7fee33811a35 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c11a34)
#21 0x7fee338114b2 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c114b1)
#22 0x7fee33811e85 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c11e84)
#23 0x7fee33870fbc (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c70fbb)
#24 0x7fee33812217 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c12216)
#25 0x7fee337dcbdf (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6bdcbde)
#26 0x7fee33831748 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c31747)
#27 0x7fee3383188f (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c3188e)
#28 0x7fee3384418f (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c4418e)
#29 0x7fee2caa1272 start_thread
Task trace:
#0 0x7fee3945877b (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0xc85877a)
#1 0x7fee33f51c48 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x7351c47)
Crash keys:
  "variations" = "f38ef081-ca7d8d80,d69d967d-3695c92e,"
  "num-experiments" = "2"
  "egl-display-type" = "angle:SwANGLE"
  "gpu-gl-renderer" = "ANGLE (Google, Vulkan 1.3.0 (SwiftShader Device (Subzero) (0x0000C0DE)), SwiftShader driver-5.0.0)"
  "gpu-gl-vendor" = "Google Inc. (Google)"
  "gpu-generation-intel" = "0"
  "gpu-vsver" = "1.00"
  "gpu-psver" = "1.00"
  "gpu-driver" = "5.0.0"
  "gpu_count" = "0"
  "gpu-devid" = "0xffff"
  "gpu-venid" = "0xffff"
  "reentry_guard_tls_slot" = "unused"
  "switch-12" = "--user-data-dir=/home/emmanuel/.config/nwjs-hello"
  "switch-11" = "--variations-seed-version"
  "switch-10" = "--field-trial-handle=0,i,3959839324539446032,1056671050688396370"
  "switch-9" = "--shared-files"
  "switch-8" = "--use-angle=swiftshader-webgl"
  "switch-7" = "--use-gl=angle"
  "switch-6" = "--change-stack-guard-on-fork=enable"
  "switch-5" = "--nwapp-path=/nix/store/spvydz9fhpfyhk26rkhcjba4f3yaqpjh-hello-n"
  "switch-4" = "--user-data-dir=/home/emmanuel/.config/nwjs-hello"
  "switch-3" = "--enable-crash-reporter=,"
  "switch-2" = "--crashpad-handler-pid=7342"
  "switch-1" = "--no-sandbox"
  "num-switches" = "14"
  "osarch" = "x86_64"
  "pid" = "7513"
  "ptype" = "gpu-process"

[0503/071849.510849:ERROR:process_memory_range.cc(75)] read out of range
[7340:7340:0503/071850.159037:ERROR:gpu_process_host.cc(993)] GPU process exited unexpectedly: exit_code=133
[7557:7569:0503/071850.306589:FATAL:resource_bundle.cc(362)] Check failed: g_shared_instance_ != nullptr. 
#0 0x7f07f364f073 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c4f072)
#1 0x7f07f35ae824 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6bae823)
#2 0x7f07f35ae6fd (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6bae6fc)
#3 0x7f07f3598bbe (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6b98bbd)
#4 0x7f07f3598c5e (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6b98c5d)
#5 0x7f07f35988e7 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6b988e6)
#6 0x7f07f4c2200a (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x8222009)
#7 0x7f07f4c11086 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x8211085)
#8 0x7f07f4cd7750 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x82d774f)
#9 0x7f07f4cd90f5 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x82d90f4)
#10 0x7f07f4ce2b05 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x82e2b04)
#11 0x7f07f4ce29ec (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x82e29eb)
#12 0x7f07f92ac6bd (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0xc8ac6bc)
#13 0x7f07f92749dc (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0xc8749db)
#14 0x7f07f9248868 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0xc848867)
#15 0x7f07f9257cca (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0xc857cc9)
#16 0x7f07f9256f36 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0xc856f35)
#17 0x7f07eee513ab (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x24513aa)
#18 0x7f07f3636529 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c36528)
#19 0x7f07f35fa80f (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6bfa80e)
#20 0x7f07f3611a35 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c11a34)
#21 0x7f07f36114b2 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c114b1)
#22 0x7f07f3611e85 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c11e84)
#23 0x7f07f3671641 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c71640)
#24 0x7f07ebf12744 g_main_dispatch
Task trace:
#0 0x7f07f925877b (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0xc85877a)
#1 0x7f07f4e66492 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x8466491)
#2 0x7f07f4e66492 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x8466491)
#3 0x7f07f4e66492 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x8466491)
#4 0x7f07f4e66492 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x8466491)
Task trace buffer limit hit, update PendingTask::kTaskBacktraceLength to increase.
Crash keys:
  "variations" = "f38ef081-ca7d8d80,d69d967d-3695c92e,"
  "num-experiments" = "2"
  "gpu-gl-renderer" = "Disabled"
  "gpu-gl-vendor" = "Disabled"
  "gpu-generation-intel" = "0"
  "gpu_count" = "0"
  "gpu-devid" = "0x0000"
  "gpu-venid" = "0x0000"
  "reentry_guard_tls_slot" = "unused"
  "switch-11" = "--user-data-dir=/home/emmanuel/.config/nwjs-hello"
  "switch-10" = "--variations-seed-version"
  "switch-9" = "--field-trial-handle=0,i,3959839324539446032,1056671050688396370"
  "switch-8" = "--shared-files"
  "switch-7" = "--use-gl=disabled"
  "switch-6" = "--change-stack-guard-on-fork=enable"
  "switch-5" = "--nwapp-path=/nix/store/spvydz9fhpfyhk26rkhcjba4f3yaqpjh-hello-n"
  "switch-4" = "--user-data-dir=/home/emmanuel/.config/nwjs-hello"
  "switch-3" = "--enable-crash-reporter=,"
  "switch-2" = "--crashpad-handler-pid=7342"
  "switch-1" = "--no-sandbox"
  "num-switches" = "13"
  "osarch" = "x86_64"
  "pid" = "7557"
  "ptype" = "gpu-process"

[0503/071850.334255:ERROR:process_memory_range.cc(75)] read out of range
[7340:7340:0503/071850.730199:ERROR:gpu_process_host.cc(993)] GPU process exited unexpectedly: exit_code=133
[7579:7591:0503/071850.824831:FATAL:resource_bundle.cc(362)] Check failed: g_shared_instance_ != nullptr. 
#0 0x7faee884f073 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c4f072)
#1 0x7faee87ae824 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6bae823)
#2 0x7faee87ae6fd (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6bae6fc)
#3 0x7faee8798bbe (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6b98bbd)
#4 0x7faee8798c5e (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6b98c5d)
#5 0x7faee87988e7 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6b988e6)
#6 0x7faee9e2200a (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x8222009)
#7 0x7faee9e11086 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x8211085)
#8 0x7faee9ed7750 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x82d774f)
#9 0x7faee9ed90f5 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x82d90f4)
#10 0x7faee9ee2b05 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x82e2b04)
#11 0x7faee9ee29ec (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x82e29eb)
#12 0x7faeee4ac6bd (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0xc8ac6bc)
#13 0x7faeee4749dc (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0xc8749db)
#14 0x7faeee448868 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0xc848867)
#15 0x7faeee457cca (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0xc857cc9)
#16 0x7faeee456f36 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0xc856f35)
#17 0x7faee40513ab (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x24513aa)
#18 0x7faee8836529 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c36528)
#19 0x7faee87fa80f (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6bfa80e)
#20 0x7faee8811a35 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c11a34)
#21 0x7faee88114b2 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c114b1)
#22 0x7faee8811e85 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c11e84)
#23 0x7faee8870fbc (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c70fbb)
#24 0x7faee8812217 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c12216)
#25 0x7faee87dcbdf (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6bdcbde)
#26 0x7faee8831748 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c31747)
#27 0x7faee883188f (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c3188e)
#28 0x7faee884418f (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c4418e)
#29 0x7faee1aa1272 start_thread
Task trace:
#0 0x7faeee45877b (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0xc85877a)
#1 0x7faee8f51c48 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x7351c47)
Crash keys:
  "variations" = "f38ef081-ca7d8d80,d69d967d-3695c92e,"
  "num-experiments" = "2"
  "gpu-gl-renderer" = "Disabled"
  "gpu-gl-vendor" = "Disabled"
  "gpu-generation-intel" = "0"
  "gpu_count" = "0"
  "gpu-devid" = "0x0000"
  "gpu-venid" = "0x0000"
  "reentry_guard_tls_slot" = "unused"
  "switch-11" = "--user-data-dir=/home/emmanuel/.config/nwjs-hello"
  "switch-10" = "--variations-seed-version"
  "switch-9" = "--field-trial-handle=0,i,3959839324539446032,1056671050688396370"
  "switch-8" = "--shared-files"
  "switch-7" = "--use-gl=disabled"
  "switch-6" = "--change-stack-guard-on-fork=enable"
  "switch-5" = "--nwapp-path=/nix/store/spvydz9fhpfyhk26rkhcjba4f3yaqpjh-hello-n"
  "switch-4" = "--user-data-dir=/home/emmanuel/.config/nwjs-hello"
  "switch-3" = "--enable-crash-reporter=,"
  "switch-2" = "--crashpad-handler-pid=7342"
  "switch-1" = "--no-sandbox"
  "num-switches" = "13"
  "osarch" = "x86_64"
  "pid" = "7579"
  "ptype" = "gpu-process"

[0503/071850.836669:ERROR:process_memory_range.cc(75)] read out of range
[7340:7340:0503/071851.227346:ERROR:gpu_process_host.cc(993)] GPU process exited unexpectedly: exit_code=133
[7601:7613:0503/071851.373448:FATAL:resource_bundle.cc(362)] Check failed: g_shared_instance_ != nullptr. 
#0 0x7fbbea24f073 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c4f072)
#1 0x7fbbea1ae824 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6bae823)
#2 0x7fbbea1ae6fd (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6bae6fc)
#3 0x7fbbea198bbe (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6b98bbd)
#4 0x7fbbea198c5e (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6b98c5d)
#5 0x7fbbea1988e7 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6b988e6)
#6 0x7fbbeb82200a (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x8222009)
#7 0x7fbbeb811086 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x8211085)
#8 0x7fbbeb8d7750 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x82d774f)
#9 0x7fbbeb8d90f5 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x82d90f4)
#10 0x7fbbeb8e2b05 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x82e2b04)
#11 0x7fbbeb8e29ec (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x82e29eb)
#12 0x7fbbefeac6bd (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0xc8ac6bc)
#13 0x7fbbefe749dc (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0xc8749db)
#14 0x7fbbefe48868 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0xc848867)
#15 0x7fbbefe57cca (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0xc857cc9)
#16 0x7fbbefe56f36 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0xc856f35)
#17 0x7fbbe5a513ab (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x24513aa)
#18 0x7fbbea236529 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c36528)
#19 0x7fbbea1fa80f (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6bfa80e)
#20 0x7fbbea211a35 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c11a34)
#21 0x7fbbea2114b2 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c114b1)
#22 0x7fbbea211e85 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c11e84)
#23 0x7fbbea271641 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c71640)
#24 0x7fbbe3325744 g_main_dispatch
Task trace:
#0 0x7fbbefe5877b (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0xc85877a)
#1 0x7fbbeba66492 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x8466491)
#2 0x7fbbeba66492 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x8466491)
#3 0x7fbbeba66492 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x8466491)
#4 0x7fbbeba66492 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x8466491)
Task trace buffer limit hit, update PendingTask::kTaskBacktraceLength to increase.
Crash keys:
  "variations" = "f38ef081-ca7d8d80,d69d967d-3695c92e,"
  "num-experiments" = "2"
  "gpu-gl-renderer" = "Disabled"
  "gpu-gl-vendor" = "Disabled"
  "gpu-generation-intel" = "0"
  "gpu_count" = "0"
  "gpu-devid" = "0x0000"
  "gpu-venid" = "0x0000"
  "reentry_guard_tls_slot" = "unused"
  "switch-11" = "--user-data-dir=/home/emmanuel/.config/nwjs-hello"
  "switch-10" = "--variations-seed-version"
  "switch-9" = "--field-trial-handle=0,i,3959839324539446032,1056671050688396370"
  "switch-8" = "--shared-files"
  "switch-7" = "--use-gl=disabled"
  "switch-6" = "--change-stack-guard-on-fork=enable"
  "switch-5" = "--nwapp-path=/nix/store/spvydz9fhpfyhk26rkhcjba4f3yaqpjh-hello-n"
  "switch-4" = "--user-data-dir=/home/emmanuel/.config/nwjs-hello"
  "switch-3" = "--enable-crash-reporter=,"
  "switch-2" = "--crashpad-handler-pid=7342"
  "switch-1" = "--no-sandbox"
  "num-switches" = "13"
  "osarch" = "x86_64"
  "pid" = "7601"
  "ptype" = "gpu-process"

[0503/071851.405752:ERROR:process_memory_range.cc(75)] read out of range
[7340:7340:0503/071851.831452:ERROR:gpu_process_host.cc(993)] GPU process exited unexpectedly: exit_code=133
[7340:7340:0503/071851.831503:FATAL:gpu_data_manager_impl_private.cc(448)] GPU process isn't usable. Goodbye.
#0 0x7f47d204f073 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c4f072)
#1 0x7f47d1fae824 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6bae823)
#2 0x7f47d1faf2e9 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6baf2e8)
#3 0x7f47d00e84a7 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x4ce84a6)
#4 0x7f47d00e5411 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x4ce5410)
#5 0x7f47d00e3eeb (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x4ce3eea)
#6 0x7f47d00f0463 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x4cf0462)
#7 0x7f47d00f1ab7 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x4cf1ab6)
#8 0x7f47cfed0db4 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x4ad0db3)
#9 0x7f47d2c20063 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x7820062)
#10 0x7f47d2739275 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x7339274)
#11 0x7f47d2c23f02 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x7823f01)
#12 0x7f47d2c2548d (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x782548c)
#13 0x7f47d2734153 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x7334152)
#14 0x7f47d2734b03 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x7334b02)
#15 0x7f47ce2a9a49 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x2ea9a48)
#16 0x7f47cda1c6b3 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x261c6b2)
#17 0x7f47d2751a69 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x7351a68)
#18 0x7f47d2751dd5 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x7351dd4)
#19 0x7f47d1ffa80f (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6bfa80e)
#20 0x7f47d2011a35 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c11a34)
#21 0x7f47d20114b2 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c114b1)
#22 0x7f47d2011e85 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c11e84)
#23 0x7f47d2071641 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c71640)
#24 0x7f47cb125744 g_main_dispatch
#25 0x7f47d2070f2b (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c70f2a)
#26 0x7f47d2012217 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6c12216)
#27 0x7f47d1fdcbdf (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6bdcbde)
#28 0x7f47cfef1c4a (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x4af1c49)
#29 0x7f47cfef3892 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x4af3891)
#30 0x7f47cfeef4d8 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x4aef4d7)
#31 0x7f47d146a8fa (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x606a8f9)
#32 0x7f47d146bf1d (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x606bf1c)
#33 0x7f47d146bd20 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x606bd1f)
#34 0x7f47d1469411 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6069410)
#35 0x7f47d1469a37 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x6069a36)
#36 0x7f47cd84b2e6 ChromeMain
#37 0x7f47cb23d10e __libc_start_call_main
Task trace:
#0 0x7f47d2751c48 (/nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/share/nwjs/lib/libnw.so+0x7351c47)
Crash keys:
  "gpu-gl-renderer" = "Disabled"
  "gpu-gl-vendor" = "Disabled"
  "gpu-generation-intel" = "0"
  "gpu_count" = "0"
  "gpu-devid" = "0x0000"
  "gpu-venid" = "0x0000"
  "extension-1" = "egfkechcijifdnbepfmkcodhdnocaikp"
  "num-extensions" = "1"
  "switch-4" = "/nix/store/spvydz9fhpfyhk26rkhcjba4f3yaqpjh-hello-nwjs/share"
  "switch-3" = "--no-zygote"
  "reentry_guard_tls_slot" = "unused"
  "variations" = "f38ef081-ca7d8d80,fea8193a-88a60eb2,9481ce98-3d47f4f4,70678518-dee66fa8,be338734-dee66fa8,5f9907a9-dee66fa8,8eeccb9a-dee66fa8,2b465683-dee66fa8,52fc7926-dee66fa8,a41a7188-dee66fa8,ff71bfdc-dee66fa8,4b935545-3d47f4f4,9a38bae3-3d47f4f4,6948f188-f23d1dea,2d1e43a3-3d47f4f4,386dc267-3d47f4f4,d69d967d-3695c92e,"
  "num-experiments" = "17"
  "switch-2" = "--no-sandbox"
  "switch-1" = "--user-data-dir=/home/emmanuel/.config/nwjs-hello"
  "num-switches" = "6"
  "osarch" = "x86_64"
  "pid" = "7340"
  "ptype" = "browser"

[0503/071851.870033:ERROR:process_memory_range.cc(75)] read out of range
./result/bin/hello-nwjs: line 1:  7340 Trace/breakpoint trap   (core dumped) /nix/store/0y8mw3hrc93hkx9cm95sk285b3z84p07-nwjs-0.85.0/bin/nw /nix/store/spvydz9fhpfyhk26rkhcjba4f3yaqpjh-hello-nwjs/share
```
