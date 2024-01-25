From: "kuprTheMan" <kuprTheMan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Steam crashes on launch
Date: Thu, 25 Jan 2024 11:40:33 +0000
Message-ID: <283746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283746
X-GitHub-Login: kuprTheMan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
```console
steam.sh[6511]: Running Steam on nixos 24.05 64-bit
steam.sh[6511]: STEAM_RUNTIME is enabled automatically
setup.sh[6589]: Steam runtime environment up-to-date!
steam.sh[6511]: Steam client's requirements are satisfied
tid(6643) burning pthread_key_t == 0 so we never use it
[2024-01-25 14:28:44] Startup - updater built Jan 13 2024 00:51:43
[2024-01-25 14:28:44] Startup - Steam Client launched with: '/home/kuper/.local/share/Steam/ubuntu12_32/steam'
01/25 14:28:44 Init: Installing breakpad exception handler for appid(steam)/version(1705108172)/tid(6643)
[2024-01-25 14:28:44] Loading cached metrics from disk (/home/kuper/.local/share/Steam/package/steam_client_metrics.bin)
[2024-01-25 14:28:44] Failed to load cached hosts file (File 'update_hosts_cached.vdf' not found), using defaults
[2024-01-25 14:28:44] Using the following download hosts for Public, Realm steamglobal
[2024-01-25 14:28:44] 1. https://cdn.steamstatic.com, /client/, Realm 'steamglobal', weight was 1, source = 'baked in'
[2024-01-25 14:28:44] Verifying installation...
[2024-01-25 14:28:44] Verification complete

Steam logging initialized: directory: /home/kuper/.local/share/Steam/logs

XRRGetOutputInfo Workaround: initialized with override: 0 real: 0xf0cc47c0
XRRGetCrtcInfo Workaround: initialized with override: 0 real: 0xf0cc2fa0
steamwebhelper.sh[7085]: Runtime for steamwebhelper: defaulting to /home/kuper/.local/share/Steam/ubuntu12_64/steam-runtime-heavy
steamwebhelper.sh[7085]: glibc >= 2.34, partially disabling sandbox until CEF supports clone3()
CAppInfoCacheReadFromDiskThread took 0 milliseconds to initialize
Steam Runtime Launch Service: starting steam-runtime-launcher-service
Steam Runtime Launch Service: steam-runtime-launcher-service is running pid 7173
bus_name=com.steampowered.PressureVessel.LaunchAlongsideSteam
src/steamUI/steamuisharedjscontroller.cpp (545) : Failed creating offscreen shared JS context
src/steamUI/steamuisharedjscontroller.cpp (545) : Failed creating offscreen shared JS context
01/25 14:29:34 Init: Installing breakpad exception handler for appid(steam)/version(1705108172)/tid(6643)
assert_20240125142934_28.dmp[7344]: Uploading dump (out-of-process)
/tmp/dumps/assert_20240125142934_28.dmp
assert_20240125142934_28.dmp[7344]: Finished uploading minidump (out-of-process): success = yes
assert_20240125142934_28.dmp[7344]: response: CrashID=bp-ec5a9d20-922a-4d0c-a3e8-371292240125
assert_20240125142934_28.dmp[7344]: file ''/tmp/dumps/assert_20240125142934_28.dmp'', upload yes: ''CrashID=bp-ec5a9d20-922a-4d0c-a3e8-371292240125''
[2024-01-25 14:31:10] Background update loop checking for update. . .
[2024-01-25 14:31:10] Checking for available updates...
[2024-01-25 14:31:10] Downloading manifest: https://cdn.steamstatic.com/client/steam_client_ubuntu12?t=58964695
[2024-01-25 14:31:10] Manifest download: send request
[2024-01-25 14:31:11] Manifest download: waiting for download to finish
[2024-01-25 14:31:12] Manifest download: finished
[2024-01-25 14:31:12] Download skipped: /client/steam_client_ubuntu12?t=58964695 version 1705108172, installed version 1705108172, existing pending version 0
[2024-01-25 14:31:12] Nothing to do
```

### Steps To Reproduce
Steps to reproduce the behavior:

1. Launch steam from terminal 


### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/74539640/ba9b826d-02dc-4267-aac1-6b980d68c8c8)

### Additional context
The options in the screenshot did not solve this problem.

Steam.nix
```console
{ pkgs, ... }: {
  programs.steam.enable = true;
  programs.gamescope.enable = true;
  environment.systemPackages = with pkgs; [
    (steam.override {
      extraPkgs = pkgs: with pkgs; [ pango harfbuzz libthai ];
    })
  ];
}

```


### Notify maintainers
@jagajaga
@jonringer


### Metadatat

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.72, NixOS, 24.05 (Uakari), 24.05.20240113.9b19f5e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/283746
