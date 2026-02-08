From: "zierf" <zierf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to deal with license compliance?
Date: Sun, 08 Feb 2026 18:25:39 +0000
Message-ID: <342570.c3867816839@nixpkgs.nixlore.dev>
In-Reply-To: <342570@nixpkgs.nixlore.dev>
References: <342570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342570#issuecomment-3867816839
X-GitHub-Login: zierf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@VeilSilence The AppImage most likely bundles an incompatible QT version which crashes on KDE systems, I guess the reports for a working bundle are probably for non KDE systems.

Standard Crash Log
`appimage-run ./DuckStation-x64.AppImage`
```SH
XDG_SESSION_DESKTOP=KDE
Enabling xdg-desktop-portal platform theme.
qt.qpa.plugin: Could not load the Qt platform plugin "wayland" in "" even though it was found.
qt.qpa.plugin: From 6.5.0, xcb-cursor0 or libxcb-cursor0 is needed to load the Qt xcb platform plugin.
qt.qpa.plugin: Could not load the Qt platform plugin "xcb" in "" even though it was found.
qt.qpa.plugin: Could not find the Qt platform plugin "xcb,wayland" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: eglfs, linuxfb, minimal, minimalegl, offscreen, vkkhrdisplay, vnc, wayland-brcm, wayland-egl, wayland, xcb.

*************** Unhandled SIGABRT at 0x7fe48269df1c ***************
  0x00562157d54588 LogCallstack [../build/../src/common/crash_handler.cpp:389]
  0x00562157d54448 CrashSignalHandler [../build/../src/common/crash_handler.cpp:423]
  0x007fe482641d9f
  0x007fe48269df1c
  0x007fe482641ced
  0x007fe482628940
  0x007fe482ebeda5
  0x007fe482eff7c3
  0x007fe482ec0636
  0x007fe483b277f2
  0x007fe483bd57a6
  0x007fe483bd6217
  0x007fe482f8b3f0
  0x007fe483bd9214
  0x007fe484f985cc
  0x00562157a44902 main [../build/../src/duckstation-qt/qthost.cpp:3573]
  0x007fe48262a4c4
  0x007fe48262a577
  0x005621578c4754
  0xffffffffffffffff
*******************************************************************
Aborting application.
```
Enabling QT plugin debug messages reveals a problem with `Qt_6_PRIVATE_API`.

Extended Crash Log
`QT_DEBUG_PLUGINS=1 appimage-run ./DuckStation-x64.AppImage`
```SH
qt.core.plugin.factoryloader: Got keys from plugin meta data QList("xcb")
qt.core.plugin.factoryloader: checking directory path "~/.cache/appimage-run/5fe76f202d72dc2f2c2a7071fa91918b15275e9a8008e335323d930d3076b132/usr/bin/platforms" ...
qt.core.library: "/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/lib/qt-6/plugins/platforms/libqwayland.so" cannot load: Cannot load library /nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/lib/qt-6/plugins/platforms/libqwayland.so: /nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/lib/qt-6/plugins/platforms/../../../libQt6WaylandClient.so.6: undefined symbol: _ZTI28QBasicPlatformVulkanInstance, version Qt_6_PRIVATE_API
qt.core.plugin.loader: QLibraryPrivate::loadPlugin failed on "/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/lib/qt-6/plugins/platforms/libqwayland.so" : "Cannot load library /nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/lib/qt-6/plugins/platforms/libqwayland.so: /nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/lib/qt-6/plugins/platforms/../../../libQt6WaylandClient.so.6: undefined symbol: _ZTI28QBasicPlatformVulkanInstance, version Qt_6_PRIVATE_API"
qt.qpa.plugin: Could not load the Qt platform plugin "wayland" in "" even though it was found.
qt.core.library: "/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/lib/qt-6/plugins/platforms/libqxcb.so" cannot load: Cannot load library /nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/lib/qt-6/plugins/platforms/libqxcb.so: /nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/lib/qt-6/plugins/platforms/../../../libQt6XcbQpa.so.6: undefined symbol: _ZTI28QBasicPlatformVulkanInstance, version Qt_6_PRIVATE_API
qt.core.plugin.loader: QLibraryPrivate::loadPlugin failed on "/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/lib/qt-6/plugins/platforms/libqxcb.so" : "Cannot load library /nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/lib/qt-6/plugins/platforms/libqxcb.so: /nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/lib/qt-6/plugins/platforms/../../../libQt6XcbQpa.so.6: undefined symbol: _ZTI28QBasicPlatformVulkanInstance, version Qt_6_PRIVATE_API"
qt.qpa.plugin: From 6.5.0, xcb-cursor0 or libxcb-cursor0 is needed to load the Qt xcb platform plugin.
qt.qpa.plugin: Could not load the Qt platform plugin "xcb" in "" even though it was found.
qt.qpa.plugin: Could not find the Qt platform plugin "xcb,wayland" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: eglfs, linuxfb, minimal, minimalegl, offscreen, vkkhrdisplay, vnc, wayland-brcm, wayland-egl, wayland, xcb.

*************** Unhandled SIGABRT at 0x7f6a8d89df1c ***************
  0x0055dda1912588 LogCallstack [../build/../src/common/crash_handler.cpp:389]
  0x0055dda1912448 CrashSignalHandler [../build/../src/common/crash_handler.cpp:423]
  0x007f6a8d841d9f
  0x007f6a8d89df1c
  0x007f6a8d841ced
  0x007f6a8d828940
  0x007f6a8e0beda5
  0x007f6a8e0ff7c3
  0x007f6a8e0c0636
  0x007f6a8ed277f2
  0x007f6a8edd57a6
  0x007f6a8edd6217
  0x007f6a8e18b3f0
  0x007f6a8edd9214
  0x007f6a901985cc
  0x0055dda1602902 main [../build/../src/duckstation-qt/qthost.cpp:3573]
  0x007f6a8d82a4c4
  0x007f6a8d82a577
  0x0055dda1482754
  0xffffffffffffffff
*******************************************************************
Aborting application.
```
Apparently the bundled QT version tries to load plugins from the system KDE environment.

According to [Issue #238820 and it's comments](https://github.com/NixOS/nixpkgs/issues/238820#issuecomment-1599454411) there is a workaround by unsetting the `QT_PLUGIN_PATH=` environment variable. The issue also links to [it's corresponding discourse thread](https://discourse.nixos.org/t/appimage-run-fails-loading-qt-platform-plugin-xcb/29293/3). I also stumpled upon [PR #481707](https://github.com/NixOS/nixpkgs/pull/481707) which could resolve the issue in future, didn't try to update yet.

---

Enabling AppImage support via `binfmt` shortens the working command under KDE:
`QT_PLUGIN_PATH= ./DuckStation-x64.AppImage`
```Nix
programs = {
  appimage = {
    enable = true;
    binfmt = true;
  };
};
```
Otherwise don't forget to call it manually via `appimage-run`.

---

**EDIT:**
It's unfortunate that the issue tracker is disabled, replacing documented and searchable problems with obscure reporting in Discord. This likely led to many low-quality reports and potentially repeated beginner questions, resulting in frustration and ultimately, the current situation. Furthermore, sabotaging all other packaging has now resulted in an AppImage that doesn't even function correctly on all systems. The only source of truth is itself prone to error.
