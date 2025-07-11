From: "minec-aw" <minec-aw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/refind: init module
Date: Fri, 11 Jul 2025 23:55:37 +0000
Message-ID: <414394.c3064304657@nixpkgs.nixlore.dev>
In-Reply-To: <414394@nixpkgs.nixlore.dev>
References: <414394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414394#issuecomment-3064304657
X-GitHub-Login: minec-aw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

getting this error when setting additionalFiles:
```
Traceback (most recent call last):
  File "/nix/store/6269rb8nvxxz7p15fys9rj5q8plqid1x-refind-install.py", line 344, in <module>
    main()
    ~~~~^^
  File "/nix/store/6269rb8nvxxz7p15fys9rj5q8plqid1x-refind-install.py", line 333, in main
    install_bootloader()
    ~~~~~~~~~~~~~~~~~~^^
  File "/nix/store/6269rb8nvxxz7p15fys9rj5q8plqid1x-refind-install.py", line 250, in install_bootloader
    for dest_path, source_path in config('additionalFiles'):
        ^^^^^^^^^^^^^^^^^^^^^^
ValueError: too many values to unpack (expected 2)
Failed to install bootloader
```
with this config:
```nix
refind = {
  enable = true;
  extraConfig = ''
  enable_mouse true
  resolution 1920 1080
  mouse_speed 10
  scan_driver_dirs drivers,EFI/tools/drivers
  '';
  additionalFiles = { "efi/memtest86/memtest86.efi" = "${pkgs.memtest86-efi}/BOOTX64.efi"; };
};
```
