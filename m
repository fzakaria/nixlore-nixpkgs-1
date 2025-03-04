From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nwjs: process_memory_range.cc(75) read out of range
Date: Tue, 04 Mar 2025 21:39:48 +0000
Message-ID: <387111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387111
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

(Also tried master branch. It has the same bug.)

### Describe the bug

Similar symptom to #308565 but with different reason. That issue was closed after adding `libGL` to `nwEnv`, but that fix does not seem to help me.

Same problem as bakustarver/rpgmakermlinux-cicpoffs#9.

### Steps to reproduce

Write the two files in the current directory:
`index.html`:
```html
<html>
<head><title>Hello, nwjs</title></head>
<body><h1>Can you see me now?</h1></body>
</html>
```
`package.json`:
```json
{
  "name": "nwjs-hello",
  "description": "Just a test for nwjs",
  "version": "0.1.0",
  "main": "index.html",
  "window": {
    "toolbar": false,
    "width": 660,
    "height": 500
  }
}
```
Then run command `nw`. A blank window (with title bar and no contents) shows while the terminal prints out coredump information. After the coredump finishes, the window disappears, and the program quits.

### Expected behaviour

A window showing the contents of the HTML file should appear.

### Screenshots

_No response_

### Relevant log output

Terminal output
```console
[0304/133034.111565:ERROR:elf_dynamic_array_reader.h(64)] tag not found
[0304/133034.111853:ERROR:process_memory_range.cc(75)] read out of range
[0304/133034.111874:ERROR:process_memory_range.cc(75)] read out of range
[1567458:1567458:0304/133034.373083:ERROR:object_proxy.cc(576)] Failed to call method: org.freedesktop.ScreenSaver.GetActive: object_path= /org/freedesktop/ScreenSaver: org.freedesktop.DBus.Error.NotSupported: This method is not part of the idle inhibition specification: https://specifications.freedesktop.org/idle-inhibit-spec/latest/
[1567492:1567492:0304/133034.490962:FATAL:resource_bundle.cc(363)] Check failed: g_shared_instance_ != nullptr. 
#0 0x7f519b1ef39e (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x71ef39d)
#1 0x7f519b1495ac (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x71495ab)
#2 0x7f519b14948d (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x714948c)
#3 0x7f519b132450 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x713244f)
#4 0x7f519b1324ae (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x71324ad)
#5 0x7f519b132213 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x7132212)
#6 0x7f519c7d005a (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x87d0059)
#7 0x7f519c7bf036 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x87bf035)
#8 0x7f519c885c60 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x8885c5f)
#9 0x7f519c88772a (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x8887729)
#10 0x7f519c891295 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x8891294)
#11 0x7f519c8912de (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x88912dd)
#12 0x7f519c8638a5 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x88638a4)
#13 0x7f51965d443b (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x25d443a)
#14 0x7f519b196edf (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x7196ede)
#15 0x7f519b1b0985 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x71b0984)
#16 0x7f519b1b03eb (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x71b03ea)
#17 0x7f519b1b0e15 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x71b0e14)
#18 0x7f519b213cec (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x7213ceb)
#19 0x7f519b1b11b0 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x71b11af)
#20 0x7f519b17899f (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x717899e)
#21 0x7f51a0eba9cf (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0xceba9ce)
#22 0x7f519a64bc13 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x664bc12)
#23 0x7f519a64ccff (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x664ccfe)
#24 0x7f519a64a421 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x664a420)
#25 0x7f519a64aa47 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x664aa46)
#26 0x7f51965ce2e6 ChromeMain
#27 0x7f5193e3127e __libc_start_call_main
Task trace:
#0 0x7f519c8637a2 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x88637a1)
#1 0x7f519cb97ef9 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x8b97ef8)
#2 0x7f519cb965a3 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x8b965a2)
#3 0x7f51a0ed86bb (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0xced86ba)
#4 0x7f519b9128e8 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x79128e7)
Crash keys:
  "gpu-gl-context-is-virtual" = "0"
  "gpu-url-chunk-chrome" = "chrome://gpu/SkiaRenderer"
  "gr-context-type" = "GaneshGL"
  "variations" = "9481ce98-3d47f4f4,70678518-dee66fa8,be338734-dee66fa8,5f9907a9-dee66fa8,8eeccb9a-dee66fa8,2b465683-dee66fa8,52fc7926-dee66fa8,bc9b361d-dee66fa8,a41a7188-dee66fa8,ff71bfdc-dee66fa8,e7cc79d5-dee66fa8,4b935545-3d47f4f4,9a38bae3-3d47f4f4,2d1e43a3-3d47f4f4,386dc267-3d47f4f4,d69d967d-3695c92e,"
  "num-experiments" = "16"
  "egl-display-type" = "angle:OpenGL"
  "gpu-gl-renderer" = "ANGLE (NVIDIA Corporation, NVIDIA GeForce RTX 3050 Laptop GPU/PCIe/SSE2, OpenGL 4.5.0 NVIDIA 535.216.01)"
  "gpu-gl-vendor" = "Google Inc. (NVIDIA Corporation)"
  "gpu-generation-intel" = "0"
  "gpu-vsver" = "1.00"
  "gpu-psver" = "1.00"
  "gpu-driver" = "535.216.01"
  "gpu_count" = "0"
  "gpu-devid" = "0x0000"
  "gpu-venid" = "0x0000"
  "reentry_guard_tls_slot" = "unused"
  "switch-10" = "--user-data-dir=/home/ulysses/.config/nwjs"
  "switch-9" = "--variations-seed-version"
  "switch-8" = "--field-trial-handle=3,i,9724361002300892385,8021750447135906228"
  "switch-7" = "--shared-files"
  "switch-6" = "--change-stack-guard-on-fork=enable"
  "switch-5" = "--nwapp-path"
  "switch-4" = "--user-data-dir=/home/ulysses/.config/nwjs"
  "switch-3" = "--enable-crash-reporter=,"
  "switch-2" = "--crashpad-handler-pid=1567460"
  "switch-1" = "--no-sandbox"
  "num-switches" = "12"
  "osarch" = "x86_64"
  "pid" = "1567492"
  "ptype" = "gpu-process"

[0304/133034.507419:ERROR:process_memory_range.cc(75)] read out of range
[0304/133034.507453:ERROR:process_memory_range.cc(75)] read out of range
[1567458:1567458:0304/133034.957283:ERROR:gpu_process_host.cc(1011)] GPU process exited unexpectedly: exit_code=133
[1567558:1567558:0304/133035.307678:FATAL:resource_bundle.cc(363)] Check failed: g_shared_instance_ != nullptr. 
#0 0x7facfe9ef39e (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x71ef39d)
#1 0x7facfe9495ac (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x71495ab)
#2 0x7facfe94948d (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x714948c)
#3 0x7facfe932450 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x713244f)
#4 0x7facfe9324ae (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x71324ad)
#5 0x7facfe932213 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x7132212)
#6 0x7facfffd005a (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x87d0059)
#7 0x7facfffbf036 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x87bf035)
#8 0x7fad00085c60 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x8885c5f)
#9 0x7fad0008772a (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x8887729)
#10 0x7fad00091295 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x8891294)
#11 0x7fad000912de (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x88912dd)
#12 0x7fad000638a5 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x88638a4)
#13 0x7facf9dd443b (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x25d443a)
#14 0x7facfe996edf (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x7196ede)
#15 0x7facfe9b0985 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x71b0984)
#16 0x7facfe9b03eb (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x71b03ea)
#17 0x7facfe9b0e15 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x71b0e14)
#18 0x7facfea143b1 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x72143b0)
#19 0x7facf710b571 g_main_context_dispatch_unlocked
#20 0x93b741815a4e3200 <unknown>
#21 0x7facfea13c5b (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x7213c5a)
#22 0x7facfe9b11b0 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x71b11af)
#23 0x7facfe97899f (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x717899e)
#24 0x7fad046ba9cf (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0xceba9ce)
#25 0x7facfde4bc13 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x664bc12)
#26 0x7facfde4ccff (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x664ccfe)
#27 0x7facfde4a421 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x664a420)
#28 0x7facfde4aa47 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x664aa46)
#29 0x7facf9dce2e6 ChromeMain
#30 0x7facf763127e __libc_start_call_main
Task trace:
#0 0x7fad000637a2 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x88637a1)
#1 0x7fad00397ef9 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x8b97ef8)
#2 0x7fad003965a3 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x8b965a2)
#3 0x7fad046d86bb (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0xced86ba)
#4 0x7facff1128e8 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x79128e7)
Crash keys:
  "gpu-url-chunk" = "chrome-extension://aafddpmiffkameplnjkglahmbnbgidce/nw_blank.html"
  "gpu-gl-context-is-virtual" = "0"
  "gpu-url-chunk-chrome" = "chrome://gpu/SkiaRenderer"
  "gr-context-type" = "GaneshGL"
  "variations" = "9481ce98-3d47f4f4,70678518-dee66fa8,be338734-dee66fa8,5f9907a9-dee66fa8,8eeccb9a-dee66fa8,2b465683-dee66fa8,52fc7926-dee66fa8,bc9b361d-dee66fa8,a41a7188-dee66fa8,ff71bfdc-dee66fa8,e7cc79d5-dee66fa8,4b935545-3d47f4f4,9a38bae3-3d47f4f4,2d1e43a3-3d47f4f4,386dc267-3d47f4f4,d69d967d-3695c92e,"
  "num-experiments" = "16"
  "egl-display-type" = "angle:OpenGL"
  "gpu-gl-renderer" = "ANGLE (NVIDIA Corporation, NVIDIA GeForce RTX 3050 Laptop GPU/PCIe/SSE2, OpenGL 4.5.0 NVIDIA 535.216.01)"
  "gpu-gl-vendor" = "Google Inc. (NVIDIA Corporation)"
  "gpu-generation-intel" = "0"
  "gpu-vsver" = "1.00"
  "gpu-psver" = "1.00"
  "gpu-driver" = "535.216.01"
  "gpu_count" = "0"
  "gpu-devid" = "0x0000"
  "gpu-venid" = "0x0000"
  "reentry_guard_tls_slot" = "unused"
  "switch-10" = "--user-data-dir=/home/ulysses/.config/nwjs"
  "switch-9" = "--variations-seed-version"
  "switch-8" = "--field-trial-handle=3,i,9724361002300892385,8021750447135906228"
  "switch-7" = "--shared-files"
  "switch-6" = "--change-stack-guard-on-fork=enable"
  "switch-5" = "--nwapp-path"
  "switch-4" = "--user-data-dir=/home/ulysses/.config/nwjs"
  "switch-3" = "--enable-crash-reporter=,"
  "switch-2" = "--crashpad-handler-pid=1567460"
  "switch-1" = "--no-sandbox"
  "num-switches" = "12"
  "osarch" = "x86_64"
  "pid" = "1567558"
  "ptype" = "gpu-process"

[0304/133035.322979:ERROR:process_memory_range.cc(75)] read out of range
[0304/133035.323001:ERROR:process_memory_range.cc(75)] read out of range
[1567458:1567458:0304/133035.722421:ERROR:gpu_process_host.cc(1011)] GPU process exited unexpectedly: exit_code=133
[1567586:1567586:0304/133036.057942:FATAL:resource_bundle.cc(363)] Check failed: g_shared_instance_ != nullptr. 
#0 0x7f414fdef39e (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x71ef39d)
#1 0x7f414fd495ac (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x71495ab)
#2 0x7f414fd4948d (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x714948c)
#3 0x7f414fd32450 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x713244f)
#4 0x7f414fd324ae (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x71324ad)
#5 0x7f414fd32213 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x7132212)
#6 0x7f41513d005a (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x87d0059)
#7 0x7f41513bf036 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x87bf035)
#8 0x7f4151485c60 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x8885c5f)
#9 0x7f415148772a (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x8887729)
#10 0x7f4151491295 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x8891294)
#11 0x7f41514912de (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x88912dd)
#12 0x7f41514638a5 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x88638a4)
#13 0x7f414b1d443b (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x25d443a)
#14 0x7f414fd96edf (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x7196ede)
#15 0x7f414fdb0985 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x71b0984)
#16 0x7f414fdb03eb (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x71b03ea)
#17 0x7f414fdb0e15 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x71b0e14)
#18 0x7f414fe13cec (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x7213ceb)
#19 0x7f414fdb11b0 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x71b11af)
#20 0x7f414fd7899f (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x717899e)
#21 0x7f4155aba9cf (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0xceba9ce)
#22 0x7f414f24bc13 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x664bc12)
#23 0x7f414f24ccff (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x664ccfe)
#24 0x7f414f24a421 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x664a420)
#25 0x7f414f24aa47 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x664aa46)
#26 0x7f414b1ce2e6 ChromeMain
#27 0x7f4148a3127e __libc_start_call_main
Task trace:
#0 0x7f41514637a2 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x88637a1)
#1 0x7f4151797ef9 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x8b97ef8)
#2 0x7f4151797ef9 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x8b97ef8)
#3 0x7f41517965a3 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x8b965a2)
#4 0x7f4155ad86bb (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0xced86ba)
Task trace buffer limit hit, update PendingTask::kTaskBacktraceLength to increase.
Crash keys:
  "gpu-url-chunk" = "chrome-extension://aafddpmiffkameplnjkglahmbnbgidce/nw_blank.html"
  "gpu-gl-context-is-virtual" = "0"
  "gpu-url-chunk-chrome" = "chrome://gpu/SkiaRenderer"
  "gr-context-type" = "GaneshGL"
  "variations" = "9481ce98-3d47f4f4,70678518-dee66fa8,be338734-dee66fa8,5f9907a9-dee66fa8,8eeccb9a-dee66fa8,2b465683-dee66fa8,52fc7926-dee66fa8,bc9b361d-dee66fa8,a41a7188-dee66fa8,ff71bfdc-dee66fa8,e7cc79d5-dee66fa8,4b935545-3d47f4f4,9a38bae3-3d47f4f4,2d1e43a3-3d47f4f4,386dc267-3d47f4f4,d69d967d-3695c92e,"
  "num-experiments" = "16"
  "egl-display-type" = "angle:OpenGL"
  "gpu-gl-renderer" = "ANGLE (NVIDIA Corporation, NVIDIA GeForce RTX 3050 Laptop GPU/PCIe/SSE2, OpenGL 4.5.0 NVIDIA 535.216.01)"
  "gpu-gl-vendor" = "Google Inc. (NVIDIA Corporation)"
  "gpu-generation-intel" = "0"
  "gpu-vsver" = "1.00"
  "gpu-psver" = "1.00"
  "gpu-driver" = "535.216.01"
  "gpu_count" = "0"
  "gpu-devid" = "0x0000"
  "gpu-venid" = "0x0000"
  "reentry_guard_tls_slot" = "unused"
  "switch-10" = "--user-data-dir=/home/ulysses/.config/nwjs"
  "switch-9" = "--variations-seed-version"
  "switch-8" = "--field-trial-handle=3,i,9724361002300892385,8021750447135906228"
  "switch-7" = "--shared-files"
  "switch-6" = "--change-stack-guard-on-fork=enable"
  "switch-5" = "--nwapp-path"
  "switch-4" = "--user-data-dir=/home/ulysses/.config/nwjs"
  "switch-3" = "--enable-crash-reporter=,"
  "switch-2" = "--crashpad-handler-pid=1567460"
  "switch-1" = "--no-sandbox"
  "num-switches" = "12"
  "osarch" = "x86_64"
  "pid" = "1567586"
  "ptype" = "gpu-process"

[0304/133036.072634:ERROR:process_memory_range.cc(75)] read out of range
[0304/133036.072654:ERROR:process_memory_range.cc(75)] read out of range
[1567458:1567458:0304/133036.479810:ERROR:gpu_process_host.cc(1011)] GPU process exited unexpectedly: exit_code=133
[1567514:1567522:0304/133036.554386:ERROR:command_buffer_proxy_impl.cc(132)] ContextResult::kTransientFailure: Failed to send GpuControl.CreateCommandBuffer.
[1567616:1567644:0304/133036.559287:FATAL:resource_bundle.cc(363)] Check failed: g_shared_instance_ != nullptr. 
#0 0x7f2c885ef39e (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x71ef39d)
#1 0x7f2c885495ac (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x71495ab)
#2 0x7f2c8854948d (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x714948c)
#3 0x7f2c88532450 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x713244f)
#4 0x7f2c885324ae (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x71324ad)
#5 0x7f2c88532213 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x7132212)
#6 0x7f2c89bd005a (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x87d0059)
#7 0x7f2c89bbf036 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x87bf035)
#8 0x7f2c89c85c60 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x8885c5f)
#9 0x7f2c89c8772a (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x8887729)
#10 0x7f2c89c91295 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x8891294)
#11 0x7f2c89c9117c (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x889117b)
#12 0x7f2c8e32cdf7 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0xcf2cdf6)
#13 0x7f2c8e2f6d84 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0xcef6d83)
#14 0x7f2c8e2c9255 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0xcec9254)
#15 0x7f2c8e2d7c21 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0xced7c20)
#16 0x7f2c8e2d6e96 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0xced6e95)
#17 0x7f2c839d443b (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x25d443a)
#18 0x7f2c885d75a9 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x71d75a8)
#19 0x7f2c88596edf (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x7196ede)
#20 0x7f2c885b0985 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x71b0984)
#21 0x7f2c885b03eb (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x71b03ea)
#22 0x7f2c885b0e15 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x71b0e14)
#23 0x7f2c88613cec (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x7213ceb)
#24 0x7f2c885b11b0 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x71b11af)
#25 0x7f2c8857899f (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x717899e)
#26 0x7f2c885d24a8 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x71d24a7)
#27 0x7f2c885d25f9 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x71d25f8)
#28 0x7f2c885e4d0f (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x71e4d0e)
#29 0x7f2c81297d02 start_thread
Task trace:
#0 0x7f2c8e2d86bb (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0xced86ba)
#1 0x7f2c88d128e8 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x79128e7)
Crash keys:
  "gr-context-type" = "None"
  "variations" = "9481ce98-3d47f4f4,70678518-dee66fa8,be338734-dee66fa8,5f9907a9-dee66fa8,8eeccb9a-dee66fa8,2b465683-dee66fa8,52fc7926-dee66fa8,bc9b361d-dee66fa8,a41a7188-dee66fa8,ff71bfdc-dee66fa8,e7cc79d5-dee66fa8,4b935545-3d47f4f4,9a38bae3-3d47f4f4,2d1e43a3-3d47f4f4,386dc267-3d47f4f4,d69d967d-3695c92e,"
  "num-experiments" = "16"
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
  "switch-12" = "--user-data-dir=/home/ulysses/.config/nwjs"
  "switch-11" = "--variations-seed-version"
  "switch-10" = "--field-trial-handle=3,i,9724361002300892385,8021750447135906228"
  "switch-9" = "--shared-files"
  "switch-8" = "--use-angle=swiftshader-webgl"
  "switch-7" = "--use-gl=angle"
  "switch-6" = "--change-stack-guard-on-fork=enable"
  "switch-5" = "--nwapp-path"
  "switch-4" = "--user-data-dir=/home/ulysses/.config/nwjs"
  "switch-3" = "--enable-crash-reporter=,"
  "switch-2" = "--crashpad-handler-pid=1567460"
  "switch-1" = "--no-sandbox"
  "num-switches" = "14"
  "osarch" = "x86_64"
  "pid" = "1567616"
  "ptype" = "gpu-process"

[0304/133036.573212:ERROR:process_memory_range.cc(75)] read out of range
[0304/133036.573243:ERROR:process_memory_range.cc(75)] read out of range
[1567458:1567458:0304/133037.218405:ERROR:gpu_process_host.cc(1011)] GPU process exited unexpectedly: exit_code=133
[1567653:1567680:0304/133037.298777:FATAL:resource_bundle.cc(363)] Check failed: g_shared_instance_ != nullptr. 
#0 0x7f7ef05ef39e (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x71ef39d)
#1 0x7f7ef05495ac (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x71495ab)
#2 0x7f7ef054948d (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x714948c)
#3 0x7f7ef0532450 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x713244f)
#4 0x7f7ef05324ae (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x71324ad)
#5 0x7f7ef0532213 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x7132212)
#6 0x7f7ef1bd005a (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x87d0059)
#7 0x7f7ef1bbf036 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x87bf035)
#8 0x7f7ef1c85c60 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x8885c5f)
#9 0x7f7ef1c8772a (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x8887729)
#10 0x7f7ef1c91295 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x8891294)
#11 0x7f7ef1c9117c (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x889117b)
#12 0x7f7ef632cdf7 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0xcf2cdf6)
#13 0x7f7ef62f6d84 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0xcef6d83)
#14 0x7f7ef62c9255 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0xcec9254)
#15 0x7f7ef62d7c21 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0xced7c20)
#16 0x7f7ef62d6e96 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0xced6e95)
#17 0x7f7eeb9d443b (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x25d443a)
#18 0x7f7ef05d75a9 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x71d75a8)
#19 0x7f7ef0596edf (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x7196ede)
#20 0x7f7ef05b0985 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x71b0984)
#21 0x7f7ef05b03eb (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x71b03ea)
#22 0x7f7ef05b0e15 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x71b0e14)
#23 0x7f7ef0613cec (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x7213ceb)
#24 0x7f7ef05b11b0 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x71b11af)
#25 0x7f7ef057899f (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x717899e)
#26 0x7f7ef05d24a8 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x71d24a7)
#27 0x7f7ef05d25f9 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x71d25f8)
#28 0x7f7ef05e4d0f (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x71e4d0e)
#29 0x7f7ee9297d02 start_thread
Task trace:
#0 0x7f7ef62d86bb (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0xced86ba)
#1 0x7f7ef0d128e8 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x79128e7)
Crash keys:
  "gr-context-type" = "None"
  "variations" = "9481ce98-3d47f4f4,70678518-dee66fa8,be338734-dee66fa8,5f9907a9-dee66fa8,8eeccb9a-dee66fa8,2b465683-dee66fa8,52fc7926-dee66fa8,bc9b361d-dee66fa8,a41a7188-dee66fa8,ff71bfdc-dee66fa8,e7cc79d5-dee66fa8,4b935545-3d47f4f4,9a38bae3-3d47f4f4,2d1e43a3-3d47f4f4,386dc267-3d47f4f4,d69d967d-3695c92e,"
  "num-experiments" = "16"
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
  "switch-12" = "--user-data-dir=/home/ulysses/.config/nwjs"
  "switch-11" = "--variations-seed-version"
  "switch-10" = "--field-trial-handle=3,i,9724361002300892385,8021750447135906228"
  "switch-9" = "--shared-files"
  "switch-8" = "--use-angle=swiftshader-webgl"
  "switch-7" = "--use-gl=angle"
  "switch-6" = "--change-stack-guard-on-fork=enable"
  "switch-5" = "--nwapp-path"
  "switch-4" = "--user-data-dir=/home/ulysses/.config/nwjs"
  "switch-3" = "--enable-crash-reporter=,"
  "switch-2" = "--crashpad-handler-pid=1567460"
  "switch-1" = "--no-sandbox"
  "num-switches" = "14"
  "osarch" = "x86_64"
  "pid" = "1567653"
  "ptype" = "gpu-process"

[0304/133037.313250:ERROR:process_memory_range.cc(75)] read out of range
[0304/133037.313276:ERROR:process_memory_range.cc(75)] read out of range
[1567458:1567458:0304/133037.971390:ERROR:gpu_process_host.cc(1011)] GPU process exited unexpectedly: exit_code=133
[1567708:1567738:0304/133038.054702:FATAL:resource_bundle.cc(363)] Check failed: g_shared_instance_ != nullptr. 
#0 0x7fa88a9ef39e (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x71ef39d)
#1 0x7fa88a9495ac (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x71495ab)
#2 0x7fa88a94948d (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x714948c)
#3 0x7fa88a932450 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x713244f)
#4 0x7fa88a9324ae (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x71324ad)
#5 0x7fa88a932213 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x7132212)
#6 0x7fa88bfd005a (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x87d0059)
#7 0x7fa88bfbf036 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x87bf035)
#8 0x7fa88c085c60 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x8885c5f)
#9 0x7fa88c08772a (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x8887729)
#10 0x7fa88c091295 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x8891294)
#11 0x7fa88c09117c (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x889117b)
#12 0x7fa89072cdf7 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0xcf2cdf6)
#13 0x7fa8906f6d84 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0xcef6d83)
#14 0x7fa8906c9255 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0xcec9254)
#15 0x7fa8906d7c21 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0xced7c20)
#16 0x7fa8906d6e96 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0xced6e95)
#17 0x7fa885dd443b (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x25d443a)
#18 0x7fa88a9d75a9 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x71d75a8)
#19 0x7fa88a996edf (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x7196ede)
#20 0x7fa88a9b0985 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x71b0984)
#21 0x7fa88a9b03eb (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x71b03ea)
#22 0x7fa88a9b0e15 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x71b0e14)
#23 0x7fa88aa13cec (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x7213ceb)
#24 0x7fa88a9b11b0 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x71b11af)
#25 0x7fa88a97899f (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x717899e)
#26 0x7fa88a9d24a8 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x71d24a7)
#27 0x7fa88a9d25f9 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x71d25f8)
#28 0x7fa88a9e4d0f (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x71e4d0e)
#29 0x7fa883697d02 start_thread
Task trace:
#0 0x7fa8906d86bb (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0xced86ba)
#1 0x7fa88b1128e8 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x79128e7)
Crash keys:
  "gr-context-type" = "None"
  "variations" = "9481ce98-3d47f4f4,70678518-dee66fa8,be338734-dee66fa8,5f9907a9-dee66fa8,8eeccb9a-dee66fa8,2b465683-dee66fa8,52fc7926-dee66fa8,bc9b361d-dee66fa8,a41a7188-dee66fa8,ff71bfdc-dee66fa8,e7cc79d5-dee66fa8,4b935545-3d47f4f4,9a38bae3-3d47f4f4,2d1e43a3-3d47f4f4,386dc267-3d47f4f4,d69d967d-3695c92e,"
  "num-experiments" = "16"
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
  "switch-12" = "--user-data-dir=/home/ulysses/.config/nwjs"
  "switch-11" = "--variations-seed-version"
  "switch-10" = "--field-trial-handle=3,i,9724361002300892385,8021750447135906228"
  "switch-9" = "--shared-files"
  "switch-8" = "--use-angle=swiftshader-webgl"
  "switch-7" = "--use-gl=angle"
  "switch-6" = "--change-stack-guard-on-fork=enable"
  "switch-5" = "--nwapp-path"
  "switch-4" = "--user-data-dir=/home/ulysses/.config/nwjs"
  "switch-3" = "--enable-crash-reporter=,"
  "switch-2" = "--crashpad-handler-pid=1567460"
  "switch-1" = "--no-sandbox"
  "num-switches" = "14"
  "osarch" = "x86_64"
  "pid" = "1567708"
  "ptype" = "gpu-process"

[0304/133038.068620:ERROR:process_memory_range.cc(75)] read out of range
[0304/133038.068644:ERROR:process_memory_range.cc(75)] read out of range
[1567458:1567458:0304/133038.739075:ERROR:gpu_process_host.cc(1011)] GPU process exited unexpectedly: exit_code=133
[1567752:1567759:0304/133038.817512:FATAL:resource_bundle.cc(363)] Check failed: g_shared_instance_ != nullptr. 
#0 0x7fdddb1ef39e (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x71ef39d)
#1 0x7fdddb1495ac (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x71495ab)
#2 0x7fdddb14948d (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x714948c)
#3 0x7fdddb132450 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x713244f)
#4 0x7fdddb1324ae (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x71324ad)
#5 0x7fdddb132213 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x7132212)
#6 0x7fdddc7d005a (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x87d0059)
#7 0x7fdddc7bf036 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x87bf035)
#8 0x7fdddc885c60 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x8885c5f)
#9 0x7fdddc88772a (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x8887729)
#10 0x7fdddc891295 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x8891294)
#11 0x7fdddc89117c (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x889117b)
#12 0x7fdde0f2cdf7 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0xcf2cdf6)
#13 0x7fdde0ef6d84 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0xcef6d83)
#14 0x7fdde0ec9255 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0xcec9254)
#15 0x7fdde0ed7c21 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0xced7c20)
#16 0x7fdde0ed6e96 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0xced6e95)
#17 0x7fddd65d443b (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x25d443a)
#18 0x7fdddb1d75a9 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x71d75a8)
#19 0x7fdddb196edf (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x7196ede)
#20 0x7fdddb1b0985 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x71b0984)
#21 0x7fdddb1b03eb (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x71b03ea)
#22 0x7fdddb1b0e15 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x71b0e14)
#23 0x7fdddb213cec (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x7213ceb)
#24 0x7fdddb1b11b0 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x71b11af)
#25 0x7fdddb17899f (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x717899e)
#26 0x7fdddb1d24a8 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x71d24a7)
#27 0x7fdddb1d25f9 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x71d25f8)
#28 0x7fdddb1e4d0f (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x71e4d0e)
#29 0x7fddd3e97d02 start_thread
Task trace:
#0 0x7fdde0ed86bb (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0xced86ba)
#1 0x7fdddb9128e8 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x79128e7)
Crash keys:
  "variations" = "9481ce98-3d47f4f4,70678518-dee66fa8,be338734-dee66fa8,5f9907a9-dee66fa8,8eeccb9a-dee66fa8,2b465683-dee66fa8,52fc7926-dee66fa8,bc9b361d-dee66fa8,a41a7188-dee66fa8,ff71bfdc-dee66fa8,e7cc79d5-dee66fa8,4b935545-3d47f4f4,9a38bae3-3d47f4f4,2d1e43a3-3d47f4f4,386dc267-3d47f4f4,d69d967d-3695c92e,"
  "num-experiments" = "16"
  "gpu-gl-renderer" = "Disabled"
  "gpu-gl-vendor" = "Disabled"
  "gpu-generation-intel" = "0"
  "gpu_count" = "0"
  "gpu-devid" = "0x0000"
  "gpu-venid" = "0x0000"
  "reentry_guard_tls_slot" = "unused"
  "switch-11" = "--user-data-dir=/home/ulysses/.config/nwjs"
  "switch-10" = "--variations-seed-version"
  "switch-9" = "--field-trial-handle=3,i,9724361002300892385,8021750447135906228"
  "switch-8" = "--shared-files"
  "switch-7" = "--use-gl=disabled"
  "switch-6" = "--change-stack-guard-on-fork=enable"
  "switch-5" = "--nwapp-path"
  "switch-4" = "--user-data-dir=/home/ulysses/.config/nwjs"
  "switch-3" = "--enable-crash-reporter=,"
  "switch-2" = "--crashpad-handler-pid=1567460"
  "switch-1" = "--no-sandbox"
  "num-switches" = "13"
  "osarch" = "x86_64"
  "pid" = "1567752"
  "ptype" = "gpu-process"

[0304/133038.832430:ERROR:process_memory_range.cc(75)] read out of range
[0304/133038.832467:ERROR:process_memory_range.cc(75)] read out of range
[1567458:1567458:0304/133039.155980:ERROR:gpu_process_host.cc(1011)] GPU process exited unexpectedly: exit_code=133
[1567766:1567776:0304/133039.224001:FATAL:resource_bundle.cc(363)] Check failed: g_shared_instance_ != nullptr. 
#0 0x7f94cbbef39e (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x71ef39d)
#1 0x7f94cbb495ac (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x71495ab)
#2 0x7f94cbb4948d (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x714948c)
#3 0x7f94cbb32450 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x713244f)
#4 0x7f94cbb324ae (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x71324ad)
#5 0x7f94cbb32213 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x7132212)
#6 0x7f94cd1d005a (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x87d0059)
#7 0x7f94cd1bf036 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x87bf035)
#8 0x7f94cd285c60 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x8885c5f)
#9 0x7f94cd28772a (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x8887729)
#10 0x7f94cd291295 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x8891294)
#11 0x7f94cd29117c (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x889117b)
#12 0x7f94d192cdf7 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0xcf2cdf6)
#13 0x7f94d18f6d84 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0xcef6d83)
#14 0x7f94d18c9255 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0xcec9254)
#15 0x7f94d18d7c21 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0xced7c20)
#16 0x7f94d18d6e96 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0xced6e95)
#17 0x7f94c6fd443b (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x25d443a)
#18 0x7f94cbbd75a9 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x71d75a8)
#19 0x7f94cbb96edf (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x7196ede)
#20 0x7f94cbbb0985 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x71b0984)
#21 0x7f94cbbb03eb (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x71b03ea)
#22 0x7f94cbbb0e15 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x71b0e14)
#23 0x7f94cbc13cec (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x7213ceb)
#24 0x7f94cbbb11b0 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x71b11af)
#25 0x7f94cbb7899f (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x717899e)
#26 0x7f94cbbd24a8 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x71d24a7)
#27 0x7f94cbbd25f9 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x71d25f8)
#28 0x7f94cbbe4d0f (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x71e4d0e)
#29 0x7f94c4897d02 start_thread
Task trace:
#0 0x7f94d18d86bb (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0xced86ba)
#1 0x7f94cc3128e8 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x79128e7)
Crash keys:
  "variations" = "9481ce98-3d47f4f4,70678518-dee66fa8,be338734-dee66fa8,5f9907a9-dee66fa8,8eeccb9a-dee66fa8,2b465683-dee66fa8,52fc7926-dee66fa8,bc9b361d-dee66fa8,a41a7188-dee66fa8,ff71bfdc-dee66fa8,e7cc79d5-dee66fa8,4b935545-3d47f4f4,9a38bae3-3d47f4f4,2d1e43a3-3d47f4f4,386dc267-3d47f4f4,d69d967d-3695c92e,"
  "num-experiments" = "16"
  "gpu-gl-renderer" = "Disabled"
  "gpu-gl-vendor" = "Disabled"
  "gpu-generation-intel" = "0"
  "gpu_count" = "0"
  "gpu-devid" = "0x0000"
  "gpu-venid" = "0x0000"
  "reentry_guard_tls_slot" = "unused"
  "switch-11" = "--user-data-dir=/home/ulysses/.config/nwjs"
  "switch-10" = "--variations-seed-version"
  "switch-9" = "--field-trial-handle=3,i,9724361002300892385,8021750447135906228"
  "switch-8" = "--shared-files"
  "switch-7" = "--use-gl=disabled"
  "switch-6" = "--change-stack-guard-on-fork=enable"
  "switch-5" = "--nwapp-path"
  "switch-4" = "--user-data-dir=/home/ulysses/.config/nwjs"
  "switch-3" = "--enable-crash-reporter=,"
  "switch-2" = "--crashpad-handler-pid=1567460"
  "switch-1" = "--no-sandbox"
  "num-switches" = "13"
  "osarch" = "x86_64"
  "pid" = "1567766"
  "ptype" = "gpu-process"

[0304/133039.238657:ERROR:process_memory_range.cc(75)] read out of range
[0304/133039.238684:ERROR:process_memory_range.cc(75)] read out of range
[1567458:1567458:0304/133039.566354:ERROR:gpu_process_host.cc(1011)] GPU process exited unexpectedly: exit_code=133
[1567783:1567793:0304/133039.645767:FATAL:resource_bundle.cc(363)] Check failed: g_shared_instance_ != nullptr. 
#0 0x7f0422def39e (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x71ef39d)
#1 0x7f0422d495ac (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x71495ab)
#2 0x7f0422d4948d (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x714948c)
#3 0x7f0422d32450 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x713244f)
#4 0x7f0422d324ae (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x71324ad)
#5 0x7f0422d32213 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x7132212)
#6 0x7f04243d005a (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x87d0059)
#7 0x7f04243bf036 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x87bf035)
#8 0x7f0424485c60 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x8885c5f)
#9 0x7f042448772a (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x8887729)
#10 0x7f0424491295 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x8891294)
#11 0x7f042449117c (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x889117b)
#12 0x7f0428b2cdf7 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0xcf2cdf6)
#13 0x7f0428af6d84 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0xcef6d83)
#14 0x7f0428ac9255 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0xcec9254)
#15 0x7f0428ad7c21 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0xced7c20)
#16 0x7f0428ad6e96 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0xced6e95)
#17 0x7f041e1d443b (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x25d443a)
#18 0x7f0422dd75a9 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x71d75a8)
#19 0x7f0422d96edf (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x7196ede)
#20 0x7f0422db0985 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x71b0984)
#21 0x7f0422db03eb (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x71b03ea)
#22 0x7f0422db0e15 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x71b0e14)
#23 0x7f0422e13cec (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x7213ceb)
#24 0x7f0422db11b0 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x71b11af)
#25 0x7f0422d7899f (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x717899e)
#26 0x7f0422dd24a8 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x71d24a7)
#27 0x7f0422dd25f9 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x71d25f8)
#28 0x7f0422de4d0f (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x71e4d0e)
#29 0x7f041ba97d02 start_thread
Task trace:
#0 0x7f0428ad86bb (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0xced86ba)
#1 0x7f04235128e8 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x79128e7)
Crash keys:
  "variations" = "9481ce98-3d47f4f4,70678518-dee66fa8,be338734-dee66fa8,5f9907a9-dee66fa8,8eeccb9a-dee66fa8,2b465683-dee66fa8,52fc7926-dee66fa8,bc9b361d-dee66fa8,a41a7188-dee66fa8,ff71bfdc-dee66fa8,e7cc79d5-dee66fa8,4b935545-3d47f4f4,9a38bae3-3d47f4f4,2d1e43a3-3d47f4f4,386dc267-3d47f4f4,d69d967d-3695c92e,"
  "num-experiments" = "16"
  "gpu-gl-renderer" = "Disabled"
  "gpu-gl-vendor" = "Disabled"
  "gpu-generation-intel" = "0"
  "gpu_count" = "0"
  "gpu-devid" = "0x0000"
  "gpu-venid" = "0x0000"
  "reentry_guard_tls_slot" = "unused"
  "switch-11" = "--user-data-dir=/home/ulysses/.config/nwjs"
  "switch-10" = "--variations-seed-version"
  "switch-9" = "--field-trial-handle=3,i,9724361002300892385,8021750447135906228"
  "switch-8" = "--shared-files"
  "switch-7" = "--use-gl=disabled"
  "switch-6" = "--change-stack-guard-on-fork=enable"
  "switch-5" = "--nwapp-path"
  "switch-4" = "--user-data-dir=/home/ulysses/.config/nwjs"
  "switch-3" = "--enable-crash-reporter=,"
  "switch-2" = "--crashpad-handler-pid=1567460"
  "switch-1" = "--no-sandbox"
  "num-switches" = "13"
  "osarch" = "x86_64"
  "pid" = "1567783"
  "ptype" = "gpu-process"

[0304/133039.660518:ERROR:process_memory_range.cc(75)] read out of range
[0304/133039.660552:ERROR:process_memory_range.cc(75)] read out of range
[1567458:1567458:0304/133039.975448:ERROR:gpu_process_host.cc(1011)] GPU process exited unexpectedly: exit_code=133
[1567458:1567458:0304/133039.975474:FATAL:gpu_data_manager_impl_private.cc(454)] GPU process isn't usable. Goodbye.
#0 0x7f00a13ef39e (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x71ef39d)
#1 0x7f00a13495ac (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x71495ab)
#2 0x7f00a134a0d9 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x714a0d8)
#3 0x7f009f1e3677 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x4fe3676)
#4 0x7f009f1e0741 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x4fe0740)
#5 0x7f009f1df29b (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x4fdf29a)
#6 0x7f009f1eb529 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x4feb528)
#7 0x7f009f1ecb27 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x4fecb26)
#8 0x7f009efe1048 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x4de1047)
#9 0x7f00a1feb5b3 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x7deb5b2)
#10 0x7f00a1af9095 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x78f9094)
#11 0x7f00a1fef74c (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x7def74b)
#12 0x7f00a1ff0c9d (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x7df0c9c)
#13 0x7f00a1af3eee (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x78f3eed)
#14 0x7f00a1af48b3 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x78f48b2)
#15 0x7f009d281cb9 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x3081cb8)
#16 0x7f009c9cf393 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x27cf392)
#17 0x7f00a1b1270a (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x7912709)
#18 0x7f00a1b12a75 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x7912a74)
#19 0x7f00a1396edf (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x7196ede)
#20 0x7f00a13b0985 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x71b0984)
#21 0x7f00a13b03eb (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x71b03ea)
#22 0x7f00a13b0e15 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x71b0e14)
#23 0x7f00a14143b1 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x72143b0)
#24 0x7f0099f12571 g_main_context_dispatch_unlocked
#25 0x6a331f89da6fb900 <unknown>
#26 0x7f00a1413c5b (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x7213c5a)
#27 0x7f00a13b11b0 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x71b11af)
#28 0x7f00a137899f (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x717899e)
#29 0x7f009effcbea (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x4dfcbe9)
#30 0x7f009effe7e2 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x4dfe7e1)
#31 0x7f009effa458 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x4dfa457)
#32 0x7f00a084b8ed (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x664b8ec)
#33 0x7f00a084cf36 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x664cf35)
#34 0x7f00a084cd2a (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x664cd29)
#35 0x7f00a084a421 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x664a420)
#36 0x7f00a084aa47 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x664aa46)
#37 0x7f009c7ce2e6 ChromeMain
#38 0x7f009a03127e __libc_start_call_main
Task trace:
#0 0x7f00a1b128e8 (/nix/store/1r5rqjfq7n54nxhj94fqz0pqvv15cgmc-nwjs-0.90.0/share/nwjs/lib/libnw.so+0x79128e7)
Crash keys:
  "total-discardable-memory-allocated" = "4194304"
  "gpu-gl-renderer" = "Disabled"
  "gpu-gl-vendor" = "Disabled"
  "gpu-generation-intel" = "0"
  "gpu_count" = "0"
  "gpu-devid" = "0x0000"
  "gpu-venid" = "0x0000"
  "num-extensions" = "0"
  "switch-3" = "--no-zygote"
  "switch-2" = "--no-sandbox"
  "reentry_guard_tls_slot" = "unused"
  "variations" = "9481ce98-3d47f4f4,70678518-dee66fa8,be338734-dee66fa8,5f9907a9-dee66fa8,8eeccb9a-dee66fa8,2b465683-dee66fa8,52fc7926-dee66fa8,bc9b361d-dee66fa8,a41a7188-dee66fa8,ff71bfdc-dee66fa8,e7cc79d5-dee66fa8,4b935545-3d47f4f4,9a38bae3-3d47f4f4,2d1e43a3-3d47f4f4,386dc267-3d47f4f4,d69d967d-3695c92e,"
  "num-experiments" = "16"
  "switch-1" = "--user-data-dir=/home/ulysses/.config/nwjs"
  "num-switches" = "5"
  "osarch" = "x86_64"
  "pid" = "1567458"
  "ptype" = "browser"

[0304/133039.992844:ERROR:elf_dynamic_array_reader.h(64)] tag not found
[0304/133039.993455:ERROR:elf_dynamic_array_reader.h(64)] tag not found
[0304/133039.993476:ERROR:process_memory_range.cc(75)] read out of range
[0304/133039.993493:ERROR:process_memory_range.cc(75)] read out of range
[1]    1567458 trace trap (core dumped)  nw
```
### Additional context

Using legacy NVIDIA 535 driver. Using X11.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.80, NixOS, 24.11 (Vicuna), 24.11.715057.5ef6c4259808`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos-24.11, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers

@emmanuelrosa @MikaelFangel

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/387111
