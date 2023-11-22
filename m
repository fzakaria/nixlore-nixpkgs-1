From: "rtkt" <rtkt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium/Electron applications can no longer find libGL/etc.
Date: Wed, 22 Nov 2023 09:59:18 +0000
Message-ID: <269104.c1822450881@nixpkgs.nixlore.dev>
In-Reply-To: <269104@nixpkgs.nixlore.dev>
References: <269104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269104#issuecomment-1822450881
X-GitHub-Login: rtkt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+1
Same bug with default Chromium
```
Chromium	119.0.6045.123 (Official Build) (64-bit) 
Revision	b9e5b8a154549bb57a57b9c822607bc3289fc5b9-refs/branch-heads/6045@{#1231}
OS	Linux
JavaScript	V8 11.9.169.6
User Agent	Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/119.0.0.0 Safari/537.36
Command Line	/nix/store/0cig8bhc3jyi4rjq3cj0wvczzaj5cjhq-chromium-unwrapped-119.0.6045.123/libexec/chromium/chromium --flag-switches-begin --ignore-gpu-blocklist --flag-switches-end --origin-trial-disabled-features=WebGPU
Executable Path	/nix/store/0cig8bhc3jyi4rjq3cj0wvczzaj5cjhq-chromium-unwrapped-119.0.6045.123/libexec/chromium/chromium
Profile Path	/home/rtkt/.config/chromium/Default
Variations Seed Type	Null
```
[Logs from Chromium](https://github.com/NixOS/nixpkgs/files/13415859/chromium.log)
Notice multiple `ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory` errors
[GPU report from Chromium](https://github.com/NixOS/nixpkgs/files/13415655/chromium-gpu.txt)

**However**, Vivaldi works just fine
Usually I use it cmd flags like Vulkan and zero-copy but I disabled them temporarily
```
Vivaldi	6.2.3105.58 (Stable channel) stable (64-bit) 
Revision	160afb130e98d47754ca92d477dfe950a5c0b4c1
OS	Linux
JavaScript	V8 11.6.189.22
User Agent	Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/116.0.0.0 Safari/537.36
Command Line	/nix/store/914v1aq237bdncyp5mnhri622017msah-vivaldi-6.2.3105.58/bin/.vivaldi-wrapped --flag-switches-begin --flag-switches-end --origin-trial-disabled-features=WebGPU --save-page-as-mhtml
Executable Path	/nix/store/914v1aq237bdncyp5mnhri622017msah-vivaldi-6.2.3105.58/opt/vivaldi/vivaldi
Profile Path	/home/rtkt/.config/vivaldi/Default
Variations Seed Type	Null
```
[GPU report from Vivaldi](https://github.com/NixOS/nixpkgs/files/13415868/vivaldi-gpu.txt)

GPU configuration:
```
{
  pkgs,
  lib,
  ...
}: {
  # hardware.video.hidpi.enable = lib.mkDefault true;
  boot.kernelParams = [
    "amdgpu.runpm=0"
  ];
  hardware.opengl = {
    enable = true;
    extraPackages = with pkgs; [
      libvdpau
      amdvlk
      vaapiVdpau
    ];
    extraPackages32 = with pkgs; [
      driversi686Linux.amdvlk
    ];
    driSupport = true;
    driSupport32Bit = true;
  };
  services.xserver.videoDrivers = ["amdgpu"];
}
```
```
➜  nixpkgs git:(nixos-unstable) nix-info -m    
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.1-zen1, NixOS, 23.11 (Tapir), 23.11.20231117.c757e9b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
```
➜  nixpkgs git:(nixos-unstable) inxi -v 3
System:    Host: desktop Kernel: 6.6.1-zen1 x86_64 bits: 64 compiler: gcc v: 12.3.0 Desktop: KDE Plasma 5.27.9 
           Distro: NixOS 23.11 (Tapir) 
Machine:   Type: Desktop Mobo: Gigabyte model: GA-780T-D3L v: x.x serial: <superuser required> BIOS: Award v: FG 
           date: 11/09/2012 
CPU:       Info: 6-Core model: AMD FX-6300 bits: 64 type: MCP arch: Bulldozer rev: 0 cache: L2: 2 MiB 
           flags: avx lm nx pae sse sse2 sse3 sse4_1 sse4_2 sse4a ssse3 svm bogomips: 42282 
           Speed: 3500 MHz min/max: 1400/3500 MHz boost: enabled Core speeds (MHz): 1: 1846 2: 3500 3: 4068 4: 3500 5: 2130 
           6: 3500 
Graphics:  Message: No device data found. 
           Device-1: AONI ELECTRONIC Canyon CNS-CWC5 Webcam type: USB driver: snd-usb-audio,uvcvideo bus-ID: 5-3:2 
           Display: x11 server: X.Org 21.1.9 driver: loaded: N/A resolution: 3440x1440 
           OpenGL: renderer: AMD Radeon RX 580 Series (polaris10 LLVM 16.0.6 DRM 3.54 6.6.1-zen1) v: 4.6 Mesa 23.1.9 
           direct render: Yes 
Network:   Message: No device data found. 
           IF-ID-1: enp2s0 state: up speed: 100 Mbps duplex: full mac: 94:de:80:3d:cd:58 
Drives:    Local Storage: total: 6.13 TiB used: 3.75 TiB (61.2%) 
Info:      Processes: 388 Uptime: N/A Memory: 15.61 GiB used: 5.57 GiB (35.7%) Init: systemd Compilers: gcc: N/A 
           Packages: 2017 Shell: Zsh v: 5.9 inxi: 3.3.04 
```
