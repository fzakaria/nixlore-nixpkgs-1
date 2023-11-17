From: "Thiago-Assis-T" <Thiago-Assis-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam fails to launch
Date: Fri, 17 Nov 2023 22:04:14 +0000
Message-ID: <266260.c1817171321@nixpkgs.nixlore.dev>
In-Reply-To: <266260@nixpkgs.nixlore.dev>
References: <266260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266260#issuecomment-1817171321
X-GitHub-Login: Thiago-Assis-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> I'm also getting this problem, I believe it may have something to do with Wayland as under X11 on the exact same system I still get that error however Steam opens properly.
> 
> Wayland output:
> 
> ```
> steam.sh[2884]: Running Steam on nixos 23.05 64-bit
> steam.sh[2884]: STEAM_RUNTIME is enabled automatically
> setup.sh[2963]: Steam runtime environment up-to-date!
> steam-runtime-identify-library-abi: Failed to execute child process "/sbin/ldconfig" (No such file or directory)
> run.sh[2976]: steam-runtime-identify-library-abi --ldconfig-paths failed, falling back to ldconfig
> run.sh[2976]: Warning: An unexpected error occurred while executing "/sbin/ldconfig -XNv", the exit status was 127
> steam.sh[2884]: Steam client's requirements are satisfied
> ```
> 
> X11 Output:
> 
> ```
> steam.sh[6855]: Running Steam on nixos 23.05 64-bit
> steam.sh[6855]: STEAM_RUNTIME is enabled automatically
> setup.sh[6933]: Steam runtime environment up-to-date!
> steam-runtime-identify-library-abi: Failed to execute child process "/sbin/ldconfig" (No such file or directory)
> run.sh[6945]: steam-runtime-identify-library-abi --ldconfig-paths failed, falling back to ldconfig
> run.sh[6945]: Warning: An unexpected error occurred while executing "/sbin/ldconfig -XNv", the exit status was 127
> steam.sh[6855]: Steam client's requirements are satisfied
> [2023-11-16 13:29:40] Startup - updater built Nov 16 2023 01:53:59
> [2023-11-16 13:29:40] Startup - Steam Client launched with: '/home/poacher/.local/share/Steam/ubuntu12_32/steam'
> 11/16 13:29:40 Init: Installing breakpad exception handler for appid(steam)/version(1700100828)/tid(6971)
> [2023-11-16 13:29:40] Loading cached metrics from disk (/home/poacher/.local/share/Steam/package/steam_client_metrics.bin)
> [2023-11-16 13:29:40] Using the following download hosts for Public, Realm steamglobal
> [2023-11-16 13:29:40] 1. https://client-update.akamai.steamstatic.com, /, Realm 'steamglobal', weight was 1000, source = 'update_hosts_cached.vdf'
> [2023-11-16 13:29:40] 2. https://cdn.cloudflare.steamstatic.com, /client/, Realm 'steamglobal', weight was 1, source = 'update_hosts_cached.vdf'
> [2023-11-16 13:29:40] 3. https://cdn.steamstatic.com, /client/, Realm 'steamglobal', weight was 1, source = 'baked in'
> [2023-11-16 13:29:40] Verifying installation...
> [2023-11-16 13:29:40] Verification complete
> 
> Steam logging initialized: directory: /home/poacher/.local/share/Steam/logs
> 
> /nix/store/x9qfmhmxbj4svhw7y656afs7vijb958k-dconf-0.40.0-lib/lib/gio/modules/libdconfsettings.so: wrong ELF class: ELFCLASS64
> Failed to load module: /nix/store/x9qfmhmxbj4svhw7y656afs7vijb958k-dconf-0.40.0-lib/lib/gio/modules/libdconfsettings.so
> XRRGetOutputInfo Workaround: initialized with override: 0 real: 0xe98936b0
> XRRGetCrtcInfo Workaround: initialized with override: 0 real: 0xe9891f80
> steamwebhelper.sh[6993]: Runtime for steamwebhelper: defaulting to /home/poacher/.local/share/Steam/ubuntu12_64/steam-runtime-heavy
> steamwebhelper.sh[6993]: glibc >= 2.34, partially disabling sandbox until CEF supports clone3()
> CAppInfoCacheReadFromDiskThread took 72 milliseconds to initialize
> Steam Runtime Launch Service: starting steam-runtime-launcher-service
> Steam Runtime Launch Service: steam-runtime-launcher-service is running pid 7116
> bus_name=com.steampowered.PressureVessel.LaunchAlongsideSteam
> BRefreshApplicationsInLibrary 1: 0ms
> BuildCompleteAppOverviewChange: 355 apps
> RegisterForAppOverview 1: 56ms
> RegisterForAppOverview 2: 57ms
> ```

Can confirm, i hadn't thought about that, but after what you said, I ran setam with env -u WAYLAND_DISPLAY so it would fall back to xwayland, and it lauched no problems through xwayland


edit: Actually, I got stuck on downloading user data...
