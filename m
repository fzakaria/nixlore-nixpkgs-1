From: "x10an14" <x10an14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam fails to launch
Date: Thu, 30 Nov 2023 18:55:07 +0000
Message-ID: <266260.c1834373214@nixpkgs.nixlore.dev>
In-Reply-To: <266260@nixpkgs.nixlore.dev>
References: <266260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266260#issuecomment-1834373214
X-GitHub-Login: x10an14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this the same issue?

steam invocation log
```
[2023-11-30 19:49:15] 0 x10an14@home-desktop:~/Documents/sr.ht/nix-configs
-> $ steam
steam.sh[1650962]: Running Steam on nixos 24.05 64-bit
steam.sh[1650962]: STEAM_RUNTIME is enabled automatically
setup.sh[1651040]: Steam runtime environment up-to-date!
steam-runtime-identify-library-abi: Failed to execute child process "/sbin/ldconfig" (No such file or directory)
run.sh[1651052]: steam-runtime-identify-library-abi --ldconfig-paths failed, falling back to ldconfig
run.sh[1651052]: Warning: An unexpected error occurred while executing "/sbin/ldconfig -XNv", the exit status was 127
steam.sh[1650962]: Steam client's requirements are satisfied
[2023-11-30 19:49:23] Startup - updater built Nov 29 2023 19:58:56
[2023-11-30 19:49:23] Startup - Steam Client launched with: '/home/x10an14/.local/share/Steam/ubuntu12_32/steam'
[2023-11-30 19:49:23] Opted in to client beta 'publicbeta' via beta file
You are in the 'publicbeta' client beta.
11/30 19:49:23 Init: Installing breakpad exception handler for appid(steam)/version(1701289036)/tid(1651078)
libGL error: DRI driver not from this Mesa build ('23.1.7' vs '23.1.9')
libGL error: failed to load driver: radeonsi
libGL error: DRI driver not from this Mesa build ('23.1.7' vs '23.1.9')
libGL error: failed to load driver: swrast
SteamUpdateUI: An X Error occurred
X Error of failed request:  BadValue (integer parameter out of range for operation)
Major opcode of failed request:  150 (GLX)
Minor opcode of failed request:  3 (X_GLXCreateContext)
Value in failed request:  0x0
Serial number of failed request:  45
xerror_handler: X failed, continuing
Looks like steam didn't shutdown cleanly, scheduling immediate update check
[2023-11-30 19:49:23] Loading cached metrics from disk (/home/x10an14/.local/share/Steam/package/steam_client_metrics.bin)
[2023-11-30 19:49:23] Using the following download hosts for Public, Realm steamglobal
[2023-11-30 19:49:23] 1. https://client-update.akamai.steamstatic.com, /, Realm 'steamglobal', weight was 1000, source = 'update_hosts_cached.vdf'
[2023-11-30 19:49:23] 2. https://cdn.cloudflare.steamstatic.com, /client/, Realm 'steamglobal', weight was 1, source = 'update_hosts_cached.vdf'
[2023-11-30 19:49:23] 3. https://cdn.steamstatic.com, /client/, Realm 'steamglobal', weight was 1, source = 'baked in'
[2023-11-30 19:49:23] Checking for update on startup
[2023-11-30 19:49:23] Checking for available updates...
[2023-11-30 19:49:23] Downloading manifest: https://client-update.akamai.steamstatic.com/steam_client_publicbeta_ubuntu12
[2023-11-30 19:49:23] Manifest download: send request
[2023-11-30 19:49:23] Manifest download: waiting for download to finish
[2023-11-30 19:49:24] Manifest download: finished
[2023-11-30 19:49:24] Download skipped: /steam_client_publicbeta_ubuntu12 version 1701289036, installed version 1701289036, existing pending version 0
[2023-11-30 19:49:24] Nothing to do
[2023-11-30 19:49:24] Verifying installation...
[2023-11-30 19:49:24] Performing checksum verification of executable files
[2023-11-30 19:49:24] Verification complete

Steam logging initialized: directory: /home/x10an14/.local/share/Steam/logs

/nix/store/74z0q6qcc86xrf5k95g398ydrvz7sa3m-dconf-0.40.0-lib/lib/gio/modules/libdconfsettings.so: wrong ELF class: ELFCLASS64
Failed to load module: /nix/store/74z0q6qcc86xrf5k95g398ydrvz7sa3m-dconf-0.40.0-lib/lib/gio/modules/libdconfsettings.so
XRRGetOutputInfo Workaround: initialized with override: 0 real: 0xf5f277b0
XRRGetCrtcInfo Workaround: initialized with override: 0 real: 0xf5f25fa0
libGL error: DRI driver not from this Mesa build ('23.1.7' vs '23.1.9')
libGL error: failed to load driver: radeonsi
libGL error: DRI driver not from this Mesa build ('23.1.7' vs '23.1.9')
libGL error: failed to load driver: swrast
crash_20231130194924_5.dmp[1651087]: Uploading dump (out-of-process)
/tmp/dumps/crash_20231130194924_5.dmp
/home/x10an14/.local/share/Steam/steam.sh: line 798: 1651078 Segmentation fault      (core dumped) "$STEAMROOT/$STEAMEXEPATH" "$@"
[2023-11-30 19:49:24] 0 x10an14@home-desktop:~/Documents/sr.ht/nix-configs
-> $ crash_20231130194924_5.dmp[1651087]: Finished uploading minidump (out-of-process): success = yes
crash_20231130194924_5.dmp[1651087]: response: CrashID=bp-3a7afa26-1fbd-4f48-95b7-0476f2231130
crash_20231130194924_5.dmp[1651087]: file ''/tmp/dumps/crash_20231130194924_5.dmp'', upload yes: ''CrashID=bp-3a7afa26-1fbd-4f48-95b7-0476f2231130''
^C
```
I just updated to "post 23.11" version of unstable:
```
nix run nixpkgs#nix-info -- -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.8, NixOS, 24.05 (Uakari), 24.05.20231129.85306ef`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos"`
 - channels(x10an14): `""`
 - nixpkgs: `/nix/store/sv86xgs5nm17i5b0kv14151f3yhv57cx-source`
```
Nixpkgs flake lock sha: `85306ef2470ba705c97ce72741d56e42d0264015`
