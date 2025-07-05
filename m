From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] squashfsTools: update hash to latest changes on 4.6.1 tag
Date: Sat, 05 Jul 2025 19:30:26 +0000
Message-ID: <421152.c3039784322@nixpkgs.nixlore.dev>
In-Reply-To: <421152@nixpkgs.nixlore.dev>
References: <421152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421152#issuecomment-3039784322
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[screenlog.0.zip](https://github.com/user-attachments/files/21079198/screenlog.0.zip)

Ok, I was able to compare the difference before and after this change. Obviously, anything dependent on squashfsTools will have a new store path. I attached a log from my comparison. Uncompressed, the log file is 33 MB, so I've compressed it.

The NixOS diffoscope package doesn't seem to find guestfs or parse ISOs fully, so the diff might be limited. I saw this error in the log:
`│┄ Installing the 'guestfs' Python module may produce a better output.`

The ISOs before and after this change are exactly the same size:
```
$ ls -al  ~/old.iso ~/new.iso 
-r--r--r-- 1 nixos users 1389789184 Jul  5 14:09 /home/nixos/new.iso
-r--r--r-- 1 nixos users 1389789184 Jul  5 14:11 /home/nixos/old.iso
```

This is how I ran diffoscope:
```
nix-shell -p python3 python313Packages.magic python313Packages.setuptools python313Packages.libarchive-c libarchive xxd cdrtools cdrkit squashfsTools --run './bin/diffoscope --max-diff-input-lines 0 ~/old.iso ~/new.iso'
```

I tested by building the minimal ISO from the nixos subdirectory like this:

```
nix-build -I nixpkgs=.. -A config.system.build.isoImage -I nixos-config=modules/installer/cd-dvd/installation-cd-minimal.nix default.nix
```
