From: "stvnliu" <stvnliu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: prismlauncher: minor render issue on sidebar when using custom GTK theme
Date: Tue, 21 May 2024 09:58:31 +0000
Message-ID: <313352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313352
X-GitHub-Login: stvnliu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When opening the application while using a custom GTK theme (Home-manager definition attached), the right sidebar of prismlauncher fails to display the correct background, and seems to produce a rendering bug.
### Steps To Reproduce
Steps to reproduce the behavior:
1. Use nvidia drivers on X11,
2. Install prismlauncher as a user package in home-manager configuration,
3. Use configuration below for GTK and QT themes,
4. Launch prismlauncher.

### Expected behavior
A clear and concise description of what you expected to happen.
Uniform background color consistent with the main window should be visible.
### Screenshots
If applicable, add screenshots to help explain your problem.
![rendering-issue-prismlauncher](https://github.com/NixOS/nixpkgs/assets/77832431/201badcd-64a6-453b-989e-bc6910696b56)
(As shown, right sidebar has rendering error. On mouse over buttons, error patterns occur)

### Additional context
Home-manager definition fragment for GTK and QT themes
```nixos
{
  pkgs,
  config,
  ...
}: {
  gtk = {
    enable = true;
    cursorTheme = {
      package = pkgs.vanilla-dmz;
      name = "Vanilla-DMZ";
      size = 24;
    };
    font = {
      name = "CaskaydiaMono Nerd Font ExtraLight";
      size = 10;
    };
    theme = {
      package = pkgs.kanagawa-gtk-theme;
      name = "Kanagawa-B";
    };
    iconTheme = {
      package = pkgs.kanagawa-icon-theme;
      name = "Kanagawa";
    };
  };
  qt = {
    enable = true;
    platformTheme = "gtk";
    style = {
      package = pkgs.libsForQt5.breeze-qt5;
      name = "breeze";
    };
  };
  home.packages = with pkgs; [
    libsForQt5.breeze-qt5
  ];
}
```
Package import statement fragment used in configuration:
```nixos
...
  home.packages = with pkgs; [
    # launchers
    prismlauncher
    ...
    ];
...
```
```
$ inxi -v3
System:
  Host: nixos Kernel: 6.6.30 arch: x86_64 bits: 64 compiler: gcc v: 13.2.0
  Desktop: dwm v: 6.5 Distro: NixOS 24.05 (Uakari)
Machine:
  Type: Laptop System: LENOVO product: 81YJ v: Lenovo XiaoXinAir-14IIL 2020
    serial: <superuser required>
  Mobo: LENOVO model: LNVNB161216 v: SDK0L77769 WIN
    serial: <superuser required> UEFI: LENOVO v: DSCN24WW(V1.10)
    date: 05/08/2020
Battery:
  ID-1: BAT1 charge: 35.4 Wh (99.4%) condition: 35.6/56.5 Wh (63.0%)
    volts: 12.8 min: 11.5 model: SMP L19M3PF4 status: not charging
CPU:
  Info: quad core model: Intel Core i5-1035G1 bits: 64 type: MT MCP
    arch: Ice Lake rev: 5 cache: L1: 320 KiB L2: 2 MiB L3: 6 MiB
  Speed (MHz): avg: 1000 min/max: 400/3600 cores: 1: 1000 2: 1000 3: 1000
    4: 1000 5: 1000 6: 1000 7: 1000 8: 1000 bogomips: 19046
  Flags: avx avx2 ht lm nx pae sse sse2 sse3 sse4_1 sse4_2 ssse3 vmx
Graphics:
  Device-1: Intel Iris Plus Graphics G1 vendor: Lenovo driver: i915 v: kernel
    arch: Gen-11 bus-ID: 00:02.0
  Device-2: NVIDIA GP107M [GeForce MX350] vendor: Lenovo driver: nvidia
    v: 550.78 arch: Pascal bus-ID: 01:00.0
  Device-3: Sonix USB 2.0 Camera driver: snd-usb-audio,uvcvideo type: USB
    bus-ID: 3-2.3:8
  Device-4: Azurewave Integrated Camera driver: uvcvideo type: USB
    bus-ID: 3-6:3
  Display: x11 server: X.org v: 1.21.1.13 driver: gpu: i915 resolution:
    1: 1920x1080~60Hz 2: 1920x1080~60Hz
  API: OpenGL Message: Unable to show GL data. glxinfo is missing.
Network:
  Device-1: Intel Ice Lake-LP PCH CNVi WiFi driver: iwlwifi v: kernel
    bus-ID: 00:14.3
  IF: wlp0s20f3 state: up mac: cc:f9:e4:8d:83:b2
Drives:
  Local Storage: total: 476.94 GiB used: 330.34 GiB (69.3%)
Info:
  Memory: total: 16 GiB note: est. available: 15.31 GiB used: 3.73 GiB (24.4%)
  Processes: 270 Uptime: 0h 20m Init: systemd
  Packages: 5579 Compilers: gcc: 13.2.0 Shell: Zsh v: 5.9 inxi: 3.3.34
```
If it is relevant, the video driver being used is nvidia on dwm on X11.

### Notify maintainers
@Minion3665
@Scrumplex
@getchoo

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.30, NixOS, 24.05 (Uakari), 24.05.20240515.33d1e75`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"home-manager-23.11.tar.gz, nixos-23.11"`
 - nixpkgs: `/nix/store/0qd773b63yg8435w8hpm13zqz7iipcbs-source`

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/313352
