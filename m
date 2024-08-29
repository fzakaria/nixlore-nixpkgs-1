From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zram has optional recompressionn and memory tracking features (since kernel 6.2), but this is not exposed in NixOS
Date: Thu, 29 Aug 2024 17:05:05 +0000
Message-ID: <338166.c2318394285@nixpkgs.nixlore.dev>
In-Reply-To: <338166@nixpkgs.nixlore.dev>
References: <338166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338166#issuecomment-2318394285
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm this option is not exposed also on unstable nixos
```
[vo7@87a9f8f3b6a231:~] nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.47, NixOS, 24.11 (Vicuna), 24.11pre671089.d0e1602ddde6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

[vo7@87a9f8f3b6a231:~] cat /sys/block/zram0/comp_algorithm
cat: /sys/block/zram0/comp_algorithm: No such file or directory
[vo7@87a9f8f3b6a231:~] cat /sys/block/zram0/max_comp_streams
cat: /sys/block/zram0/max_comp_streams: No such file or directory
[vo7@87a9f8f3b6a231:~] cat /sys/class/zram-control/hot_add
cat: /sys/class/zram-control/hot_add: No such file or directory
[vo7@87a9f8f3b6a231:~]  cat /sys/block/zramX/writeback_limit
cat: /sys/block/zramX/writeback_limit: No such file or directory
[vo7@87a9f8f3b6a231:~] uname -r
6.6.47


```
