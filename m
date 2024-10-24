From: "universish" <universish@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: I cannot run auth.appimage in NixOS. error while loading shared libraries: libepoxy.so.0
Date: Thu, 24 Oct 2024 02:10:35 +0000
Message-ID: <350383.c2434084305@nixpkgs.nixlore.dev>
In-Reply-To: <350383@nixpkgs.nixlore.dev>
References: <350383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350383#issuecomment-2434084305
X-GitHub-Login: universish
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This lines is incorrect:
```
    package = pkgs.appimage-run.override {
      extraPkgs = pkgs: [ pkgs.libepoxy ];
    };
```
After I wrote this and saved it, when I rebuilt with the code, it rebuilt incorrectly:
```
[macellan@nixos:~/İndirilenler]$ sudo nixos-rebuild switch
building Nix...
building the system configuration...
updating GRUB 2 menu...
Warning: os-prober will be executed to detect other bootable partitions.
Its output will be used to detect bootable binaries on them and create new boot entries.
lsblk: /dev/mapper/no*[0-9]: bir blok aygıtı değil
lsblk: /dev/mapper/block*[0-9]: bir blok aygıtı değil
lsblk: /dev/mapper/devices*[0-9]: bir blok aygıtı değil
lsblk: /dev/mapper/found*[0-9]: bir blok aygıtı değil
activating the configuration...
setting up /etc...
reloading user units for macellan...
restarting sysinit-reactivation.target
```
When I deleted this line and rebuilt, it rebuilt correctly. Also this line is not on the wiki page.
```
  programs.appimage = {
    enable = true;
    binfmt = true;
  };
```

I did the rebuild after deleting and saving this line, then I tried to run ente-auth appimage again, it didn't work. I got the same error.
As you can see, I tried all combinations one by one, it doesn't work.
