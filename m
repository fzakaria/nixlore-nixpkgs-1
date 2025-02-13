From: "odinhb" <odinhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: skypeforlinux
Date: Thu, 13 Feb 2025 14:23:20 +0000
Message-ID: <378010.c2656751614@nixpkgs.nixlore.dev>
In-Reply-To: <378010@nixpkgs.nixlore.dev>
References: <378010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378010#issuecomment-2656751614
X-GitHub-Login: odinhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I am able to build other packages. Here are a few I tried just now to verify:
- `spotify-1.2.48.405.gf2c48e6f`
- `hello-2.12.1`
- `rustdesk-1.3.2`

But `nodePackages.peerflix` from #311638 appears to fail the same way.

Is there something wrong with permissions on/in my nix store?
```
$ ls -l /nix
total 1468
drwxrwxr-t 1655 root nixbld 1495040 feb.  13 15:06 store
drwxr-xr-x    4 root root      4096 feb.  22  2023 var
```

```
$ ls -l /nix/store/dq21prb4hbi3by94ljfzppl2cq5yzg85-skypeforlinux-8.134.0.202.drv
-r--r--r-- 1 root root 9237 jan.   1  1970 /nix/store/dq21prb4hbi3by94ljfzppl2cq5yzg85-skypeforlinux-8.134.0.202.drv
```

```
$ ls -l /nix/store | grep p4mc4nxy
drwxr-xr-x  4 nixbld1 nixbld      4096 feb.  13 15:09 p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202
-rw-------  1 root    root           0 feb.  13 15:09 p4mc4nxyb6f279wwx4bi313vg1jgii1p-skypeforlinux-8.134.0.202.lock
```

I have no idea how to debug my nix installation from here. Any pointers?
