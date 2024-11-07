From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: XWayland failing to start/Sway 1.10 crashing on latest nixos-unstable
Date: Thu, 07 Nov 2024 11:34:34 +0000
Message-ID: <354210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354210
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Since yesterday after updating to latest `nixos-unstable` (with a large rebuild of the system):
1. determined I cannot start any XWayland application
2. noticed that no `XWayland` process is running (confirmed it is running on not-yet-upgraded laptop)
3. once the whole Sway crashed with coredump

As additional context I'm running AMD GPU.

possibly related to https://github.com/NixOS/nixpkgs/issues/352725

### Steps To Reproduce
?

### Expected behavior
?

### Additional context

Once got coredump and whole Sway crashed:

sway log + coredump
```
Nov 07 12:22:56 brys sway[10474]: 00:03:19.031 [INFO] [wlr] [xwayland/server.c:107] Starting Xwayland on :0
Nov 07 12:22:57 brys systemd-coredump[10476]: [🡕] Process 6380 (sway) of user 31893 dumped core.
                                              
                                              Module libpciaccess.so.0 without build-id.
                                              Module liblzma.so.5 without build-id.
                                              Module libxml2.so.2 without build-id.
                                              Module libncursesw.so.6 without build-id.
                                              Module libgcc_s.so.1 without build-id.
                                              Module libstdc++.so.6 without build-id.
                                              Module libxcb-dri2.so.0 without build-id.
                                              Module libdrm_intel.so.1 without build-id.
                                              Module libdrm_amdgpu.so.1 without build-id.
                                              Module libdrm_radeon.so.1 without build-id.
                                              Module libsensors.so.5 without build-id.
                                              Module libxshmfence.so.1 without build-id.
                                              Module libxcb-sync.so.1 without build-id.
                                              Module libX11-xcb.so.1 without build-id.
                                              Module libzstd.so.1 without build-id.
                                              Module libbrotlicommon.so.1 without build-id.
                                              Module libxcb-randr.so.0 without build-id.
                                              Module libGLdispatch.so.0 without build-id.
                                              Module libgraphite2.so.3 without build-id.
                                              Module libdatrie.so.1 without build-id.
                                              Module libselinux.so.1 without build-id.
                                              Module libgudev-1.0.so.0 without build-id.
                                              Module libexpat.so.1 without build-id.
                                              Module libbrotlidec.so.1 without build-id.
                                              Module libbz2.so.1 without build-id.
                                              Module libpangoft2-1.0.so.0 without build-id.
                                              Module libXdmcp.so.6 without build-id.
                                              Module libXau.so.6 without build-id.
                                              Module libxcb-errors.so.0 without build-id.
                                              Module libxcb-res.so.0 without build-id.
                                              Module libxcb-ewmh.so.2 without build-id.
                                              Module libxcb-composite.so.0 without build-id.
                                              Module libxcb-xinput.so.0 without build-id.
                                              Module libxcb-xfixes.so.0 without build-id.
                                              Module libxcb-render-util.so.0 without build-id.
                                              Module libxcb-present.so.0 without build-id.
                                              Module libxcb-dri3.so.0 without build-id.
                                              Module libliftoff.so.0 without build-id.
                                              Module libdisplay-info.so.2 without build-id.
                                              Module libseat.so.1 without build-id.
                                              Module liblcms2.so.2 without build-id.
                                              Module libvulkan.so.1 without build-id.
                                              Module libGLESv2.so.2 without build-id.
                                              Module libEGL.so.1 without build-id.
                                              Module libffi.so.8 without build-id.
                                              Module libharfbuzz.so.0 without build-id.
                                              Module libthai.so.0 without build-id.
                                              Module libfribidi.so.0 without build-id.
                                              Module libcap.so.2 without build-id.
                                              Module libwacom.so.9 without build-id.
                                              Module libmtdev.so.1 without build-id.
                                              Module libxcb-shm.so.0 without build-id.
                                              Module libxcb-render.so.0 without build-id.
                                              Module libXrender.so.1 without build-id.
                                              Module libXext.so.6 without build-id.
                                              Module libX11.so.6 without build-id.
                                              Module libfreetype.so.6 without build-id.
                                              Module libfontconfig.so.1 without build-id.
                                              Module libpng16.so.16 without build-id.
                                              Module libz.so.1 without build-id.
                                              Module libpangocairo-1.0.so.0 without build-id.
                                              Module libxcb-icccm.so.4 without build-id.
                                              Module libxcb.so.1 without build-id.
                                              Module libxkbcommon.so.0 without build-id.
                                              Module libwlroots-0.18.so without build-id.
                                              Module libpcre2-8.so.0 without build-id.
                                              Module libpango-1.0.so.0 without build-id.
                                              Module libinput.so.10 without build-id.
                                              Module libevdev.so.2 without build-id.
                                              Module libjson-c.so.5 without build-id.
                                              Module libdrm.so.2 without build-id.
                                              Module sway without build-id.
                                              Stack trace of thread 6380:
                                              #0  0x0000000000000000 n/a (n/a + 0x0)
                                              ELF object binary architecture: AMD x86-64
Nov 07 12:22:57 brys sway[10474]: Failed to dispatch Wayland display
Nov 07 12:22:57 brys sway[10474]: EGL setup failed, disabling glamor
Nov 07 12:22:57 brys sway[10474]: Failed to initialize glamor, falling back to sw
Nov 07 12:22:57 brys sway[10474]: (EE) could not connect to wayland server
Nov 07 12:22:57 brys electron[8764]: Error reading events from display: Broken pipe
Nov 07 12:22:57 brys kdn-swayrd[6452]: [2024-11-07T11:22:57Z WARN  swayr::daemon] Error while receiving events: failed to fill whole buffer
Nov 07 12:22:57 brys sway[7569]: ExceptionHandler::GenerateDump attempting to generate:
Nov 07 12:22:57 brys sway[7569]: /home/kdn/.mozilla/firefox/kdn/minidumps/0ad7826f-0348-2093-5a1e-756cc181d13c.dmp
Nov 07 12:22:57 brys sway[7569]: ExceptionHandler::GenerateDump cloned child 10508
Nov 07 12:22:57 brys sway[7569]: ExceptionHandler::SendContinueSignalToChild sent continue signal to child
Nov 07 12:22:57 brys sway[10508]: ExceptionHandler::WaitForContinueSignal waiting for continue signal...
Nov 07 12:22:57 brys sway[9363]: 2024-11-07 12:22:57,319 [  99203]   WARN - #c.i.o.k.i.u.ActionsTreeUtil - No text in 'Profiler.CollapseAllGroups' template presentation. Showing its action-id instead
Nov 07 12:22:57 brys sway[9363]: 2024-11-07 12:22:57,319 [  99203]   WARN - #c.i.o.k.i.u.ActionsTreeUtil - No text in 'SwitchHeaderSource' template presentation. Showing its action-id instead
Nov 07 12:22:57 brys sway[9363]: 2024-11-07 12:22:57,320 [  99204]   WARN - #c.i.o.k.i.u.ActionsTreeUtil - No text in 'ActivateTerminalToolWindow' template presentation. Showing its action-id instead
Nov 07 12:22:57 brys sway[9363]: 2024-11-07 12:22:57,321 [  99205]   WARN - #c.i.o.k.i.u.ActionsTreeUtil - No text in 'InactiveStopActionPlaceholder' template presentation. Showing its action-id instead
Nov 07 12:22:57 brys sway[7569]: ExceptionHandler::GenerateDump minidump generation
Nov 07 12:22:57 brys sway[7569]: succeeded
Nov 07 12:22:57 brys sway[9167]: Exiting due to channel error.
Nov 07 12:22:57 brys sway[10276]: Exiting due to channel error.
Nov 07 12:22:57 brys sway[8361]: Exiting due to channel error.
Nov 07 12:22:57 brys sway[10383]: Exiting due to channel error.
Nov 07 12:22:57 brys sway[8258]: Exiting due to channel error.
Nov 07 12:22:57 brys sway[10124]: Exiting due to channel error.
Nov 07 12:22:57 brys sway[8462]: Exiting due to channel error.
Nov 07 12:22:57 brys sway[10049]: Exiting due to channel error.
```
### Notify maintainers

### Metadata

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/354210
