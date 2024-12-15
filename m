From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libftdi1: fix build with swig 4.3.0
Date: Sun, 15 Dec 2024 05:28:45 +0000
Message-ID: <364816.c2543455104@nixpkgs.nixlore.dev>
In-Reply-To: <364816@nixpkgs.nixlore.dev>
References: <364816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364816#issuecomment-2543455104
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so it seems to me like the failures are due to `lirc` which for some reason builds on hydra correctly but when trying `nix-build -A lirc --check` on master fails.

```
make[3]: Nothing to be done for 'install-exec-am'.
 /nix/store/b1wvkjx96i3s7wblz38ya0zr8i93zbc5-coreutils-9.5/bin/mkdir -p '/lib/systemd/system'
/nix/store/b1wvkjx96i3s7wblz38ya0zr8i93zbc5-coreutils-9.5/bin/mkdir: cannot create directory '/lib': Permission denied
make[3]: *** [Makefile:370: install-dist_systemdsystemunitDATA] Error 1
```

but on hydra it is creating a directory in the nix store.
https://cache.nixos.org/log/s5d104skq1w1f611rd784xnd2jnmq8mc-lirc-0.10.2.drv

anyway -- doesn't seem like it has anything to do with this change or `staging-next` unfortunately.
