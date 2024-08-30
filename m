From: "zierf" <zierf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Keeweb crashing due to missing libGL
Date: Fri, 30 Aug 2024 19:34:07 +0000
Message-ID: <338459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338459
X-GitHub-Login: zierf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Keeweb opens an empty window, hangs for a few seconds and then the program simply crashes.
Looks like a missing libGL dependency.

Log without libGL
```SH
ELECTRON_ENABLE_LOGGING=true ELECTRON_DEBUG_NOTIFICATIONS=true ELECTRON_ENABLE_STACK_DUMPING=true keeweb                                                                                                                                                       on  master [?] took 2s

(keeweb:11735): Gtk-WARNING **: 20:10:36.721: Theme parsing error: gtk.css:68:35: The style property GtkButton:child-displacement-x is deprecated and shouldn't be used anymore. It will be removed in a future version

(keeweb:11735): Gtk-WARNING **: 20:10:36.721: Theme parsing error: gtk.css:69:35: The style property GtkButton:child-displacement-y is deprecated and shouldn't be used anymore. It will be removed in a future version

(keeweb:11735): Gtk-WARNING **: 20:10:36.721: Theme parsing error: gtk.css:73:46: The style property GtkScrolledWindow:scrollbars-within-bevel is deprecated and shouldn't be used anymore. It will be removed in a future version
Gtk-Message: 20:10:36.734: Failed to load module "appmenu-gtk-module": 'gtk_module_display_init': /run/current-system/sw/lib/gtk-3.0/modules/libwindow-decorations-gtk-module.so: undefined symbol: gtk_module_display_init
[11775:0830/201036.750024:ERROR:angle_platform_impl.cc(43)] Display.cpp:832 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[11775:0830/201036.750133:ERROR:gl_surface_egl.cc(774)] EGL Driver message (Critical) eglInitialize: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[11775:0830/201036.750169:ERROR:gl_surface_egl.cc(1329)] eglInitialize OpenGL failed with error EGL_NOT_INITIALIZED, trying next display type
[11775:0830/201036.750263:ERROR:angle_platform_impl.cc(43)] Display.cpp:832 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[11775:0830/201036.750294:ERROR:gl_surface_egl.cc(774)] EGL Driver message (Critical) eglInitialize: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[11775:0830/201036.750334:ERROR:gl_surface_egl.cc(1329)] eglInitialize OpenGLES failed with error EGL_NOT_INITIALIZED
[11775:0830/201036.750364:ERROR:gl_initializer_linux_x11.cc(182)] GLSurfaceEGL::InitializeOneOff failed.
[11775:0830/201036.751550:ERROR:viz_main_impl.cc(150)] Exiting GPU process due to errors during initialization
[11735:0830/201036.915936:INFO:CONSOLE(13)] "(electron) The remote module is deprecated. Use https://github.com/electron/remote instead.", source: electron/js2c/renderer_init.js (13)
[11735:0830/201036.956269:WARNING:gpu_process_host.cc(1283)] The GPU process has crashed 1 time(s)
[11735:0830/201036.968410:INFO:CONSOLE(1)] "2024-08-30T18:10:36.968Z [settings-manager] Theme changed fb", source: file:///nix/store/dqd70iqg5fxilhz7yw1n38rcf9wyb3df-keeweb-1.18.7/share/keeweb-desktop/resources/app.asar/index.html (1)
[11735:0830/201036.968965:INFO:CONSOLE(1)] "2024-08-30T18:10:36.968Z [usb-listener] Starting USB listener", source: file:///nix/store/dqd70iqg5fxilhz7yw1n38rcf9wyb3df-keeweb-1.18.7/share/keeweb-desktop/resources/app.asar/index.html (1)
[11735:0830/201036.968997:INFO:CONSOLE(1)] "2024-08-30T18:10:36.968Z [native-module-connector] Starting native module host", source: file:///nix/store/dqd70iqg5fxilhz7yw1n38rcf9wyb3df-keeweb-1.18.7/share/keeweb-desktop/resources/app.asar/index.html (1)
[11735:0830/201037.085508:INFO:CONSOLE(1)] "2024-08-30T18:10:37.085Z [start-profiler] App started in 324ms: fetching=102ms, pre-init=152ms, loading modules=41ms, document ready=7ms, creating app model=1ms, loading configs=4ms, initializing modules=1ms, loading remote config=1ms, checking features=0ms, initializing storage=0ms, starting usb=0ms, first view rendering=116ms, app ready event=0ms", source: file:///nix/store/dqd70iqg5fxilhz7yw1n38rcf9wyb3df-keeweb-1.18.7/share/keeweb-desktop/resources/app.asar/index.html (1)
[11735:0830/201037.180989:WARNING:gpu_process_host.cc(1283)] The GPU process has crashed 2 time(s)
[11735:0830/201037.399158:WARNING:gpu_process_host.cc(1283)] The GPU process has crashed 3 time(s)
[11735:0830/201037.608138:WARNING:gpu_process_host.cc(1283)] The GPU process has crashed 4 time(s)
[11735:0830/201037.778545:WARNING:gpu_process_host.cc(1283)] The GPU process has crashed 5 time(s)
[11735:0830/201037.969287:WARNING:gpu_process_host.cc(1283)] The GPU process has crashed 6 time(s)
[11735:0830/201037.969306:FATAL:gpu_data_manager_impl_private.cc(415)] GPU process isn't usable. Goodbye.
zsh: trace trap (core dumped)  ELECTRON_ENABLE_LOGGING=true ELECTRON_DEBUG_NOTIFICATIONS=true =true keeweb
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Open Keeweb from Terminal or _.desktop_ file.

### Expected behavior
Keeweb not crashing.

### Screenshots
Just an empty window with only an icon and title.

### Additional context

Can be started with following Command:
```SH
LD_LIBRARY_PATH=$LD_LIBRARY_PATH:$(nix eval --raw nixpkgs#libGL)/lib keeweb
```
Using this overlay to launch it without having to use the terminal.
```SH
  keeweb-overlay = (final: prev: {
    keeweb = prev.keeweb.overrideAttrs (prevAttrs: {
      nativeBuildInputs = (prevAttrs.nativeBuildInputs or [ ]) ++ (with pkgs; [
        makeWrapper
      ]);
      buildInputs = (prevAttrs.buildInputs or [ ]) ++ (with pkgs; [
        pkgs.libGL
      ]);

      postInstall = (prevAttrs.postInstall or "") + ''
        wrapProgram $out/bin/keeweb \
          --prefix LD_LIBRARY_PATH : "${pkgs.lib.makeLibraryPath [ pkgs.libGL ]}"
      '';
    });
  });
```
### Notify maintainers

@sikmir

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"

 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.5-xanmod1, NixOS, 24.11 (Vicuna), 24.11.20240818.8a33541`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/d9gbq853jvbccrz5g3y0irbwgc57w137-source`
```
`nixpkgs: github:NixOS/nixpkgs/8a3354191c0d7144db9756a74755672387b702ba`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/338459
