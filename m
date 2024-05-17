From: "luochen1990" <luochen1990@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sunshine won't work with Cuda
Date: Fri, 17 May 2024 15:33:40 +0000
Message-ID: <305891.c2117860053@nixpkgs.nixlore.dev>
In-Reply-To: <305891@nixpkgs.nixlore.dev>
References: <305891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305891#issuecomment-2117860053
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`sunshine.override {cudaSupport = true;}`  seems changed something, but there is still another problem:   with it, the black screen shows some text: "Bluetooth: hci0: No support for _PRR ACPI method"

After reboot, there is still black screen:

```
$ vainfo --display drm --device /dev/dri/renderD128 |                 grep -E "((VAProfileH264High|VAProfileHEVCMain|VAProfileHEVCMain10).*VAEntrypointEncSlice)|Driver version"
libva info: VA-API version 1.21.0
libva info: Trying to open /run/opengl-driver/lib/dri/nvidia_drv_video.so
libva info: Found init function __vaDriverInit_1_0
libva error: /run/opengl-driver/lib/dri/nvidia_drv_video.so init failed
libva info: va_openDriver() returns 1
vaInitialize failed with error code 1 (operation failed),exit
```

My Machine:

```
$ neofetch --stdout
lc@home-pc
----------
OS: NixOS 24.05.20240515.33d1e75 (Uakari) x86_64
Host: ASUSTeK COMPUTER INC. TUF GAMING X670E-PLUS
Kernel: 6.6.30
Uptime: 21 mins
Packages: 2915 (nix-system), 244 (nix-user)
Shell: zsh 5.9
Resolution: 3840x2160
DE: Plasma 5.27.11
WM: KWin
Icons: Papirus-Dark [GTK2/3]
Terminal: .konsole-wrappe
CPU: AMD Ryzen 9 7950X (32) @ 5.000GHz
GPU: AMD ATI Raphael
GPU: NVIDIA GeForce RTX 4090
Memory: 7303MiB / 63429MiB
```

and, I found that the sunshine nixos module doesn't work with journalctl:

```
$ journalctl -u sunshine
-- No entries --
```
