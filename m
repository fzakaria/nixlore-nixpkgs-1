From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] {nixos/gpu-screen-recorder,gpu-screen-recorder{-,gtk}}: update to 4.1.11, remove `cap_sys_nice`
Date: Sun, 06 Oct 2024 13:14:01 +0000
Message-ID: <339874.c2395436452@nixpkgs.nixlore.dev>
In-Reply-To: <339874@nixpkgs.nixlore.dev>
References: <339874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339874#issuecomment-2395436452
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to run it, I get this:

``` bash
┌───────────────────>
│keenan in results/gpu-screen-recorder/bin🔒
❄️ bsh ›
└─>./gpu-screen-recorder -w screen -f 60 -a default_output -o "$HOME/Videos/video.mp4"
amdgpu: amdgpu_cs_ctx_create2 failed. (-13)
Info: using h264 encoder because a codec was not specified
gsr info: gsr_kms_client_init: waiting for server to connect
kms server info: connecting to the client
gsr info: gsr_kms_client_init: server connected
gsr info: replacing file-backed unix domain socket with socketpair
kms server info: connected to the client
kms server error: expected gpu screen recorder protocol version to be 2, but it's 4

^Cgsr error: gsr_kms_client_replace_connection: failed to receive response
gsr error: gsr_capture_start failed
```

Recording file doesn't get written. Don't know if it's because of my current gpu-screen-recorder instance. (I have [a systemd service](https://github.com/keenanweaver/nix-config/blob/a16cc298322ceb5a8b87c3029e3cca48ceb62d12/modules/apps/gpu-screen-recorder/default.nix#L63) for replay autostart which I stopped for testing this.) But the package builds fine to 4.1.11. The 'current' gpu-screen-recorder records fine.

System info:
```
          ▗▄▄▄       ▗▄▄▄▄    ▄▄▄▖             keenan@nixos-desktop
          ▜███▙       ▜███▙  ▟███▛             --------------------
           ▜███▙       ▜███▙▟███▛              OS: NixOS 24.11.20241004.bc947f5 (Vicuna) x86_64
            ▜███▙       ▜██████▛               Kernel: Linux 6.11.1
     ▟█████████████████▙ ▜████▛     ▟▙         Uptime: 25 mins
    ▟███████████████████▙ ▜███▙    ▟██▙        Packages: 2614 (nix-system), 158 (flatpak-user)
           ▄▄▄▄▖           ▜███▙  ▟███▛        Shell: zsh 5.9
          ▟███▛             ▜██▛ ▟███▛         Display (XB271HU): 2560x1440 @ 165 Hz in 27″ [External]
         ▟███▛               ▜▛ ▟███▛          Display (LEN Y27q-20): 2560x1440 @ 165 Hz in 27″ [External] *
▟███████████▛                  ▟██████████▙    DE: KDE Plasma
▜██████████▛                  ▟███████████▛    WM: KWin (Wayland)
      ▟███▛ ▟▙               ▟███▛             WM Theme: Klassy
     ▟███▛ ▟██▙             ▟███▛              Theme: Klassy (CatppuccinMochaLavender) [Qt]
    ▟███▛  ▜███▙           ▝▀▀▀▀               Icons: Papirus-Dark [Qt], Papirus-Dark [GTK2]
    ▜██▛    ▜███▙ ▜██████████████████▛         Font: Inter (12pt) [Qt], Inter (12pt) [GTK2/3/4]
     ▜▛     ▟████▙ ▜████████████████▛          Cursor: breeze (24px)
           ▟██████▙       ▜███▙                Terminal: WezTerm 20240203-110809-5046fc22
          ▟███▛▜███▙       ▜███▙               Terminal Font: JetBrainsMono Nerd Font
         ▟███▛  ▜███▙       ▜███▙              CPU: AMD Ryzen 7 5800X (16) @ 4.85 GHz
         ▝▀▀▀    ▀▀▀▀▘       ▀▀▀▘              GPU: AMD Radeon RX 7900 XTX [Discrete]
                                               Memory: 8.14 GiB / 31.27 GiB (26%)
                                               Swap: 3.00 MiB / 7.82 GiB (0%)
                                               Disk (/): 1.23 MiB / 8.00 GiB (0%) - tmpfs
                                               Disk (/home/keenan/Games): 814.53 GiB / 1.82 TiB (44%) - btrfs
                                               Disk (/persist): 289.83 GiB / 1.82 TiB (16%) - btrfs
                                               Local IP (enp10s0): 10.20.1.8/24
                                               Locale: en_US.UTF-8
```

Can anyone else confirm similar issues?
