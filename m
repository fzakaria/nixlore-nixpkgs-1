From: "joshprk" <joshprk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nvidia-x11-565.77-6.13
Date: Sun, 26 Jan 2025 01:49:29 +0000
Message-ID: <376863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376863
X-GitHub-Login: joshprk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

master (commit d4355c7)

### Steps to reproduce

While #375838, #376846, and #375838 have fixed 565.77 on 6.13 for the open drivers, the closed drivers still have problems with fbdev similar to #376846, which causes crashes on Wayland.

**Steps to reproduce:**
```
{config, ...}: {
  hardware.graphics = {
    enable = true;
  };

  services.xserver.videoDrivers = ["nvidia"];
  hardware.nvidia = {
    modesetting.enable = true;
    powerManagement.enable = true;
    open = false;
    nvidiaSettings = false;

    package = config.boot.kernelPackages.nvidiaPackages.latest;
  };
}
```
No error logs appear for the build, but I can provide a Hyprland crash report.

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output
```console
--------------------------------------------
   Hyprland Crash Report
--------------------------------------------
Sorry, didn't mean to...

Hyprland received signal 6(ABRT)
Version: 0bd541f2fd902dbfa04c3ea2ccf679395e316887
Tag: v0.46.2
Date: 2024-12-19
Flags:

System info:
	System name: Linux
	Node name: PC
	Release: 6.13.0
	Version: #1-NixOS SMP PREEMPT_DYNAMIC Sun Jan 19 23:51:45 UTC 2025

GPU:
	01:00.0 VGA compatible controller [0300]: NVIDIA Corporation GA102 [GeForce RTX 3080] [10de:2206] (rev a1) (prog-if 00 [VGA controller])
0d:00.0 VGA compatible controller [0300]: Advanced Micro Devices, Inc. [AMD/ATI] Raphael [1002:164e] (rev c7) (prog-if 00 [VGA controller])


os-release:
	ANSI_COLOR="0;38;2;126;186;228"
	BUG_REPORT_URL="https://github.com/NixOS/nixpkgs/issues"
	BUILD_ID="25.05.20250125.c658015"
	CPE_NAME="cpe:/o:nixos:nixos:25.05"
	DEFAULT_HOSTNAME=nixos
	DOCUMENTATION_URL="https://nixos.org/learn.html"
	HOME_URL="https://nixos.org/"
	ID=nixos
	ID_LIKE=""
	IMAGE_ID=""
	IMAGE_VERSION=""
	LOGO="nix-snowflake"
	NAME=NixOS
	PRETTY_NAME="NixOS 25.05 (Warbler)"
	SUPPORT_URL="https://nixos.org/community.html"
	VARIANT=""
	VARIANT_ID=""
	VENDOR_NAME=NixOS
	VENDOR_URL="https://nixos.org/"
	VERSION="25.05 (Warbler)"
	VERSION_CODENAME=warbler
	VERSION_ID="25.05"
Backtrace:
	# | /etc/profiles/per-user/joshua/bin/Hyprland(_Z12getBacktracev+0x46) [0x68fbd6]
		getBacktrace()
		??:?
	#1 | /etc/profiles/per-user/joshua/bin/Hyprland(_ZN14NCrashReporter18createAndSaveCrashEi+0xbdd) [0x5bcfed]
		NCrashReporter::createAndSaveCrash(int)
		??:?
	#2 | /etc/profiles/per-user/joshua/bin/Hyprland(_Z25handleUnrecoverableSignali+0x5f) [0x51d88f]
		handleUnrecoverableSignal(int)
		??:?
	#3 | /nix/store/h7zcxabfxa7v5xdna45y2hplj31ncf8a-glibc-2.40-36/lib/libc.so.6(+0x40a70) [0x7facec840a70]
		??
		??:0
	#4 | /nix/store/h7zcxabfxa7v5xdna45y2hplj31ncf8a-glibc-2.40-36/lib/libc.so.6(+0x988ec) [0x7facec8988ec]
		??
		??:0
	#5 | /nix/store/h7zcxabfxa7v5xdna45y2hplj31ncf8a-glibc-2.40-36/lib/libc.so.6(gsignal+0x16) [0x7facec8409c6]
		??
		??:0
	#6 | /nix/store/h7zcxabfxa7v5xdna45y2hplj31ncf8a-glibc-2.40-36/lib/libc.so.6(abort+0xd7) [0x7facec828938]
		??
		??:0
	#7 | /nix/store/ympvl87gx4f4pj66a3533g7zwp83bmhi-gcc-14-20241116-lib/lib/libstdc++.so.6(+0xadc3d) [0x7faceccadc3d]
		??
		??:0
	#8 | /nix/store/ympvl87gx4f4pj66a3533g7zwp83bmhi-gcc-14-20241116-lib/lib/libstdc++.so.6(+0xbf20a) [0x7faceccbf20a]
		??
		??:0
	#9 | /nix/store/ympvl87gx4f4pj66a3533g7zwp83bmhi-gcc-14-20241116-lib/lib/libstdc++.so.6(_ZSt10unexpectedv+0) [0x7faceccad7e9]
		??
		??:0
	#1 | /nix/store/ympvl87gx4f4pj66a3533g7zwp83bmhi-gcc-14-20241116-lib/lib/libstdc++.so.6(+0xbf487) [0x7faceccbf487]
		??
		??:0
	#11 | /nix/store/ympvl87gx4f4pj66a3533g7zwp83bmhi-gcc-14-20241116-lib/lib/libstdc++.so.6(_ZSt24__throw_out_of_range_fmtPKcz+0x101) [0x7faceccb05b6]
		??
		??:0
	#12 | /nix/store/5rvzhmgycq9q7xwgrd8rnz3zh4ji1134-aquamarine-0.5.1/lib/libaquamarine.so.4(+0x5e5d8) [0x7faced9665d8]
		??
		??:0
	#13 | /etc/profiles/per-user/joshua/bin/Hyprland(_ZN13CHyprRenderer11beginRenderEN9Hyprutils6Memory14CSharedPointerI8CMonitorEERNS0_4Math7CRegionE11eRenderModeNS2_I9IHLBufferEEP12CFramebufferb+0x2b0) [0x9a4040]
		CHyprRenderer::beginRender(Hyprutils::Memory::CSharedPointer<CMonitor>, Hyprutils::Math::CRegion&, eRenderMode, Hyprutils::Memory::CSharedPointer<IHLBuffer>, CFramebuffer*, bool)
		??:?
	#14 | /etc/profiles/per-user/joshua/bin/Hyprland(_ZN13CHyprRenderer13renderMonitorEN9Hyprutils6Memory14CSharedPointerI8CMonitorEE+0xddd) [0x9a521d]
		CHyprRenderer::renderMonitor(Hyprutils::Memory::CSharedPointer<CMonitor>)
		??:?
	#15 | /etc/profiles/per-user/joshua/bin/Hyprland(_ZN8CMonitor14onMonitorFrameEv+0x42e) [0x69fd5e]
		CMonitor::onMonitorFrame()
		??:?
	#16 | /etc/profiles/per-user/joshua/bin/Hyprland(_ZN11CCompositor12onNewMonitorEN9Hyprutils6Memory14CSharedPointerIN10Aquamarine7IOutputEEE+0x51a) [0x53842a]
		CCompositor::onNewMonitor(Hyprutils::Memory::CSharedPointer<Aquamarine::IOutput>)
		??:?
	#17 | /etc/profiles/per-user/joshua/bin/Hyprland(_ZN11CCompositor10initServerENSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEi+0x8c0) [0x539a70]
		CCompositor::initServer(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, int)
		??:?
	#18 | /etc/profiles/per-user/joshua/bin/Hyprland(main+0xcb5) [0x6ea7e5]
		main
		??:?
	#19 | /nix/store/h7zcxabfxa7v5xdna45y2hplj31ncf8a-glibc-2.40-36/lib/libc.so.6(+0x2a1fc) [0x7facec82a1fc]
		??
		??:0
	#2 | /nix/store/h7zcxabfxa7v5xdna45y2hplj31ncf8a-glibc-2.40-36/lib/libc.so.6(__libc_start_main+0x89) [0x7facec82a2b9]
		??
		??:0
	#21 | /etc/profiles/per-user/joshua/bin/Hyprland(_start+0x25) [0x4dd265]
		_start
		??:?


Log tail:
[LOG] Monitor Unknown-1: Applying highest mode 1024x768@59.999001.
[ERR] [AQ] GBM: Failed to allocate a GBM buffer: format XR30 isn't supported by primary backend
[ERR] [AQ] Couldn't allocate a gbm buffer with size [Vector2D: x: 1024, y: 768] and format XR30
[ERR] [AQ] Swapchain: Failed acquiring a buffer
[ERR] output Unknown-1 failed basic test on format DRM_FORMAT_XRGB2101010
[ERR] [AQ] GBM: Failed to allocate a GBM buffer: format XB30 isn't supported by primary backend
[ERR] [AQ] Couldn't allocate a gbm buffer with size [Vector2D: x: 1024, y: 768] and format XB30
[ERR] [AQ] Swapchain: Failed acquiring a buffer
[ERR] output Unknown-1 failed basic test on format DRM_FORMAT_XBGR2101010
[LOG] output Unknown-1 succeeded basic test on format DRM_FORMAT_XRGB8888
[LOG] [AQ] drm: Modesetting Unknown-1 with 1024x768@60.00Hz
[LOG] Monitor Unknown-1 -> destroyed all render data
[LOG] arrangeMonitors: 1 to arrange
[LOG] arrangeMonitors: Unknown-1 auto [-1, -1]
[LOG] arrangeMonitors: Unknown-1 xwayland [0, 0]
[LOG] [CXDGOutputProtocol] updating all xdg_output heads
[LOG] Monitor Unknown-1 data dump: res 1024x768@60.00Hz, scale 1.00, transform 0, pos 0x0, 10b 0
[LOG] [CXDGOutputProtocol] updating all xdg_output heads
[hc] loadThemeStyle: loading for size 24
[hc] getShapesC: found 1 images for left_ptr
[LOG] Added new monitor with name Unknown-1 at [0, 0] with size [1024, 768], pointer 7656930
[LOG] New monitor: WORKSPACEID 1, exists: 0
[LOG] [hookSystem] New hook event registered: createWorkspace
[LOG] [IWaylandProtocol] Registered global [WLOutput (Unknown-1)]
[LOG] arrangeMonitors: 1 to arrange
[LOG] arrangeMonitors: Unknown-1 auto [0, 0]
[LOG] arrangeMonitors: Unknown-1 xwayland [0, 0]
[LOG] [CXDGOutputProtocol] updating all xdg_output heads
[hc] getShapesC: found 1 images for left_ptr
[LOG] Executing systemctl --user import-environment DISPLAY WAYLAND_DISPLAY HYPRLAND_INSTANCE_SIGNATURE XDG_CURRENT_DESKTOP QT_QPA_PLATFORMTHEME PATH XDG_DATA_DIRS && hash dbus-update-activation-environment 2>/dev/null && dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP HYPRLAND_INSTANCE_SIGNATURE QT_QPA_PLATFORMTHEME PATH XDG_DATA_DIRS
[LOG] Process Created with pid 2412
[LOG] Executing astal
[LOG] Process Created with pid 2415
[LOG] Executing hyprctl setcursor 24
[LOG] Process Created with pid 2426
[WARN] No rule found for Unknown-1, trying to use the first.
[LOG] Applying monitor rule for Unknown-1
[LOG] Monitor Unknown-1: Applying highest mode 1024x768@59.999001.
[ERR] [AQ] GBM: Failed to allocate a GBM buffer: format XR30 isn't supported by primary backend
[ERR] [AQ] Couldn't allocate a gbm buffer with size [Vector2D: x: 1024, y: 768] and format XR30
[ERR] [AQ] Swapchain: Failed acquiring a buffer
[ERR] output Unknown-1 failed basic test on format DRM_FORMAT_XRGB2101010
[ERR] [AQ] GBM: Failed to allocate a GBM buffer: format XB30 isn't supported by primary backend
[ERR] [AQ] Couldn't allocate a gbm buffer with size [Vector2D: x: 1024, y: 768] and format XB30
[ERR] [AQ] Swapchain: Failed acquiring a buffer
[ERR] output Unknown-1 failed basic test on format DRM_FORMAT_XBGR2101010
[LOG] output Unknown-1 succeeded basic test on format DRM_FORMAT_XRGB8888
[LOG] [AQ] drm: Modesetting Unknown-1 with 1024x768@60.00Hz
[ERR] [AQ] drm: Cannot commit when a page-flip is awaiting
[ERR] Couldn't commit output named Unknown-1
[LOG] arrangeMonitors: 1 to arrange
[LOG] arrangeMonitors: Unknown-1 auto [0, 0]
[LOG] arrangeMonitors: Unknown-1 xwayland [0, 0]
[LOG] [CXDGOutputProtocol] updating all xdg_output heads
[LOG] Monitor Unknown-1 data dump: res 1024x768@60.00Hz, scale 1.00, transform 0, pos 0x0, 10b 0
[LOG] [CXDGOutputProtocol] updating all xdg_output heads
[hc] loadThemeStyle: loading for size 24
[hc] getShapesC: found 1 images for left_ptr
[LOG] [CXDGOutputProtocol] updating all xdg_output heads
[hc] loadThemeStyle: loading for size 24
[hc] getShapesC: found 1 images for left_ptr
[LOG] [hookSystem] New hook event registered: render
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.0, NixOS, 25.05 (Warbler), 25.05.20250126.999dc11`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/zlj5g4jin44s3gj1pkycynx7q9nrf158-source`

### Notify maintainers

@Kiskae
@edwtjo
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/376863
