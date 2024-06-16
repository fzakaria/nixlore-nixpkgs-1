From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SteamVR crashes
Date: Sun, 16 Jun 2024 21:18:59 +0000
Message-ID: <276835.c2171891173@nixpkgs.nixlore.dev>
In-Reply-To: <276835@nixpkgs.nixlore.dev>
References: <276835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276835#issuecomment-2171891173
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

vrcompositor-linux.txt:
```
vrenv.sh[114188]: VRCOMPOSITOR_LD_LIBRARY_PATH=/home/user/home/.local/share/Steam/steamapps/common/SteamVR/bin/linux64:/home/user/home/.local/share/Steam/steamapps/common/SteamVR/bin/linux64/qt/lib:/home/user/home/.local/share/Steam/steamapps/common/SteamVR/bin/linux64:/home/user/.steam/root/ubuntu12_32/steam-runtime/pinned_libs_32:/home/user/.steam/root/ubuntu12_32/steam-runtime/pinned_libs_64:/lib64:/lib32:/steamrt/amd64/lib/x86_64-linux-gnu:/steamrt/amd64/lib:/steamrt/amd64/usr/lib/x86_64-linux-gnu:/steamrt/amd64/usr/lib:/steamrt/i386/lib/i386-linux-gnu:/steamrt/i386/lib:/steamrt/i386/usr/lib/i386-linux-gnu:/steamrt/i386/usr/lib:/run/opengl-driver/lib:/run/opengl-driver-32/lib:/nix/store/g29km1srdqrvyvlq7mnkkji4w1ay0i98-pipewire-1.0.5-jack/lib:/lib:/lib32:/run/opengl-driver/lib:/run/opengl-driver-32/lib:/nix/store/35pq4hr29c3sl79lgfwgsvd9nwzyp4am-glibc-2.39-5/lib:/home/user/.steam/root/ubuntu12_32/steam-runtime/lib/i386-linux-gnu:/home/user/.steam/root/ubuntu12_32/steam-runtime/usr/lib/i386-linux-gnu:/home/user/.steam/root/ubuntu12_32/steam-runtime/lib/x86_64-linux-gnu:/home/user/.steam/root/ubuntu12_32/steam-runtime/usr/lib/x86_64-linux-gnu:/home/user/.steam/root/ubuntu12_32/steam-runtime/lib:/home/user/.steam/root/ubuntu12_32/steam-runtime/usr/lib
vrenv.sh[114188]: exec /home/user/home/.local/share/Steam/steamapps/common/SteamVR/bin/linux64/vrcompositor-launcher.sh
vrcompositor-launcher.sh[114188]: Detected scout LDLP runtime.
vrcompositor-launcher.sh[114188]: exec /home/user/home/.local/share/Steam/steamapps/common/SteamVR/bin/linux64/vrcompositor-launcher
Using vrcompositor capability proxy
Failed to raise ambient cap
Launching /home/user/home/.local/share/Steam/steamapps/common/SteamVR/bin/linux64/vrcompositor
Using breakpad crash handler
Setting breakpad minidump AppID = 250820
Forcing breakpad minidump interfaces to load
Looking up breakpad interfaces from steamclient
Calling BreakpadMiniDumpSystemInit
06/16 13:29:48 minidumps folder is set to /tmp/dumps
06/16 13:29:48 Init: Installing breakpad exception handler for appid(250820)/version(2.6.2)/tid(114188)
crash_20240616132949_2.dmp[114239]: Uploading dump (out-of-process)
/tmp/dumps/crash_20240616132949_2.dmp
crash_20240616132949_2.dmp[114239]: Finished uploading minidump (out-of-process): success = no
crash_20240616132949_2.dmp[114239]: error: SSL peer certificate or SSH remote key was not OK
crash_20240616132949_2.dmp[114239]: file ''/tmp/dumps/crash_20240616132949_2.dmp'', upload no: ''SSL peer certificate or SSH remote key was not OK''
```
Seems like `journalctl --user` shows that vrcompositor dumps core, but doesn't tell me why.
```
Jun 16 13:29:49 nixos crash_20240616132949_2.dmp[114239]: Uploading dump (out-of-process)
                                                          /tmp/dumps/crash_20240616132949_2.dmp
Jun 16 13:29:49 nixos crash_20240616132949_2.dmp[114239]: Finished uploading minidump (out-of-process): success = no
Jun 16 13:29:49 nixos crash_20240616132949_2.dmp[114239]: error: SSL peer certificate or SSH remote key was not OK
Jun 16 13:29:49 nixos crash_20240616132949_2.dmp[114239]: file ''/tmp/dumps/crash_20240616132949_2.dmp'', upload no: ''SSL peer certificate or SSH remote key was not OK''
Jun 16 13:29:49 nixos systemd-coredump[114242]: [🡕] Process 114188 (vrcompositor) of user 1000 dumped core.
                                                
                                                Module /nix/store/wl8lnbbg92z1kbg395yfhqqy5r8x40zj-libxcb-1.16/lib/libxcb-dri2.so.0.0.0 without build-id.
                                                Module /nix/store/l1b9n31pa6984zr5yyd17j5nm1bzyykr-bzip2-1.0.8/lib/libbz2.so.1.0.8 without build-id.
                                                Module /nix/store/n46w7nzp8sqx0qhxi0xciyscpjz4ffvc-xz-5.4.6/lib/liblzma.so.5.4.6 without build-id.
<snip>
```
I see some other vr logs failing to connect to the vrcompositor pipe / IPC, but don't know why. E.g. vrstartup.txt:
```
Sun Jun 16 2024 20:29:41.976596 [Info] - vrstartup 2.6.2 startup with PID=113960, config=/home/user/home/.local/share/Steam/config, runtime=/home/user/home/.local/share/Steam/steamapps/common/SteamVR, arch=linux64
Sun Jun 16 2024 20:29:41.993095 [Info] - Reset Runtime based on Executable: /home/user/home/.local/share/Steam/steamapps/common/SteamVR/bin/linux64
Sun Jun 16 2024 20:29:41.993125 [Info] - New Runtime: /home/user/home/.local/share/Steam/steamapps/common/SteamVR
Sun Jun 16 2024 20:29:41.993976 [Error] - Failed to associate URI: mime registration failed for steamvr
Sun Jun 16 2024 20:29:46.131732 [Info] - VR_Init error, exiting: Shared IPC Compositor Invalid Connect Response (307)
```
