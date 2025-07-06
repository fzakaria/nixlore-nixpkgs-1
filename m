From: "valpackett" <valpackett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: Add support for library forwarding
Date: Sun, 06 Jul 2025 08:20:33 +0000
Message-ID: <413255.c3041186989@nixpkgs.nixlore.dev>
In-Reply-To: <413255@nixpkgs.nixlore.dev>
References: <413255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413255#issuecomment-3041186989
X-GitHub-Login: valpackett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently testing on non-NixOS (postmarketOS), with a flake that generates a dev shell, I want it to just use Mesa from nixpkgs:
```nix
      devShells.aarch64-linux.default =
        armpkgs.mkShell { packages = [ armpkgs.fex armpkgs.mesa pkgs.vulkan-tools ]; };
```
Qt's X11 backend doesn't like freedreno(?)
```
❯ FEXConfig
Warning: Ignoring XDG_SESSION_TYPE=wayland on Gnome. Use QT_QPA_PLATFORM=wayland to run on Wayland anyway.

(process:2017432): Gtk-WARNING **: 03:24:45.559: Locale not supported by C library.
	Using the fallback 'C' locale.
Opening /home/val/.config/.fex-emu/Config.json
qt.glx: qglx_findConfig: Failed to finding matching FBConfig for QSurfaceFormat(version 2.0, options QFlags<QSurfaceFormat::FormatOption>(), depthBufferSize -1, redBufferSize 1, greenBufferSize 1, blueBufferSize 1, alphaBufferSize -1, stencilBufferSize -1, samples -1, swapBehavior QSurfaceFormat::SingleBuffer, swapInterval 1, colorSpace QSurfaceFormat::DefaultColorSpace, profile  QSurfaceFormat::NoProfile)
qt.glx: qglx_findConfig: Failed to finding matching FBConfig for QSurfaceFormat(version 2.0, options QFlags<QSurfaceFormat::FormatOption>(), depthBufferSize -1, redBufferSize 1, greenBufferSize 1, blueBufferSize 1, alphaBufferSize -1, stencilBufferSize -1, samples -1, swapBehavior QSurfaceFormat::SingleBuffer, swapInterval 1, colorSpace QSurfaceFormat::DefaultColorSpace, profile  QSurfaceFormat::NoProfile)
qt.glx: qglx_findConfig: Failed to finding matching FBConfig for QSurfaceFormat(version 2.0, options QFlags<QSurfaceFormat::FormatOption>(), depthBufferSize -1, redBufferSize 1, greenBufferSize 1, blueBufferSize 1, alphaBufferSize -1, stencilBufferSize -1, samples -1, swapBehavior QSurfaceFormat::SingleBuffer, swapInterval 1, colorSpace QSurfaceFormat::DefaultColorSpace, profile  QSurfaceFormat::NoProfile)
Could not initialize GLX
fish: Job 1, 'FEXConfig' terminated by signal SIGABRT (Abort)

❯ QT_QPA_PLATFORM=wayland FEXConfig
Warning: Ignoring XDG_SESSION_TYPE=wayland on Gnome. Use QT_QPA_PLATFORM=wayland to run on Wayland anyway.
qt.qpa.plugin: Could not find the Qt platform plugin "wayland" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: eglfs, linuxfb, minimal, minimalegl, offscreen, vnc, xcb
```
So I've also had to add `armpkgs.libsForQt5.qt5.qtwayland`.

Then in FEXConfig I ticked logging + host libraries (drm, Vulkan, WaylandClient, GL) and saved the config.
```
❯ file (which vulkaninfo)
/nix/store/pm6i90ajmz3xc6d1aiynr3z9xf8a89fi-vulkan-tools-1.4.313.0/bin/vulkaninfo: ELF 64-bit LSB executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /nix/store/cg9s562sa33k78m63njfn1rw47dp9z0i-glibc-2.40-66/lib/ld-linux-x86-64.so.2, for GNU/Linux 3.10.0, not stripped
❯ FEXInterpreter (which vulkaninfo)
ERROR: [Loader Message] Code 0 : /nix/store/bpsn4p46ga7pfmprmbicmvl7j00xdsjd-mesa-25.1.3/lib/libvulkan_asahi.so: cannot open shared object file: No such file or directory
ERROR: [Loader Message] Code 0 : loader_icd_scan: Failed loading library associated with ICD JSON /nix/store/bpsn4p46ga7pfmprmbicmvl7j00xdsjd-mesa-25.1.3/lib/libvulkan_asahi.so. Ignoring this JSON
ERROR: [Loader Message] Code 0 : /nix/store/bpsn4p46ga7pfmprmbicmvl7j00xdsjd-mesa-25.1.3/lib/libvulkan_broadcom.so: cannot open shared object file: No such file or directory
ERROR: [Loader Message] Code 0 : loader_icd_scan: Failed loading library associated with ICD JSON /nix/store/bpsn4p46ga7pfmprmbicmvl7j00xdsjd-mesa-25.1.3/lib/libvulkan_broadcom.so. Ignoring this JSON
[…]
ERROR: [Loader Message] Code 0 : vkCreateInstance: Found no drivers!
Cannot create Vulkan instance.
❯ file /nix/store/bpsn4p46ga7pfmprmbicmvl7j00xdsjd-mesa-25.1.3/lib/libvulkan_freedreno.so
/nix/store/bpsn4p46ga7pfmprmbicmvl7j00xdsjd-mesa-25.1.3/lib/libvulkan_freedreno.so: ELF 64-bit LSB shared object, ARM aarch64, version 1 (SYSV), dynamically linked, BuildID[sha1]=64ebb13d42c0577bad0610d4e9d38e54566f8185, not stripped
```
Somehow the config is ignored, there's no logging nor are thunks used..?! Looking at strace, config is read, thunk libs are checked.. but x86-64 libvulkan is indeed loaded without replacement:
```
openat(AT_FDCWD, "/home/val/.config/.fex-emu/AppConfig/vulkaninfo.json", O_RDONLY) = -1 ENOENT (No such file or directory)
faccessat(AT_FDCWD, "/nix/store/8wijrw312xlplqgysfj056c56bcczyf8-fex-2506/share/fex-emu/GuestThunks//libdrm-guest.so", F_OK) = 0
faccessat(AT_FDCWD, "/nix/store/8wijrw312xlplqgysfj056c56bcczyf8-fex-2506/share/fex-emu/GuestThunks//libvulkan-guest.so", F_OK) = 0
faccessat(AT_FDCWD, "/nix/store/8wijrw312xlplqgysfj056c56bcczyf8-fex-2506/share/fex-emu/GuestThunks//libwayland-client-guest.so", F_OK) = 0
faccessat(AT_FDCWD, "/nix/store/8wijrw312xlplqgysfj056c56bcczyf8-fex-2506/share/fex-emu/GuestThunks//libGL-guest.so", F_OK) = 0
[...]
openat(AT_FDCWD, "/nix/store/nszik1q8ffmvsqk54kbc75dwyxwvi2nm-vulkan-loader-1.4.313.0/lib/libvulkan.so.1", O_RDONLY|O_CLOEXEC) = 5
```
Adding the explicit path in a `~/.config/.fex-emu/ThunksDB.json`
```json
{
  "DB": {
    "Vulkan": {
      "Library": "libvulkan-guest.so",
      "Overlay": [
        "/nix/store/nszik1q8ffmvsqk54kbc75dwyxwvi2nm-vulkan-loader-1.4.313.0/lib/libvulkan.so",
        "/nix/store/nszik1q8ffmvsqk54kbc75dwyxwvi2nm-vulkan-loader-1.4.313.0/lib/libvulkan.so.1",
        "/nix/store/nszik1q8ffmvsqk54kbc75dwyxwvi2nm-vulkan-loader-1.4.313.0/lib/libvulkan.so.1.4.313",
        "@PREFIX_LIB@/libvulkan.so",
        "@PREFIX_LIB@/libvulkan.so.1",
        "@HOME@/.local/share/Steam/ubuntu12_32/steam-runtime/pinned_libs_64/libvulkan.so.1"
      ]
    }
  }
}
```
makes it attempt the replacement…

and crash :(
```
❯ FEXInterpreter (which vulkaninfo)
[DEBUG] LoadLib: libvulkan -> /nix/store/8wijrw312xlplqgysfj056c56bcczyf8-fex-2506/lib/fex-emu/HostThunks//libvulkan-host.so
[ERROR] LoadLib: Failed to initialize thunk library libvulkan. Check if the corresponding host library is installed or disable thunking of this library.
fish: Job 1, 'FEXInterpreter (which vulkaninf…' terminated by signal SIGILL (Illegal instruction)
❯ lldb (which FEXInterpreter) -- (which vulkaninfo)
(lldb) r
Process 2022991 launched: '/nix/store/8wijrw312xlplqgysfj056c56bcczyf8-fex-2506/bin/FEXInterpreter' (aarch64)
[DEBUG] LoadLib: libvulkan -> /nix/store/8wijrw312xlplqgysfj056c56bcczyf8-fex-2506/lib/fex-emu/HostThunks//libvulkan-host.so
[ERROR] LoadLib: Failed to initialize thunk library libvulkan. Check if the corresponding host library is installed or disable thunking of this library.
Process 2022991 stopped
* thread #1, name = 'FEXInterpreter', stop reason = signal SIGILL: illegal opcode
    frame #0: 0x0000aaaaaae1c0ec FEXInterpreter`___lldb_unnamed_symbol6557
FEXInterpreter`___lldb_unnamed_symbol6557:
->  0xaaaaaae1c0ec <+0>: hlt    #0x1

FEXInterpreter`LogMan::Throw::InstallHandler:
    0xaaaaaae1c0f0 <+0>: ret    

FEXInterpreter`LogMan::Throw::UnInstallHandler:
    0xaaaaaae1c0f4 <+0>: ret    

FEXInterpreter`LogMan::Msg::InstallHandler:
    0xaaaaaae1c0f8 <+0>: adrp   x8, 1311
(lldb) bt
* thread #1, name = 'FEXInterpreter', stop reason = signal SIGILL: illegal opcode
  * frame #0: 0x0000aaaaaae1c0ec FEXInterpreter`___lldb_unnamed_symbol6557
    frame #1: 0x0000aaaaaacc0e24 FEXInterpreter`FEX::HLE::ThunkHandler_impl::LoadLib(std::basic_string_view<char, std::char_traits<char>>) + 3368
```
(same with libwayland-client first if I also add that)

…wait, does the thunk even have a way to find the Nix aarch64 libs?
```
❯ ldd /nix/store/8wijrw312xlplqgysfj056c56bcczyf8-fex-2506/lib/fex-emu/HostThunks//libwayland-client-host.so
	linux-vdso.so.1 (0x0000fffff7ffe000)
	libdl.so.2 => /nix/store/7kpxf47mzykkdn39lcnhj9z9ngpihamf-glibc-2.40-66/lib/libdl.so.2 (0x0000fffff7f40000)
	libstdc++.so.6 => /nix/store/gd2iijcd4yaglkmkz3csbbvg81nd3k7x-gcc-14.2.1.20250322-lib/lib/libstdc++.so.6 (0x0000fffff7cd0000)
	libm.so.6 => /nix/store/7kpxf47mzykkdn39lcnhj9z9ngpihamf-glibc-2.40-66/lib/libm.so.6 (0x0000fffff7c20000)
	libgcc_s.so.1 => /nix/store/gd2iijcd4yaglkmkz3csbbvg81nd3k7x-gcc-14.2.1.20250322-lib/lib/libgcc_s.so.1 (0x0000fffff7be0000)
	libc.so.6 => /nix/store/7kpxf47mzykkdn39lcnhj9z9ngpihamf-glibc-2.40-66/lib/libc.so.6 (0x0000fffff7a00000)
	/nix/store/7kpxf47mzykkdn39lcnhj9z9ngpihamf-glibc-2.40-66/lib/ld-linux-aarch64.so.1 (0x0000fffff7fb0000)
❯ patchelf --print-rpath /nix/store/8wijrw312xlplqgysfj056c56bcczyf8-fex-2506/lib/fex-emu/HostThunks//libwayland-client-host.so
/nix/store/7kpxf47mzykkdn39lcnhj9z9ngpihamf-glibc-2.40-66/lib:/nix/store/gd2iijcd4yaglkmkz3csbbvg81nd3k7x-gcc-14.2.1.20250322-lib/lib
❯ strings /nix/store/8wijrw312xlplqgysfj056c56bcczyf8-fex-2506/lib/fex-emu/HostThunks//libwayland-client-host.so | rg nix
/nix/store/7kpxf47mzykkdn39lcnhj9z9ngpihamf-glibc-2.40-66/lib:/nix/store/gd2iijcd4yaglkmkz3csbbvg81nd3k7x-gcc-14.2.1.20250322-lib/lib
```
uuuhh.. ~~maybe on NixOS somehow? (0.o)~~ **oh, this is the `dlopen` issue discussed above**. My first thought was to run some cursed commands to mess directly with the nix store to add the rpaths :D
```
❯ doas patchelf --add-rpath /nix/store/f7gkj7w3yryys36dldvixff26sy44y69-wayland-1.23.1/lib/ /nix/store/8wijrw312xlplqgysfj056c56bcczyf8-fex-2506/lib/fex-emu/HostThunks//libwayland-client-host.so
❯  doas patchelf --add-rpath /nix/store/pxkv9p2rf4phqckl6iaq4ni6myi4b2w7-vulkan-loader-1.4.313.0/lib /nix/store/8wijrw312xlplqgysfj056c56bcczyf8-fex-2506/lib/fex-emu/HostThunks//libvulkan-host.so
❯ lldb (which FEXInterpreter) -- (which vulkaninfo)
(lldb) r
Process 2025631 launched: '/nix/store/8wijrw312xlplqgysfj056c56bcczyf8-fex-2506/bin/FEXInterpreter' (aarch64)
[DEBUG] LoadLib: libwayland-client -> /nix/store/8wijrw312xlplqgysfj056c56bcczyf8-fex-2506/lib/fex-emu/HostThunks//libwayland-client-host.so
[DEBUG] Loaded 41 syms
[DEBUG] LoadLib: libvulkan -> /nix/store/8wijrw312xlplqgysfj056c56bcczyf8-fex-2506/lib/fex-emu/HostThunks//libvulkan-host.so
[DEBUG] Loaded 1357 syms
[DEBUG] Thunks: Adding host trampoline for guest function 0x7ffff7d85660 via unpacker 0x7ffff7697ab0
[…]
[DEBUG] Thunks: Adding guest trampoline from address 0x7ffff7505200 to guest function 0x7ffff7698090
Process 2025631 stopped
* thread #1, name = 'FEXInterpreter', stop reason = signal SIGSEGV: address not mapped to object (fault address=0x0)
    frame #0: 0x0000000000000000
error: memory read failed for 0x0
(lldb) bt
* thread #1, name = 'FEXInterpreter', stop reason = signal SIGSEGV: address not mapped to object (fault address=0x0)
  * frame #0: 0x0000000000000000
    frame #1: 0x00007ffff75e58cc libvulkan-host.so`X11Manager::GuestToHostDisplay(_XDisplay*) + 668
    frame #2: 0x00007ffff75edc7c libvulkan-host.so`void GuestWrapperForHostFunction<VkResult (VkInstance_T*, VkXlibSurfaceCreateInfoKHR const*, VkAllocationCallbacks const*, unsigned long*), VkInstance_T*, VkXlibSurfaceCreateInfoKHR const*, VkAllocationCallbacks const*, unsigned long*>::Call<ParameterAnnotations{}, ParameterAnnotations{false, true}, ParameterAnnotations{}, ParameterAnnotations{false, true}, ParameterAnnotations{}>(void*) + 112
    frame #3: 0x0000aaab6bee33a8
```
hm. X11 is busted (not good for Steam…) but let's see:
```
❯ set -e DISPLAY
❯ FEXInterpreter (which vulkaninfo)
[DEBUG] LoadLib: libwayland-client -> /nix/store/8wijrw312xlplqgysfj056c56bcczyf8-fex-2506/lib/fex-emu/HostThunks//libwayland-client-host.so
[DEBUG] Loaded 41 syms
[DEBUG] LoadLib: libvulkan -> /nix/store/8wijrw312xlplqgysfj056c56bcczyf8-fex-2506/lib/fex-emu/HostThunks//libvulkan-host.so
[DEBUG] Loaded 1357 syms
[…]
GPU0:
VkPhysicalDeviceProperties:
---------------------------
	apiVersion        = 1.4.311 (4210999)
	driverVersion     = 25.1.3 (104861699)
	vendorID          = 0x5143
	deviceID          = 0x43050c01
	deviceType        = PHYSICAL_DEVICE_TYPE_INTEGRATED_GPU
	deviceName        = Adreno X1-85
[…]
fish: Job 1, 'FEXInterpreter (which vulkaninf…' terminated by signal SIGSEGV (Address boundary error)
```
Success! \o/ (Still crashes after listing all the info)

vkcube next?
```
❯ FEXInterpreter (which vkcube) --wsi wayland
vkEnumerateInstanceExtensionProperties failed to find the VK_KHR_surface instance extension.

This indicates that no compatible Vulkan installable client driver (ICD) is present or that the system is not configured to present to the screen.
```
Oops, let's add `/nix/store/…/lib/libvulkan.so` (without `.1`) to the ThunksDB..
```
❯ FEXInterpreter (which vkcube) --wsi wayland
Unable to find the Vulkan runtime on the system.
❯ strace FEXInterpreter (which vkcube) --wsi wayland
[…]
openat2(AT_FDCWD, "/nix/store/8wijrw312xlplqgysfj056c56bcczyf8-fex-2506/share/fex-emu/GuestThunks//libvulkan-guest.so", {flags=O_RDONLY|O_CLOEXEC, resolve=0}, 24) = 6
readlinkat(AT_FDCWD, "/proc/self/fd/6", "/nix/store/8wijrw312xlplqgysfj05"..., 4096) = 97
read(6, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
fstat(6, {st_mode=S_IFREG|0555, st_size=501280, ...}) = 0
mmap(NULL, 294280, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 6, 0) = 0x7ffff7b7f000
fstat(6, {st_mode=S_IFREG|0555, st_size=501280, ...}) = 0
readlinkat(AT_FDCWD, "/proc/self/fd/6", "/nix/store/8wijrw312xlplqgysfj05"..., 4096) = 97
mmap(0x7ffff7ba5000, 131072, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 6, 0x25000) = 0x7ffff7ba5000
fstat(6, {st_mode=S_IFREG|0555, st_size=501280, ...}) = 0
readlinkat(AT_FDCWD, "/proc/self/fd/6", "/nix/store/8wijrw312xlplqgysfj05"..., 4096) = 97
mmap(0x7ffff7bc5000, 4096, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 6, 0x44000) = 0x7ffff7bc5000
fstat(6, {st_mode=S_IFREG|0555, st_size=501280, ...}) = 0
readlinkat(AT_FDCWD, "/proc/self/fd/6", "/nix/store/8wijrw312xlplqgysfj05"..., 4096) = 97
mmap(0x7ffff7bc6000, 4096, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 6, 0x44000) = 0x7ffff7bc6000
fstat(6, {st_mode=S_IFREG|0555, st_size=501280, ...}) = 0
readlinkat(AT_FDCWD, "/proc/self/fd/6", "/nix/store/8wijrw312xlplqgysfj05"..., 4096) = 97
close(6)                                = 0
munmap(0x7ffff7b7f000, 294280)          = 0
fstat(1, {st_mode=S_IFCHR|0600, st_rdev=makedev(0x88, 0x4), ...}) = 0
write(1, "Unable to find the Vulkan runtim"..., 49Unable to find the Vulkan runtime on the system.
) = 49
```
wat??? Hm, let's try something else-
```
❯ FEXInterpreter (which vkquake)
/nix/store/xirk3k08dm9ikwg20y2in7nwx27664x1-vkquake-1.32.2/bin/vkquake: symbol lookup error: /nix/store/nszik1q8ffmvsqk54kbc75dwyxwvi2nm-vulkan-loader-1.4.313.0/lib/libvulkan.so.1: undefined symbol: __gxx_personality_v0
```
Lovely.
```
❯ FEXInterpreter (which gzdoom)
/nix/store/gknkk8wdjdnc9h39qn6jmpng4caqw3fm-gzdoom-4.14.2/share/games/doom/gzdoom: symbol lookup error: /nix/store/42dlyn8qbxdp55gxd35xymik0nhy0hdw-gtk+3-3.24.49/lib/libgdk-3.so.0: undefined symbol: wl_data_device_interface
```
Missing the newest changes I see. And without host libwayland?
```
❯ FEXInterpreter (which gzdoom)
GZDoom g4.14.2 -  - SDL version
Compiled on Jan  1 1980

[INFO] CLONE_CLEAR_SIGHAND passed to clone3. Returning EINVAL.
[INFO] clone: Unsupported flags w/o CLONE_THREAD (Shared Resources), 4100
OS: postmarketOS edge, Linux 6.11.0 on x86_64
GZDoom version g4.14.2
[DEBUG] LoadLib: libvulkan -> /nix/store/8wijrw312xlplqgysfj056c56bcczyf8-fex-2506/lib/fex-emu/HostThunks//libvulkan-host.so
[…]
[DEBUG] Thunks: Adding guest trampoline from address 0x7fffe1060980 to guest function 0x7ffff0137290


*** Fatal Error ***
Illegal opcode (signal 4)
Address: 0x7ffff54b9690

Generating gzdoom-crash.log and killing process 2033240, please wait... [INFO] CLONE_CLEAR_SIGHAND passed to clone3. Returning EINVAL.
[INFO] clone: Unsupported flags w/o CLONE_THREAD (Shared Resources), 4100
[INFO] CLONE_CLEAR_SIGHAND passed to clone3. Returning EINVAL.
[INFO] clone: Unsupported flags w/o CLONE_THREAD (Shared Resources), 4100
sh: gdb: not found
```
…actually, vkmark with X11 backend works!

![Screenshot From 2025-07-06 05-38-05-min](https://github.com/user-attachments/assets/96796834-ccfb-490e-90b4-378ab7e45f1e)

---

So, it seems like FHS wrapping might not be necessary, if you make sure the `HostThunks` have matching host libraries in RPATH (e.g. `libvulkan-host.so` → `/nix/store/<the aarch64 one here>-vulkan-loader-1.4.…/lib`) these host libraries do get loaded! But also `ThunksDB.json` must point to full *x86* paths in the nix store, or the `@PREFIX_LIB@` runtime expansion must be changed to accept nix paths.
