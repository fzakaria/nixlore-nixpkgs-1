From: "skf-funzt" <skf-funzt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: chromium,google-chrome: download view on non-NixOS Linux causes crash
Date: Tue, 03 Jun 2025 06:48:40 +0000
Message-ID: <413500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413500
X-GitHub-Login: skf-funzt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

I am running nix with home-manager as generic linux/non-NixOS on an Arch Linux/Manjaro installation with GNOME.

When using the nix version of Chromium (and Google Chrome Stable) and downloading or switching to the Download view, the application crashes. The native pacman version does not.

What I can see is, that in the arch-native installation on the download screen, the file icons are shown. On all of the tested nix installation, these icons are missing.

### Steps to reproduce

This can be reproduced (for me) with a clean installation by first downloading something like an image and then switching to the download view in the triple-dot menu in the upper right corner.

### Expected behaviour

The browser should not crash on downloading a file and should show the download history including the file icons on the Downloads view.

### Screenshots

https://github.com/user-attachments/assets/ad153047-8bbd-41b9-977b-8e94f2e2faa5

### Relevant log output

```console
Terminal

 chromium
MESA-LOADER: failed to open dri: /run/opengl-driver/lib/gbm/dri_gbm.so: cannot open shared object file: No such file or directory (search paths /run/opengl-driver/lib/gbm, suffix _gbm)
[1364802:1364802:0603/082824.507695:ERROR:CONSOLE:0] "[Report Only] Refused to frame 'https://ogs.google.com/' because an ancestor violates the following Content Security Policy directive: "frame-ancestors 'self'".
", source:  (0)
[1364802:1364802:0603/082824.507758:ERROR:CONSOLE:0] "[Report Only] Refused to frame 'https://ogs.google.com/' because an ancestor violates the following Content Security Policy directive: "frame-ancestors 'self'".
", source:  (0)
[0603/082826.862922:ERROR:third_party/crashpad/crashpad/snapshot/elf/elf_dynamic_array_reader.h:64] tag not found
[0603/082826.862990:ERROR:third_party/crashpad/crashpad/util/process/process_memory_range.cc:75] read out of range
[0603/082826.865328:WARNING:third_party/crashpad/crashpad/snapshot/linux/process_reader_linux.cc:146] no stack mapping
[1]    1364802 killed     chromium


journalctl log truncated

Jun 03 08:37:04 stephan-laptop13amdryzen7040series systemd[5098]: Started app-org.chromium.Chromium-1403555.scope.
░░ Subject: A start job for unit UNIT has finished successfully
░░ Defined-By: systemd
░░ Support: https://forum.manjaro.org/c/support
░░ 
░░ A start job for unit UNIT has finished successfully.
░░ 
░░ The job identifier is 5000.
Jun 03 08:37:07 stephan-laptop13amdryzen7040series systemd-coredump[1403895]: Process 1403555 (chromium) of user 1000 terminated abnormally with signal 11/SEGV, processing...
Jun 03 08:37:07 stephan-laptop13amdryzen7040series systemd[1]: Started Process Core Dump (PID 1403895/UID 0).
░░ Subject: A start job for unit systemd-coredump@8-1403895-0.service has finished successfully
░░ Defined-By: systemd
░░ Support: https://forum.manjaro.org/c/support
░░ 
░░ A start job for unit systemd-coredump@8-1403895-0.service has finished successfully.
░░ 
░░ The job identifier is 10749.
Jun 03 08:37:18 stephan-laptop13amdryzen7040series systemd-coredump[1403896]: Process 1403555 (chromium) of user 1000 dumped core.
                                                                              
                                                                              Module libnssckbi.so without build-id.
                                                                              Module libfreeblpriv3.so without build-id.
                                                                              Module libsoftokn3.so without build-id.
                                                                              Module libGLESv2.so.2 without build-id.
                                                                              Module libdconfsettings.so without build-id.
                                                                              Module libpciaccess.so.0 without build-id.
                                                                              Module libdrm_intel.so.1 without build-id.
                                                                              Module libdrm_amdgpu.so.1 without build-id.
                                                                              Module libxshmfence.so.1 without build-id.
                                                                              Module libxcb-sync.so.1 without build-id.
                                                                              Module libsensors.so.5 without build-id.
                                                                              Module libxcb-present.so.0 without build-id.
                                                                              Module libxcb-dri3.so.0 without build-id.
                                                                              Module libxcb-xfixes.so.0 without build-id.
                                                                              Module libxcb-randr.so.0 without build-id.
                                                                              Module libGLdispatch.so.0 without build-id.
                                                                              Module libEGL.so.1 without build-id.
                                                                              Module libX11-xcb.so.1 without build-id.
                                                                              Module libstdc++.so.6 without build-id.
                                                                              Module libsharpyuv.so.0 without build-id.
                                                                              Module libwebp.so.7 without build-id.
                                                                              Module libzstd.so.1 without build-id.
                                                                              Module liblzma.so.5 without build-id.
                                                                              Module libLerc.so.4 without build-id.
                                                                              Module libdeflate.so.0 without build-id.
                                                                              Module libjson-glib-1.0.so.0 without build-id.
                                                                              Module libXinerama.so.1 without build-id.
                                                                              Module libXcursor.so.1 without build-id.
                                                                              Module libtiff.so.6 without build-id.
                                                                              Module libvulkan.so.1 without build-id.
                                                                              Module libtinysparql-3.0.so.0 without build-id.
                                                                              Module libpangoft2-1.0.so.0 without build-id.
                                                                              Module libgraphene-1.0.so.0 without build-id.
                                                                              Module libepoxy.so.0 without build-id.
                                                                              Module libharfbuzz-subset.so.0 without build-id.
                                                                              Module libpangocairo-1.0.so.0 without build-id.
                                                                              Module libmp3lame.so.0 without build-id.
                                                                              Module libmpg123.so.0 without build-id.
                                                                              Module libopus.so.0 without build-id.
                                                                              Module libvorbisenc.so.2 without build-id.
                                                                              Module libvorbis.so.0 without build-id.
                                                                              Module libbrotlicommon.so.1 without build-id.
                                                                              Module libsndfile.so.1 without build-id.
                                                                              Module libbrotlidec.so.1 without build-id.
                                                                              Module libbz2.so.1 without build-id.
                                                                              Module libgraphite2.so.3 without build-id.
                                                                              Module libdatrie.so.1 without build-id.
                                                                              Module libgmp.so.10 without build-id.
                                                                              Module libnettle.so.8 without build-id.
                                                                              Module libhogweed.so.6 without build-id.
                                                                              Module libtasn1.so.6 without build-id.
                                                                              Module libunistring.so.5 without build-id.
                                                                              Module libidn2.so.0 without build-id.
                                                                              Module libp11-kit.so.0 without build-id.
                                                                              Module libssp.so.0 without build-id.
                                                                              Module libxml2.so.2 without build-id.
                                                                              Module libogg.so.0 without build-id.
                                                                              Module libpulsecommon-17.0.so without build-id.
                                                                              Module libcap.so.2 without build-id.
                                                                              Module libxcb-shm.so.0 without build-id.
                                                                              Module libxcb-render.so.0 without build-id.
                                                                              Module libfreetype.so.6 without build-id.
                                                                              Module libfontconfig.so.1 without build-id.
                                                                              Module libharfbuzz.so.0 without build-id.
                                                                              Module libthai.so.0 without build-id.
                                                                              Module libfribidi.so.0 without build-id.
                                                                              Module libdrm.so.2 without build-id.
                                                                              Module libXrender.so.1 without build-id.
                                                                              Module libXi.so.6 without build-id.
                                                                              Module libXdmcp.so.6 without build-id.
                                                                              Module libXau.so.6 without build-id.
                                                                              Module libgnutls.so.30 without build-id.
                                                                              Module libavahi-client.so.3 without build-id.
                                                                              Module libavahi-common.so.3 without build-id.
                                                                              Module libselinux.so.1 without build-id.
                                                                              Module libz.so.1 without build-id.
                                                                              Module libplc4.so without build-id.
                                                                              Module libplds4.so without build-id.
                                                                              Module libpcre2-8.so.0 without build-id.
                                                                              Module libgcc_s.so.1 without build-id.
                                                                              Module libxslt.so.1 without build-id.
                                                                              Module libFLAC.so.14 without build-id.
                                                                              Module libpulse.so.0 without build-id.
                                                                              Module libasound.so.2 without build-id.
                                                                              Module libpango-1.0.so.0 without build-id.
                                                                              Module libffi.so.8 without build-id.
                                                                              Module libgbm.so.1 without build-id.
                                                                              Module libXrandr.so.2 without build-id.
                                                                              Module libXfixes.so.3 without build-id.
                                                                              Module libXext.so.6 without build-id.
                                                                              Module libXdamage.so.1 without build-id.
                                                                              Module libXcomposite.so.1 without build-id.
                                                                              Module libX11.so.6 without build-id.
                                                                              Module libxkbcommon.so.0 without build-id.
                                                                              Module libxcb.so.1 without build-id.
                                                                              Module libjpeg.so.62 without build-id.
                                                                              Module libpng16.so.16 without build-id.
                                                                              Module libexpat.so.1 without build-id.
                                                                              Module libcups.so.2 without build-id.
                                                                              Module libnspr4.so without build-id.
                                                                              Module libnssutil3.so without build-id.
                                                                              Module libnss3.so without build-id.
                                                                              Module libsmime3.so without build-id.
                                                                              Stack trace of thread 1403555:
                                                                              #0  0x00007e78c938ecfa g_get_monotonic_time (libglib-2.0.so.0 + 0x62cfa)
                                                                              #1  0x00007e78b11c27ed ensure_valid_themes.constprop.0 (libgtk-4.so.1 + 0x1c27ed)
                                                                              #2  0x00007e78b11c4134 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4134)
                                                                              #3  0x00007e78b11c4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                                              #4  0x00007e78b11c4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                                              #5  0x00007e78b11c4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                                              #6  0x00007e78b11c4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                                              #7  0x00007e78b11c4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                                              #8  0x00007e78b11c4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                                              #9  0x00007e78b11c4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                                              #10 0x00007e78b11c4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                                              #11 0x00007e78b11c4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                                              #12 0x00007e78b11c4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                                              #13 0x00007e78b11c4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                                              #14 0x00007e78b11c4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                                              #15 0x00007e78b11c4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                                              #16 0x00007e78b11c4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                                              #17 0x00007e78b11c4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                                              #18 0x00007e78b11c4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                                              #19 0x00007e78b11c4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                                              #20 0x00007e78b11c4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                                              #21 0x00007e78b11c4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                                              #22 0x00007e78b11c4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                                              #23 0x00007e78b11c4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                                              #24 0x00007e78b11c4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                                              #25 0x00007e78b11c4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                                              #26 0x00007e78b11c4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                                              #27 0x00007e78b11c4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                                              #28 0x00007e78b11c4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                                              #29 0x00007e78b11c4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                                              #30 0x00007e78b11c4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                                              #31 0x00007e78b11c4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                                              #32 0x00007e78b11c4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                                              #33 0x00007e78b11c4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                                              #34 0x00007e78b11c4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                                              #35 0x00007e78b11c4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                                              #36 0x00007e78b11c4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                                              #37 0x00007e78b11c4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                                              #38 0x00007e78b11c4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                                              #39 0x00007e78b11c4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                                              #40 0x00007e78b11c4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                                              #41 0x00007e78b11c4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                                              #42 0x00007e78b11c4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                                              #43 0x00007e78b11c4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                                              #44 0x00007e78b11c4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                                              #45 0x00007e78b11c4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                                              #46 0x00007e78b11c4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                                              #47 0x00007e78b11c4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                                              #48 0x00007e78b11c4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                                              #49 0x00007e78b11c4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                                              #50 0x00007e78b11c4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                                              #51 0x00007e78b11c4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                                              #52 0x00007e78b11c4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                                              #53 0x00007e78b11c4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                                              #54 0x00007e78b11c4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                                              #55 0x00007e78b11c4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                                              #56 0x00007e78b11c4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                                              #57 0x00007e78b11c4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                                              #58 0x00007e78b11c4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                                              #59 0x00007e78b11c4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                                              #60 0x00007e78b11c4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                                              #61 0x00007e78b11c4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                                              #62 0x00007e78b11c4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                                              #63 0x00007e78b11c4727 real_choose_icon.constprop.0 (libgtk-4.so.1 + 0x1c4727)
                                                                              
                                                                              Stack trace of thread 1403566:
                                                                              #0  0x00007e78c830d80f __poll (libc.so.6 + 0x10d80f)
                                                                              #1  0x000056f23bafdd17 _ZN7content17SandboxIPCHandler3RunEv (/nix/store/sj2ny823m62vmmj3g1yabhmhqix463in-chromium-unwrapped-137.0.7151.55/libexec/chromium/chromium + 0x6b40d17)
                                                                              #2  0x000056f23e4ad9bd _ZN4base12_GLOBAL__N_110ThreadFuncEPv.a67435033112019129ad5c28ddc47327.cfi (/nix/store/sj2ny823m62vmmj3g1yabhmhqix463in-chromium-unwrapped-137.0.7151.55/libexec/chromium/chromium + 0x94f09bd)
                                                                              #3  0x00007e78c8297e63 start_thread (libc.so.6 + 0x97e63)
                                                                              #4  0x00007e78c831bdbc __clone3 (libc.so.6 + 0x11bdbc)

...
```

### Additional context

I've tried to resolve the issue with resetting everything without any luck.
I suspected nixGL to be a cause and deactivated it without any luck.
I initialy encountered the bug on unstable and switched to the new stable 25.05 without any luck.

### System metadata


```zsh
 nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.6-2-MANJARO, Manjaro Linux, noversion, rolling`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `""`
 - nixpkgs: `/nix/store/sy9r408jjxb51bsija0knp8sysxpq8rv-nixpkgs/nixpkgs`
```

### Notify maintainers

@networkException @emilylange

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
GitHub: https://github.com/NixOS/nixpkgs/issues/413500
