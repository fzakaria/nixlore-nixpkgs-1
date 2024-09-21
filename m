From: "yazoink" <yazoink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Steam fails to launch properly
Date: Sat, 21 Sep 2024 02:34:45 +0000
Message-ID: <343406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343406
X-GitHub-Login: yazoink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When attempting to launch Steam it comes up with "steamwebhelper, a critical Steam component, is not responding. The Steam UI will not be usable.  Click here for more information."

When running `steam` from the console it gives:
```console
steam.sh[86421]: Running Steam on nixos 24.11 64-bit
steam.sh[86421]: STEAM_RUNTIME is enabled automatically
setup.sh[86510]: Steam runtime environment up-to-date!
steam-runtime-identify-library-abi: Failed to execute child process ?/sbin/ldconfig? (No such file or directory)
run.sh[86522]: steam-runtime-identify-library-abi --ldconfig-paths failed, falling back to ldconfig
run.sh[86522]: Warning: An unexpected error occurred while executing "/sbin/ldconfig -XNv", the exit status was 127
steam.sh[86421]: Steam client's requirements are satisfied
[2024-09-21 12:35:40] Startup - updater built Sep 17 2024 20:02:19
[2024-09-21 12:35:40] Startup - Steam Client launched with: '/home/gene/.local/share/Steam/ubuntu12_32/steam' '-srt-logger-opened'
09/21 12:35:40 minidumps folder is set to /tmp/dumps
09/21 12:35:40 Init: Installing breakpad exception handler for appid(steam)/version(1726604483)/tid(86561)
Looks like steam didn't shutdown cleanly, scheduling immediate update check
[2024-09-21 12:35:40] Loading cached metrics from disk (/home/gene/.local/share/Steam/package/steam_client_metrics.bin)
[2024-09-21 12:35:40] Failed to load cached hosts file (File 'update_hosts_cached.vdf' not found), using defaults
[2024-09-21 12:35:40] Using the following download hosts for Public, Realm steamglobal
[2024-09-21 12:35:40] 1. https://client-update.steamstatic.com, /, Realm 'steamglobal', weight was 1, source = 'baked in'
[2024-09-21 12:35:40] Checking for update on startup
[2024-09-21 12:35:40] Checking for available updates...
[2024-09-21 12:35:40] Downloading manifest: https://client-update.steamstatic.com/steam_client_ubuntu12
[2024-09-21 12:35:40] Manifest download: send request
[2024-09-21 12:35:41] Manifest download: waiting for download to finish
[2024-09-21 12:35:41] Manifest download: finished
[2024-09-21 12:35:41] Download skipped: /steam_client_ubuntu12 version 1726604483, installed version 1726604483, existing pending version 0
[2024-09-21 12:35:41] Nothing to do
[2024-09-21 12:35:41] Verifying installation...
[2024-09-21 12:35:41] Performing checksum verification of executable files
[2024-09-21 12:35:41] Verification complete
UpdateUI: skip show logo
Steam logging initialized: directory: /home/gene/.local/share/Steam/logs

XRRGetOutputInfo Workaround: initialized with override: 0 real: 0xd9c10840
XRRGetCrtcInfo Workaround: initialized with override: 0 real: 0xd9c0f000
steamwebhelper.sh[86595]: Using supervisor /home/gene/.local/share/Steam/ubuntu12_32/steam-runtime/amd64/usr/bin/steam-runtime-supervisor
steamwebhelper.sh[86595]: Starting steamwebhelper under bootstrap sniper steam runtime via /home/gene/.local/share/Steam/ubuntu12_64/steam-runtime-sniper.sh
steamwebhelper.sh[86595]: Using CEF sandbox \(try with -no-cef-sandbox if this fails\)
steamwebhelper.sh[86595]: Starting steamwebhelper with Sniper steam runtime at /home/gene/.local/share/Steam/ubuntu12_64/steam-runtime-sniper/_v2-entry-point
Steam Runtime Launch Service: starting steam-runtime-launcher-service
Steam Runtime Launch Service: steam-runtime-launcher-service is running pid 86815
bus_name=com.steampowered.PressureVessel.LaunchAlongsideSteam
pressure-vessel-wrap[86622]: W: "/run/current-system/sw/bin/getent" is unlikely to appear in "/run/host"
pressure-vessel-wrap[86622]: W: Found more than one possible libdrm data directory from provider
pressure-vessel-wrap[86622]: N: Not replacing "/etc/profiles/per-user/gene/share/vulkan/implicit_layer.d" with tmpfs: Path "/etc" is reserved by the container framework
exec ./steamwebhelper -lang=en_US -cachedir=/home/gene/.local/share/Steam/config/htmlcache -steampid=86561 -buildid=1726604483 -steamid=0 -logdir=/home/gene/.local/share/Steam/logs -uimode=7 -startcount=0 -userdatadir=/home/gene/.local/share/Steam/config/cefdata -steamuniverse=Public -realm=Global -clientui=/home/gene/.local/share/Steam/clientui -steampath=/home/gene/.local/share/Steam/ubuntu12_32/steam -launcher=0 -no-restart-on-ui-mode-change --valve-enable-site-isolation --enable-smooth-scrolling --password-store=basic --log-file=/home/gene/.local/share/Steam/logs/cef_log.txt --disable-quick-menu --enable-features=PlatformHEVCDecoderSupport --disable-features=SpareRendererForSitePerProcess,DcheckIsFatal
steamwebhelper.sh[86956]: Using supervisor /home/gene/.local/share/Steam/ubuntu12_32/steam-runtime/amd64/usr/bin/steam-runtime-supervisor
steamwebhelper.sh[86956]: Starting steamwebhelper under bootstrap sniper steam runtime via /home/gene/.local/share/Steam/ubuntu12_64/steam-runtime-sniper.sh
steamwebhelper.sh[86956]: Using CEF sandbox \(try with -no-cef-sandbox if this fails\)
steamwebhelper.sh[86956]: Starting steamwebhelper with Sniper steam runtime at /home/gene/.local/share/Steam/ubuntu12_64/steam-runtime-sniper/_v2-entry-point
pressure-vessel-wrap[86982]: W: "/run/current-system/sw/bin/getent" is unlikely to appear in "/run/host"
pressure-vessel-wrap[86982]: W: Found more than one possible libdrm data directory from provider
pressure-vessel-wrap[86982]: N: Not replacing "/etc/profiles/per-user/gene/share/vulkan/implicit_layer.d" with tmpfs: Path "/etc" is reserved by the container framework
exec ./steamwebhelper -lang=en_US -cachedir=/home/gene/.local/share/Steam/config/htmlcache -steampid=86561 -buildid=1726604483 -steamid=0 -logdir=/home/gene/.local/share/Steam/logs -uimode=7 -startcount=1 -userdatadir=/home/gene/.local/share/Steam/config/cefdata -steamuniverse=Public -realm=Global -clientui=/home/gene/.local/share/Steam/clientui -steampath=/home/gene/.local/share/Steam/ubuntu12_32/steam -launcher=0 -no-restart-on-ui-mode-change --valve-enable-site-isolation --enable-smooth-scrolling --password-store=basic --log-file=/home/gene/.local/share/Steam/logs/cef_log.txt --disable-quick-menu --enable-features=PlatformHEVCDecoderSupport --disable-features=SpareRendererForSitePerProcess,DcheckIsFatal
steamwebhelper.sh[87225]: Using supervisor /home/gene/.local/share/Steam/ubuntu12_32/steam-runtime/amd64/usr/bin/steam-runtime-supervisor
steamwebhelper.sh[87225]: Starting steamwebhelper under bootstrap sniper steam runtime via /home/gene/.local/share/Steam/ubuntu12_64/steam-runtime-sniper.sh
steamwebhelper.sh[87225]: Using CEF sandbox \(try with -no-cef-sandbox if this fails\)
steamwebhelper.sh[87225]: Starting steamwebhelper with Sniper steam runtime at /home/gene/.local/share/Steam/ubuntu12_64/steam-runtime-sniper/_v2-entry-point
src/steamUI/steamuisharedjscontroller.cpp (653) : Failed creating offscreen shared JS context
src/steamUI/steamuisharedjscontroller.cpp (653) : Failed creating offscreen shared JS context
09/21 12:36:03 Init: Installing breakpad exception handler for appid(steam)/version(1726604483)/tid(86561)
pressure-vessel-wrap[87251]: W: "/run/current-system/sw/bin/getent" is unlikely to appear in "/run/host"
pressure-vessel-wrap[87251]: W: Found more than one possible libdrm data directory from provider
pressure-vessel-wrap[87251]: N: Not replacing "/etc/profiles/per-user/gene/share/vulkan/implicit_layer.d" with tmpfs: Path "/etc" is reserved by the container framework
assert_20240921123603_32.dmp[87397]: Uploading dump (out-of-process)
/tmp/dumps/assert_20240921123603_32.dmp
exec ./steamwebhelper -lang=en_US -cachedir=/home/gene/.local/share/Steam/config/htmlcache -steampid=86561 -buildid=1726604483 -steamid=0 -logdir=/home/gene/.local/share/Steam/logs -uimode=7 -startcount=2 -userdatadir=/home/gene/.local/share/Steam/config/cefdata -steamuniverse=Public -realm=Global -clientui=/home/gene/.local/share/Steam/clientui -steampath=/home/gene/.local/share/Steam/ubuntu12_32/steam -launcher=0 -no-restart-on-ui-mode-change --valve-enable-site-isolation --enable-smooth-scrolling --password-store=basic --log-file=/home/gene/.local/share/Steam/logs/cef_log.txt --disable-quick-menu --enable-features=PlatformHEVCDecoderSupport --disable-features=SpareRendererForSitePerProcess,DcheckIsFatal
assert_20240921123603_32.dmp[87397]: Finished uploading minidump (out-of-process): success = yes
assert_20240921123603_32.dmp[87397]: response: CrashID=bp-c6d92809-0e55-4165-b09e-1bb5b2240920
assert_20240921123603_32.dmp[87397]: file ''/tmp/dumps/assert_20240921123603_32.dmp'', upload yes: ''CrashID=bp-c6d92809-0e55-4165-b09e-1bb5b2240920''
steamwebhelper.sh[87494]: Using supervisor /home/gene/.local/share/Steam/ubuntu12_32/steam-runtime/amd64/usr/bin/steam-runtime-supervisor
steamwebhelper.sh[87494]: Starting steamwebhelper under bootstrap sniper steam runtime via /home/gene/.local/share/Steam/ubuntu12_64/steam-runtime-sniper.sh
steamwebhelper.sh[87494]: Using CEF sandbox \(try with -no-cef-sandbox if this fails\)
steamwebhelper.sh[87494]: Starting steamwebhelper with Sniper steam runtime at /home/gene/.local/share/Steam/ubuntu12_64/steam-runtime-sniper/_v2-entry-point
pressure-vessel-wrap[87520]: W: "/run/current-system/sw/bin/getent" is unlikely to appear in "/run/host"
pressure-vessel-wrap[87520]: W: Found more than one possible libdrm data directory from provider
pressure-vessel-wrap[87520]: N: Not replacing "/etc/profiles/per-user/gene/share/vulkan/implicit_layer.d" with tmpfs: Path "/etc" is reserved by the container framework
exec ./steamwebhelper -lang=en_US -cachedir=/home/gene/.local/share/Steam/config/htmlcache -steampid=86561 -buildid=1726604483 -steamid=0 -logdir=/home/gene/.local/share/Steam/logs -uimode=7 -startcount=3 -userdatadir=/home/gene/.local/share/Steam/config/cefdata -steamuniverse=Public -realm=Global -clientui=/home/gene/.local/share/Steam/clientui -steampath=/home/gene/.local/share/Steam/ubuntu12_32/steam -launcher=0 -no-restart-on-ui-mode-change --valve-enable-site-isolation --enable-smooth-scrolling --password-store=basic --log-file=/home/gene/.local/share/Steam/logs/cef_log.txt --disable-quick-menu --enable-features=PlatformHEVCDecoderSupport --disable-features=SpareRendererForSitePerProcess,DcheckIsFatal
```


### Steps To Reproduce
Steps to reproduce the behavior:
1. Install Steam with:
```nix
{pkgs, ...}:
{
  programs = {
    gamescope = {
      enable = true;
      capSysNice = true;
    };
    steam = {
      enable = true;
      dedicatedServer.openFirewall = true;
      localNetworkGameTransfers.openFirewall = true;
      package = pkgs.steam.override {
	extraLibraries = p: with p; [
	  (lib.getLib networkmanager)
	];
      };
    };
  };
}
```
2. Launch Steam from run launcher or from the console with `steam`

### Expected behavior
Steam launches and shows the login screen.

### Screenshots
![20240921_12:25:28_screenshot](https://github.com/user-attachments/assets/ade14195-23b1-4f2b-b6e4-0709fee76e6b)

### Additional context
I'm using nixpkgs unstable and running Hyprland as my desktop.

My GPU is an RX 6600 and the drivers are installed with this module:
```nix
{pkgs, ...}:
{
  boot.initrd.kernelModules = ["amdgpu"];

  systemd.tmpfiles.rules = [
    "L+    /opt/rocm/hip   -    -    -     -    ${pkgs.rocmPackages.clr}"
  ];

  hardware = {
    graphics = {
      enable = true;
      enable32Bit = true;
      extraPackages = with pkgs; [
        amdvlk
        rocmPackages.clr.icd
        mesa
      ];
      extraPackages32 = with pkgs; [
        driversi686Linux.amdvlk
      ];
    };
  };

  services.xserver.videoDrivers = ["amdgpu"];
}
```

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.9-zen1, NixOS, 24.11 (Vicuna), 24.11.20240916.99dc878`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/cjz8w4dgc3rd2n3dqv5c208vygndjyba-source`
```

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/343406
