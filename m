From: "r3n3gad3p3arl" <r3n3gad3p3arl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam games fail to launch
Date: Wed, 27 Dec 2023 03:50:01 +0000
Message-ID: <276755.c1869922384@nixpkgs.nixlore.dev>
In-Reply-To: <276755@nixpkgs.nixlore.dev>
References: <276755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276755#issuecomment-1869922384
X-GitHub-Login: r3n3gad3p3arl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it's related to #273064

Yes, I get that error as well. I've got a full log of launching Steam and trying to open a game here.

```
steam.sh[781811]: Running Steam on nixos 24.05 64-bit
steam.sh[781811]: STEAM_RUNTIME is enabled automatically
setup.sh[781889]: Steam runtime environment up-to-date!
steam.sh[781811]: Steam client's requirements are satisfied
[2023-12-26 20:29:11] Startup - updater built Dec  8 2023 00:32:59
[2023-12-26 20:29:11] Startup - Steam Client launched with: '/home/meow/.local/share/Steam/ubuntu12_32/steam'
12/26 20:29:11 Init: Installing breakpad exception handler for appid(steam)/version(1702079146)/tid(781943)
Looks like steam didn't shutdown cleanly, scheduling immediate update check
[2023-12-26 20:29:11] Loading cached metrics from disk (/home/meow/.local/share/Steam/package/steam_client_metrics.bin)
[2023-12-26 20:29:11] Using the following download hosts for Public, Realm steamglobal
[2023-12-26 20:29:11] 1. https://client-update.akamai.steamstatic.com, /, Realm 'steamglobal', weight was 1000, source = 'update_hosts_cached.vdf'
[2023-12-26 20:29:11] 2. https://cdn.cloudflare.steamstatic.com, /client/, Realm 'steamglobal', weight was 1, source = 'update_hosts_cached.vdf'
[2023-12-26 20:29:11] 3. https://cdn.steamstatic.com, /client/, Realm 'steamglobal', weight was 1, source = 'baked in'
[2023-12-26 20:29:11] Checking for update on startup
[2023-12-26 20:29:11] Checking for available updates...
[2023-12-26 20:29:11] Downloading manifest: https://client-update.akamai.steamstatic.com/steam_client_ubuntu12
[2023-12-26 20:29:11] Manifest download: send request
[2023-12-26 20:29:11] Manifest download: waiting for download to finish
[2023-12-26 20:29:12] Manifest download: finished
[2023-12-26 20:29:12] Download skipped: /steam_client_ubuntu12 version 1702079146, installed version 1702079146, existing pending version 0
[2023-12-26 20:29:12] Nothing to do
[2023-12-26 20:29:12] Verifying installation...
[2023-12-26 20:29:12] Performing checksum verification of executable files
[2023-12-26 20:29:13] Verification complete

Steam logging initialized: directory: /home/meow/.local/share/Steam/logs

XRRGetOutputInfo Workaround: initialized with override: 0 real: 0xe9fa57b0
XRRGetCrtcInfo Workaround: initialized with override: 0 real: 0xe9fa3fa0
steamwebhelper.sh[781997]: Runtime for steamwebhelper: defaulting to /home/meow/.local/share/Steam/ubuntu12_64/steam-runtime-heavy
steamwebhelper.sh[781997]: glibc >= 2.34, partially disabling sandbox until CEF supports clone3()
CAppInfoCacheReadFromDiskThread took 28 milliseconds to initialize
Steam Runtime Launch Service: starting steam-runtime-launcher-service
Steam Runtime Launch Service: steam-runtime-launcher-service is running pid 782094
steam-runtime-launcher-service[782094]: E: Can't find session bus: Could not connect: No such file or directory

(steam:781943): libappindicator-WARNING **: 20:29:18.234: Unable to get the session bus: Could not connect: No such file or directory
Steam Runtime Launch Service: steam-runtime-launcher-service pid 782094 exited
Steam Runtime Launch Service: starting steam-runtime-launcher-service
Steam Runtime Launch Service: steam-runtime-launcher-service is running pid 782213
steam-runtime-launcher-service[782213]: E: Can't find session bus: Could not connect: No such file or directory
BRefreshApplicationsInLibrary 1: 0ms
BuildCompleteAppOverviewChange: 202 apps
RegisterForAppOverview 1: 10ms
RegisterForAppOverview 2: 10ms
Steam Runtime Launch Service: steam-runtime-launcher-service pid 782213 exited
Steam Runtime Launch Service: starting steam-runtime-launcher-service
Steam Runtime Launch Service: steam-runtime-launcher-service is running pid 782392
steam-runtime-launcher-service[782392]: E: Can't find session bus: Could not connect: No such file or directory
Steam Runtime Launch Service: steam-runtime-launcher-service pid 782392 exited
Steam Runtime Launch Service: steam-runtime-launcher-service keeps crashing on startup, disabling
[2023-12-26 20:31:17] Background update loop checking for update. . .
[2023-12-26 20:31:17] Checking for available updates...
[2023-12-26 20:31:17] Downloading manifest: https://client-update.akamai.steamstatic.com/steam_client_ubuntu12?t=800087628
[2023-12-26 20:31:17] Manifest download: send request
[2023-12-26 20:31:17] Manifest download: waiting for download to finish
[2023-12-26 20:31:19] Manifest download: finished
[2023-12-26 20:31:19] Download skipped by HTTP 304 Not Modified
[2023-12-26 20:31:19] Nothing to do
/bin/sh\0-c\0/home/meow/.local/share/Steam/ubuntu12_32/reaper SteamLaunch AppId=363970 -- /home/meow/.local/share/Steam/ubuntu12_32/steam-launch-wrapper -- '/home/meow/.local/share/Steam/steamapps/common/SteamLinuxRuntime_sniper'/_v2-entry-point --verb=waitforexitandrun -- '/home/meow/.local/share/Steam/steamapps/common/Proton - Experimental'/proton waitforexitandrun  '/home/meow/.local/share/Steam/steamapps/common/Clicker Heroes/Clicker Heroes.exe'\0
chdir "/home/meow/.local/share/Steam/steamapps/common/Clicker Heroes"
ERROR: ld.so: object '/home/meow/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
ERROR: ld.so: object '/home/meow/.local/share/Steam/ubuntu12_64/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS64): ignored.
ERROR: ld.so: object '/home/meow/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
ERROR: ld.so: object '/home/meow/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
ERROR: ld.so: object '/home/meow/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
x86_64-linux-gnu-capsule-capture-libs: warning: Dependencies of libnvidia-pkcs11.so.545.29.06 not found, ignoring: Missing dependencies: Could not find "libcrypto.so.1.1" in LD_LIBRARY_PATH "/lib64:/lib32:/steamrt/amd64/lib/x86_64-linux-gnu:/steamrt/amd64/lib:/steamrt/amd64/usr/lib/x86_64-linux-gnu:/steamrt/amd64/usr/lib:/steamrt/i386/lib/i386-linux-gnu:/steamrt/i386/lib:/steamrt/i386/usr/lib/i386-linux-gnu:/steamrt/i386/usr/lib:/run/opengl-driver/lib:/run/opengl-driver-32/lib:/nix/store/kaql9lcb0k3v42gqqdwn39c1332f6kzx-pipewire-1.0.0-jack/lib:/lib:/lib32:/run/opengl-driver/lib:/run/opengl-driver-32/lib:/nix/store/9y8pmvk8gdwwznmkzxa6pwyah52xy3nk-glibc-2.38-27/lib:/home/meow/.local/share/Steam/steamapps/common/Clicker Heroes", ld.so.cache, DT_RUNPATH or fallback /lib:/usr/lib
x86_64-linux-gnu-capsule-capture-libs: warning: Dependencies of libnvidia-pkcs11.so.545.29.06 not found, ignoring: Missing dependencies: Could not find "libcrypto.so.1.1" in LD_LIBRARY_PATH "/lib64:/lib32:/steamrt/amd64/lib/x86_64-linux-gnu:/steamrt/amd64/lib:/steamrt/amd64/usr/lib/x86_64-linux-gnu:/steamrt/amd64/usr/lib:/steamrt/i386/lib/i386-linux-gnu:/steamrt/i386/lib:/steamrt/i386/usr/lib/i386-linux-gnu:/steamrt/i386/usr/lib:/run/opengl-driver/lib:/run/opengl-driver-32/lib:/nix/store/kaql9lcb0k3v42gqqdwn39c1332f6kzx-pipewire-1.0.0-jack/lib:/lib:/lib32:/run/opengl-driver/lib:/run/opengl-driver-32/lib:/nix/store/9y8pmvk8gdwwznmkzxa6pwyah52xy3nk-glibc-2.38-27/lib:/home/meow/.local/share/Steam/steamapps/common/Clicker Heroes", ld.so.cache, DT_RUNPATH or fallback /lib:/usr/lib
x86_64-linux-gnu-capsule-capture-libs: warning: Dependencies of libnvidia-pkcs11.so.545.29.06 not found, ignoring: Missing dependencies: Could not find "libcrypto.so.1.1" in LD_LIBRARY_PATH "/lib64:/lib32:/steamrt/amd64/lib/x86_64-linux-gnu:/steamrt/amd64/lib:/steamrt/amd64/usr/lib/x86_64-linux-gnu:/steamrt/amd64/usr/lib:/steamrt/i386/lib/i386-linux-gnu:/steamrt/i386/lib:/steamrt/i386/usr/lib/i386-linux-gnu:/steamrt/i386/usr/lib:/run/opengl-driver/lib:/run/opengl-driver-32/lib:/nix/store/kaql9lcb0k3v42gqqdwn39c1332f6kzx-pipewire-1.0.0-jack/lib:/lib:/lib32:/run/opengl-driver/lib:/run/opengl-driver-32/lib:/nix/store/9y8pmvk8gdwwznmkzxa6pwyah52xy3nk-glibc-2.38-27/lib:/home/meow/.local/share/Steam/steamapps/common/Clicker Heroes", ld.so.cache, DT_RUNPATH or fallback /lib:/usr/lib
pressure-vessel-wrap[782605]: W: "/run/current-system/sw/bin/getent" is unlikely to appear in "/run/host"
pressure-vessel-wrap[782605]: W: Found more than one possible libdrm data directory from provider
bwrap: Can't find source path /tmp/dbus-u5BptGucVT: No such file or directory
Uploaded AppInterfaceStats to Steam
```

> are you running intel, amd, or nvidia?

I am on a laptop with Intel and Nvidia graphics.

> is your `services.xserver.videoDrivers` set appropriately?

I have set up PRIME offloading as shown in the NixOS wiki. I have tried to launch both with and without offloading, neither has worked.

> are you able to play native games (e.g. dota2?)?

I just tried opening Quaver and AdVenture Capitalist (native Linux games) and they both worked! So it's only Windows games giving me trouble...
