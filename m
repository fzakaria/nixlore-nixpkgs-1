From: "cch000" <cch000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Steam fails to launch
Date: Wed, 08 Nov 2023 12:38:44 +0000
Message-ID: <266260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266260
X-GitHub-Login: cch000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Steam fails to launch in NixOS unstable using gnome as the DE

logs
```logs
nov 08 13:29:03 athena systemd[2817]: Started Application launched by gnome-shell.
nov 08 13:29:04 athena steam.desktop[13656]: steam.sh[13656]: Running Steam on nixos 23.11 64-bit
nov 08 13:29:04 athena steam.desktop[13656]: steam.sh[13656]: STEAM_RUNTIME is enabled automatically
nov 08 13:29:04 athena steam.desktop[13734]: setup.sh[13734]: Steam runtime environment up-to-date!
nov 08 13:29:04 athena steam.desktop[13749]: steam-runtime-identify-library-abi: Failed to execute child process "/sbin/ldconfig" (No such file or directory)
nov 08 13:29:04 athena steam.desktop[13746]: run.sh[13746]: steam-runtime-identify-library-abi --ldconfig-paths failed, falling back to ldconfig
nov 08 13:29:04 athena steam.desktop[13746]: run.sh[13746]: Warning: An unexpected error occurred while executing "/sbin/ldconfig -XNv", the exit status was 127
nov 08 13:29:04 athena steam.desktop[13656]: steam.sh[13656]: Steam client's requirements are satisfied
nov 08 13:29:04 athena steam.desktop[13772]: 11/08 13:29:04 Init: Installing breakpad exception handler for appid(steam)/version(1698777785)/tid(13772)
nov 08 13:29:05 athena kernel: NVRM nbsiReadRegistryDword: osReadRegistryDword called in Sleep path can cause excessive delays!
nov 08 13:29:05 athena kernel: NVRM nvAssertFailedNoLog: Assertion failed: 0 @ nbsi_osrg.c:107
nov 08 13:29:05 athena kernel: NVRM nbsiReadRegistryDword: osReadRegistryDword called in Sleep path can cause excessive delays!
nov 08 13:29:05 athena kernel: NVRM nvAssertFailedNoLog: Assertion failed: 0 @ nbsi_osrg.c:107
nov 08 13:29:05 athena kernel: NVRM nbsiReadRegistryDword: osReadRegistryDword called in Sleep path can cause excessive delays!
nov 08 13:29:05 athena kernel: NVRM nvAssertFailedNoLog: Assertion failed: 0 @ nbsi_osrg.c:107
nov 08 13:29:06 athena .mutter-x11-fra[3549]: GtkHeaderBar 0x204a980 (headerbar) reported min height -164, but sizes must be >= 0
nov 08 13:29:06 athena .mutter-x11-fra[3549]: MetaFrameHeader 0x2178800 (widget) reported min height -200, but sizes must be >= 0
nov 08 13:29:06 athena .mutter-x11-fra[3549]: MetaFrameHeader 0x2178800 reported baselines of minimum -177 and natural -177, but sizes of minimum 0 and natural 0. Baselines must be inside the widget size.
nov 08 13:29:06 athena .mutter-x11-fra[3549]: GtkHeaderBar 0x204a980 (headerbar) reported min height -164, but sizes must be >= 0
nov 08 13:29:06 athena .mutter-x11-fra[3549]: MetaFrameHeader 0x2178800 (widget) reported min height -200, but sizes must be >= 0
nov 08 13:29:06 athena .mutter-x11-fra[3549]: MetaFrameHeader 0x2178800 reported baselines of minimum -177 and natural -177, but sizes of minimum 0 and natural 0. Baselines must be inside the widget size.
nov 08 13:29:06 athena .mutter-x11-fra[3549]: GtkWindowControls 0x210c1e0 (windowcontrols) reported min width -170, but sizes must be >= 0
nov 08 13:29:06 athena .gnome-shell-wr[2945]: Could not create transient scope for PID 13776: GDBus.Error:org.freedesktop.DBus.Error.UnixProcessIdUnknown: Process with ID 13776 does not exist.
nov 08 13:29:06 athena .gnome-shell-wr[2945]: Could not create transient scope for PID 13777: GDBus.Error:org.freedesktop.DBus.Error.UnixProcessIdUnknown: Process with ID 13777 does not exist.
nov 08 13:29:06 athena .gnome-shell-wr[2945]: Could not create transient scope for PID 13778: GDBus.Error:org.freedesktop.DBus.Error.UnixProcessIdUnknown: Process with ID 13778 does not exist.
nov 08 13:29:07 athena steam.desktop[13772]: /nix/store/807kdsl4mf5h05q3pvz44hwh6j8gg7ly-dconf-0.40.0-lib/lib/gio/modules/libdconfsettings.so: wrong ELF class: ELFCLASS64
nov 08 13:29:07 athena steam.desktop[13772]: Failed to load module: /nix/store/807kdsl4mf5h05q3pvz44hwh6j8gg7ly-dconf-0.40.0-lib/lib/gio/modules/libdconfsettings.so
nov 08 13:29:07 athena steam.desktop[13772]: /nix/store/vdg3lkws53kzxpyfw2lhgpmr2qw63fjc-gvfs-1.50.6/lib/gio/modules/libgvfsdbus.so: wrong ELF class: ELFCLASS64
nov 08 13:29:07 athena steam.desktop[13772]: Failed to load module: /nix/store/vdg3lkws53kzxpyfw2lhgpmr2qw63fjc-gvfs-1.50.6/lib/gio/modules/libgvfsdbus.so
nov 08 13:29:07 athena steam.desktop[13784]: crash_20231108132907_5.dmp[13784]: Uploading dump (out-of-process)
nov 08 13:29:07 athena steam.desktop[13784]: /tmp/dumps/crash_20231108132907_5.dmp
nov 08 13:29:07 athena crash_20231108132907_5.dmp[13784]: Uploading dump (out-of-process)
                                                          /tmp/dumps/crash_20231108132907_5.dmp
nov 08 13:29:07 athena kernel: steam[13772]: segfault at 0 ip 00000000f7ab99e5 sp 00000000ff9d3a4c error 4 in libc.so.6[f7a22000+180000] likely on CPU 10 (core 5, socket 0)
nov 08 13:29:07 athena kernel: Code: 40 38 ca 0f 84 4d 01 00 00 80 f9 00 0f 84 71 01 00 00 40 4f 75 14 8a 08 38 ca 0f 84 36 01 00 00 80 f9 00 0f 84 5a 01 00 00 40 <8b> 08 bd ff fe fe fe bf ff fe fe fe 01 cd 31 cd 01 cf 8d 40 04 0f
nov 08 13:29:07 athena systemd[1]: Started Process Core Dump (PID 13785/UID 0).
nov 08 13:29:07 athena systemd-coredump[13787]: [🡕] Process 13772 (steam) of user 1000 dumped core.
                                                
                                                Module /nix/store/ja6zmcklvmp555n7znv4q4ma6ihrqvy7-alsa-lib-1.2.9/lib/libasound.so.2.0.0 without build-id.
                                                Module /nix/store/vydh2l8iqmdg08yzsbn4ify83rj351s9-openal-soft-1.23.1/lib/libopenal.so.1.23.1 without build-id.
                                                Module /nix/store/ihqy96dv2vv0v2mba55icrdzy4n1mr99-gcc-12.3.0-lib/lib/libstdc++.so.6.0.30 without build-id.
                                                Module /nix/store/s11z3r47a66yl2vpk98zf215j3v0q7ld-libICE-1.1.1/lib/libICE.so.6.3.0 without build-id.
                                                Module /nix/store/n78lczpz8qw20ys4x4ya8h6fp7irjmwc-systemd-254.3/lib/libudev.so.1.7.7 without build-id.
                                                Module /nix/store/ihqy96dv2vv0v2mba55icrdzy4n1mr99-gcc-12.3.0-lib/lib/libatomic.so.1.2.0 without build-id.
                                                Module /nix/store/c9bwsd91xxfcpbq9xmms18sgqmb54ynv-libSM-1.2.4/lib/libSM.so.6.0.1 without build-id.
                                                Module /nix/store/d93iyj1qnp55ha82z3bgif0wccpaach0-libva-2.19.0/lib/libva.so.2.1900.0 without build-id.
                                                Module /nix/store/giqgmym4zg9gfvbavyzl6s9mv0944nwi-libpulseaudio-16.1/lib/libpulse.so.0.24.2 without build-id.
                                                Module /nix/store/bsqxc5ah8xcak6lsscvg23zkimkw5dvw-pipewire-0.3.80-lib/lib/libpipewire-0.3.so.0.380.0 without build-id.
                                                Module /nix/store/va50h2vwgjrsxpppna59qwy7ycydkx7m-libvdpau-1.5/lib/libvdpau.so.1.0.0 without build-id.
                                                Module /nix/store/5g2q6m92242rng61s9vc6fqmdqdpgmz9-gcc-12.3.0-libgcc/lib/libgcc_s.so.1 without build-id.
                                                Module /nix/store/l44vp7g8n7y8m9zaf98jyk6pb6q0jil5-libxcb-1.16/lib/libxcb-res.so.0.0.0 without build-id.
                                                Module /nix/store/csq4gwzl3gp80imrj2j1wbmc50zs5jp0-libXtst-1.2.4/lib/libXtst.so.6.1.0 without build-id.
                                                Module /nix/store/y00s00561xj5kpkj9xwif7xsdlc6mmhb-expat-2.5.0/lib/libexpat.so.1.8.10 without build-id.
                                                Module /nix/store/7irqfyfwpab9gm9z5hgvg9xjn2ph0mh1-libthai-0.1.29/lib/libthai.so.0.3.1 without build-id.
                                                Module /nix/store/aaq4m27f33rh0fv1gxj6kbmfkssk6r7i-libjpeg-turbo-2.1.5.1/lib/libjpeg.so.62.3.0 without build-id.
                                                Module /nix/store/l44vp7g8n7y8m9zaf98jyk6pb6q0jil5-libxcb-1.16/lib/libxcb-render.so.0.0.0 without build-id.
                                                Module /nix/store/mj2p5mm5n73a58z0jgg1ds8xrbj746cn-libglvnd-1.6.0/lib/libEGL.so.1.1.0 without build-id.
                                                Module /nix/store/ibmhvilp79922hfpyy1w3cs3yi51c8ld-libXcursor-1.2.1/lib/libXcursor.so.1.0.2 without build-id.
                                                Module /nix/store/nq1l9lnk2nsasifi6bf3hbk2lap1nhx5-libXrandr-1.5.3/lib/libXrandr.so.2.2.0 without build-id.
                                                Module /nix/store/6hd32mm8f3nm7bpjnh0grdzrc6nnql1b-libXi-1.8.1/lib/libXi.so.6.1.0 without build-id.
                                                Module /nix/store/2jxf7wcnwbr54sy5iqvsmg26df60pwwr-freetype-2.13.2/lib/libfreetype.so.6.20.1 without build-id.
                                                Module /nix/store/bb1widx8c7vq21zzf0zzggf8hlpb0z9v-harfbuzz-7.3.0/lib/libharfbuzz.so.0.60730.0 without build-id.
                                                Module /nix/store/lxj4hi3g5bqcmvjf43djh1hcvhkp5pfn-libXrender-0.9.11/lib/libXrender.so.1.3.0 without build-id.
                                                Module /nix/store/w0qnpzlc1y0lrv3h3ippji60q6x68d3h-libpng-apng-1.6.40/lib/libpng16.so.16.40.0 without build-id.
                                                Module /nix/store/hncz5022my1r0524h40s5m3hgs4yrkbf-bzip2-1.0.8/lib/libbz2.so.1.0.8 without build-id.
                                                Module /nix/store/jdlh42cfdhjg2895kb65fzjgrffbvq42-fontconfig-2.14.2-lib/lib/libfontconfig.so.1.12.0 without build-id.
                                                Module /nix/store/ld5244dj2ai179xscrdza6lf630h747y-pango-1.50.14/lib/libpango-1.0.so.0.5000.14 without build-id.
                                                Module /nix/store/cnwdc3cn3l9h1igkyfwhzbp7y580nvzg-zlib-1.3/lib/libz.so.1.3 without build-id.
                                                Module /nix/store/l44vp7g8n7y8m9zaf98jyk6pb6q0jil5-libxcb-1.16/lib/libxcb-shm.so.0.0.0 without build-id.
                                                Module /nix/store/zghmqq29qyb82ambdx99kvpgxf7zkynl-libXcomposite-0.4.6/lib/libXcomposite.so.1.0.0 without build-id.
                                                Module /nix/store/qmc38mbaqhr171h32q4ybizjssmm79z7-at-spi2-core-2.48.3/lib/libatk-1.0.so.0.24812.1 without build-id.
                                                Module /nix/store/d12799d0gzr73yrnmi51s98bal30zfrp-gtk+-2.24.33/lib/libgdk-x11-2.0.so.0.2400.33 without build-id.
                                                Module /nix/store/ld5244dj2ai179xscrdza6lf630h747y-pango-1.50.14/lib/libpangoft2-1.0.so.0.5000.14 without build-id.
                                                Module /nix/store/ld5244dj2ai179xscrdza6lf630h747y-pango-1.50.14/lib/libpangocairo-1.0.so.0.5000.14 without build-id.
                                                Module /nix/store/5wly5nz7hn8vays6sw3jqvma1x80psjp-libappindicator-gtk2-12.10.1+20.10.20200706.1/lib/libappindicator.so.1.0.0 without build-id.
                                                Module /nix/store/l44vp7g8n7y8m9zaf98jyk6pb6q0jil5-libxcb-1.16/lib/libxcb-sync.so.1.0.0 without build-id.
                                                Module /nix/store/l44vp7g8n7y8m9zaf98jyk6pb6q0jil5-libxcb-1.16/lib/libxcb-present.so.0.0.0 without build-id.
                                                Module /nix/store/h06kaz7gc2nn7ksrr67d44x0ixh3vbiy-libX11-1.8.7/lib/libX11-xcb.so.1.0.0 without build-id.
                                                Module /nix/store/l44vp7g8n7y8m9zaf98jyk6pb6q0jil5-libxcb-1.16/lib/libxcb-glx.so.0.0.0 without build-id.
                                                Module /nix/store/g8slnkssd35ak9l4g1lylaj587bx5yyl-libXinerama-1.1.5/lib/libXinerama.so.1.0.0 without build-id.
                                                Module /nix/store/2nw0bpp7f7nkk9af80ibaw30lr31wggc-libXfixes-6.0.1/lib/libXfixes.so.3.1.0 without build-id.
                                                Module /nix/store/j8n076cl18gpmlk1m0rqlfv2h6qkksqn-libgpg-error-1.47/lib/libgpg-error.so.0.34.0 without build-id.
                                                Module /nix/store/wj9ixnbdrxfybkyw5ml6ppjlv780cr7m-libgcrypt-1.10.2/lib/libgcrypt.so.20.4.2 without build-id.
                                                Module /nix/store/n78lczpz8qw20ys4x4ya8h6fp7irjmwc-systemd-254.3/lib/libsystemd.so.0.37.0 without build-id.
                                                Module /nix/store/l44vp7g8n7y8m9zaf98jyk6pb6q0jil5-libxcb-1.16/lib/libxcb-dri3.so.0.1.0 without build-id.
                                                Module /nix/store/l44vp7g8n7y8m9zaf98jyk6pb6q0jil5-libxcb-1.16/lib/libxcb-randr.so.0.1.0 without build-id.
                                                Module /nix/store/0y8qi0bg5znsqr80r4wc9bwnlk2q2nf7-libcap-2.69-lib/lib/libcap.so.2.69 without build-id.
                                                Module /nix/store/3hllz806p9j8agh2zqp3z0ni8fx010in-dbus-1.14.10-lib/lib/libdbus-1.so.3.32.4 without build-id.
                                                Module /nix/store/87w19nbf9b6cw65d14shpwbwqda42xfv-libdrm-2.4.116/lib/libdrm.so.2.4.0 without build-id.
                                                Module /nix/store/mj2p5mm5n73a58z0jgg1ds8xrbj746cn-libglvnd-1.6.0/lib/libGLdispatch.so.0.0.0 without build-id.
                                                Module /nix/store/mj2p5mm5n73a58z0jgg1ds8xrbj746cn-libglvnd-1.6.0/lib/libGLX.so.0.0.0 without build-id.
                                                Module /nix/store/dzli1iy99nypvfcj9jwdykm1jsl1k1y5-libXext-1.3.5/lib/libXext.so.6.4.0 without build-id.
                                                Module /nix/store/mj2p5mm5n73a58z0jgg1ds8xrbj746cn-libglvnd-1.6.0/lib/libGL.so.1.7.0 without build-id.
                                                Module /nix/store/l44vp7g8n7y8m9zaf98jyk6pb6q0jil5-libxcb-1.16/lib/libxcb.so.1.1.0 without build-id.
                                                Module /nix/store/h06kaz7gc2nn7ksrr67d44x0ixh3vbiy-libX11-1.8.7/lib/libX11.so.6.4.0 without build-id.
                                                Module libpulsecommon-16.1.so without build-id.
                                                Module libdatrie.so.1 without build-id.
                                                Module libbrotlicommon.so.1 without build-id.
                                                Module libgraphite2.so.3 without build-id.
                                                Module libpcre2-8.so.0 without build-id.
                                                Module libffi.so.8 without build-id.
                                                Module libfribidi.so.0 without build-id.
                                                Module libbrotlidec.so.1 without build-id.
                                                Module libzstd.so.1 without build-id.
                                                Module liblzma.so.5 without build-id.
                                                Module liblz4.so.1 without build-id.
                                                Stack trace of thread 13772:
                                                #0  0x00000000f7ab99e5 __GI_strchr (/nix/store/sahdf802xcjdjbx7fx8a2ap3kpr4214i-glibc-2.38-23/lib/libc.so.6 + 0xb99e5)
                                                #1  0x0000000058c78220 n/a (n/a + 0x0)
                                                #2  0x00000000eb314aec n/a (/home/cch/.local/share/Steam/ubuntu12_32/vgui2_s.so + 0x5aaec)
                                                #3  0x00000000eb323e2f n/a (/home/cch/.local/share/Steam/ubuntu12_32/vgui2_s.so + 0x69e2f)
                                                #4  0x00000000ef19442a n/a (/home/cch/.local/share/Steam/ubuntu12_32/steamui.so + 0xd9442a)
                                                #5  0x00000000ee813fbc n/a (/home/cch/.local/share/Steam/ubuntu12_32/steamui.so + 0x413fbc)
                                                #6  0x00000000565fbbe9 n/a (/home/cch/.local/share/Steam/ubuntu12_32/steam + 0x4abe9)
                                                #7  0x00000000565fcafe n/a (/home/cch/.local/share/Steam/ubuntu12_32/steam + 0x4bafe)
                                                #8  0x00000000565e6bb0 n/a (/home/cch/.local/share/Steam/ubuntu12_32/steam + 0x35bb0)
                                                ELF object binary architecture: Intel 80386
nov 08 13:29:07 athena systemd[1]: systemd-coredump@7-13785-0.service: Deactivated successfully.
nov 08 13:29:07 athena steam.desktop[13656]: /home/cch/.local/share/Steam/steam.sh: line 798: 13772 Segmentation fault      (core dumped) "$STEAMROOT/$STEAMEXEPATH" "$@"
nov 08 13:29:08 athena steam.desktop[13784]: crash_20231108132907_5.dmp[13784]: Finished uploading minidump (out-of-process): success = yes
nov 08 13:29:08 athena steam.desktop[13784]: crash_20231108132907_5.dmp[13784]: response: CrashID=bp-911d79d9-ab9b-410d-b839-277442231108
nov 08 13:29:08 athena steam.desktop[13784]: crash_20231108132907_5.dmp[13784]: file ''/tmp/dumps/crash_20231108132907_5.dmp'', upload yes: ''CrashID=bp-911d79d9-ab9b-410d-b839-277442231108''
nov 08 13:29:08 athena crash_20231108132907_5.dmp[13784]: Finished uploading minidump (out-of-process): success = yes
nov 08 13:29:08 athena crash_20231108132907_5.dmp[13784]: response: CrashID=bp-911d79d9-ab9b-410d-b839-277442231108
nov 08 13:29:08 athena crash_20231108132907_5.dmp[13784]: file ''/tmp/dumps/crash_20231108132907_5.dmp'', upload yes: ''CrashID=bp-911d79d9-ab9b-410d-b839-277442231108''
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Launch steam by clicking the app menu icon.
2. Steam fails to launch

### Expected behavior
Steam launches

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
 - host os: `Linux 6.6.0, NixOS, 23.11 (Tapir), 23.11.20231104.85f1ba3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/266260
