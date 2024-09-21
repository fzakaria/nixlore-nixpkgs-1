From: "danieru-desu" <danieru-desu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: messages about fd8 and fd9 leaking during stage 1
Date: Sat, 21 Sep 2024 17:51:27 +0000
Message-ID: <342082.c2365267866@nixpkgs.nixlore.dev>
In-Reply-To: <342082@nixpkgs.nixlore.dev>
References: <342082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342082#issuecomment-2365267866
X-GitHub-Login: danieru-desu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

well, yeah, in my case it does add a delay, which isn't a huge deal to me, but yes, removing my swap device, which in my case is a separate dataset too, helped trim this delay down to [one lvm call](https://github.com/NixOS/nixpkgs/blob/c04d5652cfa9742b1d519688f65d1bbccea9eb7e/nixos/modules/system/boot/stage-1-init.sh#L289). i guess i could suppress it with something stupid like
```
boot.initrd.preLVMCommands = ''alias lvm=echo $@'';
```
but that's probably too much
