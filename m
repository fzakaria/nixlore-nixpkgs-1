From: "E-Allie" <E-Allie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild switch stopped working. "could not find any previously installed systemd-boot (but bootctl doesn't return 1)"
Date: Tue, 26 Dec 2023 21:52:10 +0000
Message-ID: <275365.c1869789215@nixpkgs.nixlore.dev>
In-Reply-To: <275365@nixpkgs.nixlore.dev>
References: <275365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275365#issuecomment-1869789215
X-GitHub-Login: E-Allie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just switched my system to use flakes, and now am also encountering this issue.

### Workaround:

If you know the location of your boot partition, in my case `/dev/sda1`, you can run

`mount /dev/sda1 /boot`

Before initiating a nixos-rebuild. This is temporary and must be done manually on every boot.


### A Fix:

On my system, the auto-generated hardware-configuration creates a boot listing of:

```
fileSystems."/boot" =
    { device = "systemd-1";
      fsType = "autofs";
    };
```

This simply does not work.

Manually pointing by uuid, and setting fsType to vfat:

```
fileSystems."/boot" =
    { device = "/dev/disk/by-uuid/*****";
      fsType = "vfat";
    };
```

Fixed my incarnation of this issue
