From: "drakon64" <drakon64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `gamescope`: `bwrap: Can't chdir to /etc/nixos/desktop: No such file or directory`
Date: Sat, 09 Mar 2024 18:34:01 +0000
Message-ID: <293339.c1986943824@nixpkgs.nixlore.dev>
In-Reply-To: <293339@nixpkgs.nixlore.dev>
References: <293339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293339#issuecomment-1986943824
X-GitHub-Login: drakon64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interestingly I can't replicate this anymore (Steam still doesn't work within Gamescope, but it's a separate issue).

However, I get this error when trying to launch Steam games with Gamescope added through the launch options (in this example, GTA V):
```
[adamc@desktop:~]$ steam
steam.sh[23138]: Running Steam on nixos 23.11 64-bit
steam.sh[23138]: STEAM_RUNTIME is enabled automatically
setup.sh[23216]: Steam runtime environment up-to-date!
steam-runtime-identify-library-abi: Failed to execute child process "/sbin/ldconfig" (No such file or directory)
run.sh[23228]: steam-runtime-identify-library-abi --ldconfig-paths failed, falling back to ldconfig
run.sh[23228]: Warning: An unexpected error occurred while executing "/sbin/ldconfig -XNv", the exit status was 127
steam.sh[23138]: Steam client's requirements are satisfied
tid(23254) burning pthread_key_t == 0 so we never use it
[2024-03-09 18:28:02] Startup - updater built Feb 29 2024 00:39:10
[2024-03-09 18:28:02] Startup - Steam Client launched with: '/home/adamc/.local/share/Steam/ubuntu12_32/steam'
03/09 18:28:02 Init: Installing breakpad exception handler for appid(steam)/version(1709168962)/tid(23254)
[2024-03-09 18:28:02] Loading cached metrics from disk (/home/adamc/.local/share/Steam/package/steam_client_metrics.bin)
[2024-03-09 18:28:02] Using the following download hosts for Public, Realm steamglobal
[2024-03-09 18:28:02] 1. https://client-update.akamai.steamstatic.com, /, Realm 'steamglobal', weight was 1000, source = 'update_hosts_cached.vdf'
[2024-03-09 18:28:02] 2. https://cdn.cloudflare.steamstatic.com, /client/, Realm 'steamglobal', weight was 1, source = 'update_hosts_cached.vdf'
[2024-03-09 18:28:02] 3. https://cdn.steamstatic.com, /client/, Realm 'steamglobal', weight was 1, source = 'baked in'
[2024-03-09 18:28:02] Verifying installation...
[2024-03-09 18:28:02] Verification complete
UpdateUI: skip show logo
Steam logging initialized: directory: /home/adamc/.local/share/Steam/logs

/nix/store/6jccsbgsxjvyydl25x2hx6hrfmyqd0wf-dconf-0.40.0-lib/lib/gio/modules/libdconfsettings.so: wrong ELF class: ELFCLASS64
Failed to load module: /nix/store/6jccsbgsxjvyydl25x2hx6hrfmyqd0wf-dconf-0.40.0-lib/lib/gio/modules/libdconfsettings.so
/nix/store/12f3im03452yq37baczijjxdwcb1nfxf-gvfs-1.52.2/lib/gio/modules/libgvfsdbus.so: wrong ELF class: ELFCLASS64
Failed to load module: /nix/store/12f3im03452yq37baczijjxdwcb1nfxf-gvfs-1.52.2/lib/gio/modules/libgvfsdbus.so
XRRGetOutputInfo Workaround: initialized with override: 0 real: 0xf048e7b0
XRRGetCrtcInfo Workaround: initialized with override: 0 real: 0xf048cfa0
steamwebhelper.sh[23261]: === Sat  9 Mar 18:28:03 GMT 2024 ===
steamwebhelper.sh[23261]: Starting steamwebhelper under bootstrap sniper steam runtime at /home/adamc/.local/share/Steam/ubuntu12_64/steam-runtime-sniper
CAppInfoCacheReadFromDiskThread took 111 milliseconds to initialize
Steam Runtime Launch Service: starting steam-runtime-launcher-service
Steam Runtime Launch Service: steam-runtime-launcher-service is running pid 23372
bus_name=com.steampowered.PressureVessel.LaunchAlongsideSteam
Vulkan missing requested extension 'VK_KHR_surface'.
Vulkan missing requested extension 'VK_KHR_xlib_surface'.
BInit - Unable to initialize Vulkan!
steamwebhelper.sh[23583]: === Sat  9 Mar 18:28:13 GMT 2024 ===
steamwebhelper.sh[23583]: Starting steamwebhelper under bootstrap sniper steam runtime at /home/adamc/.local/share/Steam/ubuntu12_64/steam-runtime-sniper
BRefreshApplicationsInLibrary 1: 1ms
BuildCompleteAppOverviewChange: 474 apps
RegisterForAppOverview 1: 9ms
RegisterForAppOverview 2: 10ms
x86_64-linux-gnu-capsule-capture-libs: warning: Dependencies of libnvidia-pkcs11.so.545.29.02 not found, ignoring: Missing dependencies: Could not find "libcrypto.so.1.1" in LD_LIBRARY_PATH "/home/adamc/.local/share/Steam/ubuntu12_32:/home/adamc/.local/share/Steam/ubuntu12_32/panorama:/lib64:/lib32:/steamrt/amd64/lib/x86_64-linux-gnu:/steamrt/amd64/lib:/steamrt/amd64/usr/lib/x86_64-linux-gnu:/steamrt/amd64/usr/lib:/steamrt/i386/lib/i386-linux-gnu:/steamrt/i386/lib:/steamrt/i386/usr/lib/i386-linux-gnu:/steamrt/i386/usr/lib:/run/opengl-driver/lib:/run/opengl-driver-32/lib", ld.so.cache, DT_RUNPATH or fallback /lib:/usr/lib
x86_64-linux-gnu-capsule-capture-libs: warning: Dependencies of libnvidia-pkcs11.so.545.29.02 not found, ignoring: Missing dependencies: Could not find "libcrypto.so.1.1" in LD_LIBRARY_PATH "/home/adamc/.local/share/Steam/ubuntu12_32:/home/adamc/.local/share/Steam/ubuntu12_32/panorama:/lib64:/lib32:/steamrt/amd64/lib/x86_64-linux-gnu:/steamrt/amd64/lib:/steamrt/amd64/usr/lib/x86_64-linux-gnu:/steamrt/amd64/usr/lib:/steamrt/i386/lib/i386-linux-gnu:/steamrt/i386/lib:/steamrt/i386/usr/lib/i386-linux-gnu:/steamrt/i386/usr/lib:/run/opengl-driver/lib:/run/opengl-driver-32/lib", ld.so.cache, DT_RUNPATH or fallback /lib:/usr/lib
x86_64-linux-gnu-capsule-capture-libs: warning: Dependencies of libnvidia-pkcs11.so.545.29.02 not found, ignoring: Missing dependencies: Could not find "libcrypto.so.1.1" in LD_LIBRARY_PATH "/home/adamc/.local/share/Steam/ubuntu12_32:/home/adamc/.local/share/Steam/ubuntu12_32/panorama:/lib64:/lib32:/steamrt/amd64/lib/x86_64-linux-gnu:/steamrt/amd64/lib:/steamrt/amd64/usr/lib/x86_64-linux-gnu:/steamrt/amd64/usr/lib:/steamrt/i386/lib/i386-linux-gnu:/steamrt/i386/lib:/steamrt/i386/usr/lib/i386-linux-gnu:/steamrt/i386/usr/lib:/run/opengl-driver/lib:/run/opengl-driver-32/lib", ld.so.cache, DT_RUNPATH or fallback /lib:/usr/lib
pressure-vessel-wrap[24583]: W: "/run/current-system/sw/bin/getent" is unlikely to appear in "/run/host"
pressure-vessel-wrap[24583]: W: Found more than one possible libdrm data directory from provider
/nix/store/6jccsbgsxjvyydl25x2hx6hrfmyqd0wf-dconf-0.40.0-lib/lib/gio/modules/libdconfsettings.so: undefined symbol: g_assertion_message_cmpint
Failed to load module: /nix/store/6jccsbgsxjvyydl25x2hx6hrfmyqd0wf-dconf-0.40.0-lib/lib/gio/modules/libdconfsettings.so
/nix/store/12f3im03452yq37baczijjxdwcb1nfxf-gvfs-1.52.2/lib/gvfs/libgvfscommon.so: undefined symbol: g_task_set_source_tag
Failed to load module: /nix/store/12f3im03452yq37baczijjxdwcb1nfxf-gvfs-1.52.2/lib/gio/modules/libgioremote-volume-monitor.so
/nix/store/12f3im03452yq37baczijjxdwcb1nfxf-gvfs-1.52.2/lib/gvfs/libgvfscommon.so: undefined symbol: g_task_set_source_tag
Failed to load module: /nix/store/12f3im03452yq37baczijjxdwcb1nfxf-gvfs-1.52.2/lib/gio/modules/libgvfsdbus.so
/nix/store/kh9ciwf6bmyy4hjfb65h1381b4x5vgb7-glib-networking-2.78.0/lib/gio/modules/libgiognomeproxy.so: undefined symbol: g_task_get_source_tag
Failed to load module: /nix/store/kh9ciwf6bmyy4hjfb65h1381b4x5vgb7-glib-networking-2.78.0/lib/gio/modules/libgiognomeproxy.so
/nix/store/kh9ciwf6bmyy4hjfb65h1381b4x5vgb7-glib-networking-2.78.0/lib/gio/modules/libgiolibproxy.so: undefined symbol: g_task_get_source_tag
Failed to load module: /nix/store/kh9ciwf6bmyy4hjfb65h1381b4x5vgb7-glib-networking-2.78.0/lib/gio/modules/libgiolibproxy.so
/nix/store/kh9ciwf6bmyy4hjfb65h1381b4x5vgb7-glib-networking-2.78.0/lib/gio/modules/libgiognutls.so: undefined symbol: g_source_set_static_name
Failed to load module: /nix/store/kh9ciwf6bmyy4hjfb65h1381b4x5vgb7-glib-networking-2.78.0/lib/gio/modules/libgiognutls.so
fsync: up and running.
Fossilize INFO: Setting autogroup scheduling.
/bin/sh\0-c\0gamescope -e -w 1920 -h 1080 -W 3840 -H 2160 -F nis -- /home/adamc/.local/share/Steam/ubuntu12_32/reaper SteamLaunch AppId=271590 -- /home/adamc/.local/share/Steam/ubuntu12_32/steam-launch-wrapper -- '/home/adamc/.local/share/Steam/steamapps/common/SteamLinuxRuntime_sniper'/_v2-entry-point --verb=waitforexitandrun -- '/home/adamc/.local/share/Steam/steamapps/common/Proton - Experimental'/proton waitforexitandrun  '/home/adamc/.local/share/Steam/steamapps/common/Grand Theft Auto V/PlayGTAV.exe'\0
chdir "/home/adamc/.local/share/Steam/steamapps/common/Grand Theft Auto V"
ERROR: ld.so: object '/home/adamc/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
ERROR: ld.so: object '/home/adamc/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
ERROR: ld.so: object '/home/adamc/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
ERROR: ld.so: object '/home/adamc/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
No CAP_SYS_NICE, falling back to regular-priority compute and threads.
Performance will be affected.
wlserver: [backend/headless/backend.c:68] Creating headless backend
vulkan: selecting physical device 'NVIDIA GeForce RTX 3090': queue family 2
vulkan: physical device supports DRM format modifiers
Fossilize INFO: Overriding serialization path: "/home/adamc/.local/share/Steam/steamapps/shadercache/271590/fozpipelinesv6/steamapprun_pipeline_cache".
vulkan: vkGetPhysicalDeviceFormatProperties2 returned zero modifiers for DRM format 0x3231564E (VkResult: 0)
vulkan: vkGetPhysicalDeviceFormatProperties2 returned zero modifiers for DRM format 0x38344241 (VkResult: 0)
vulkan: vkGetPhysicalDeviceFormatProperties2 returned zero modifiers for DRM format 0x38344258 (VkResult: 0)
vulkan: supported DRM formats for sampling usage:
vulkan:   AR24 (0x34325241)
vulkan:   XR24 (0x34325258)
vulkan:   AB24 (0x34324241)
vulkan:   XB24 (0x34324258)
vulkan:   AB4H (0x48344241)
vulkan:   XB4H (0x48344258)
vulkan:   AB30 (0x30334241)
vulkan:   XB30 (0x30334258)
vulkan:   AR30 (0x30335241)
vulkan:   XR30 (0x30335258)
wlserver: Running compositor on wayland display 'gamescope-0'
wlserver: [backend/headless/backend.c:16] Starting headless backend
wlserver: [xwayland/server.c:108] Starting Xwayland on :2
ERROR: ld.so: object '/home/adamc/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
Xwayland: symbol lookup error: /nix/store/51vn1p2ifxbxl0y833n5xj77akn7snia-libkrb5-1.20.2/lib/libcom_err.so.3: undefined symbol: k5_os_mutex_destroy, version krb5support_0_MIT
wlserver: [xwayland/server.c:270] Xwayland startup failed, not setting up xwm
```

Launch options:
`gamescope -e --expose-wayland -w 1920 -h 1080 -W 3840 -H 2160 -F nis -- %command%`
