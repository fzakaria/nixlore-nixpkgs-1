From: "alyraffauf" <alyraffauf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zram has optional recompressionn and memory tracking features (since kernel 6.2), but this is not exposed in NixOS
Date: Thu, 29 Aug 2024 18:14:33 +0000
Message-ID: <338166.c2318547334@nixpkgs.nixlore.dev>
In-Reply-To: <338166@nixpkgs.nixlore.dev>
References: <338166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338166#issuecomment-2318547334
X-GitHub-Login: alyraffauf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The zramSwap module is just a wrapper around zram-generator: https://github.com/systemd/zram-generator

is it possible this is an upstream limitation? I can't find anywhere to set these options with zram-generator yet, but you can set the compression algorithm, memory limits, etc.

That said, I can't replicate @KCynk's issue in my setup. I can see max_comp_streams and other options just fine. It's just the nixpkgs module that doesn't have it as an option yet.
```

@aly ➜ ~ cat /sys/block/zram0/comp_algorithm 
───────┬─────────────────────────────────────────────────────────────────
       │ File: /sys/block/zram0/comp_algorithm
───────┼─────────────────────────────────────────────────────────────────
   1   │ lzo lzo-rle lz4 lz4hc 842 [zstd] 
───────┴─────────────────────────────────────────────────────────────────
@aly ➜ ~ cat /sys/block/zram0/max_comp_streams 
───────┬─────────────────────────────────────────────────────────────────
       │ File: /sys/block/zram0/max_comp_streams
───────┼─────────────────────────────────────────────────────────────────
   1   │ 12
───────┴─────────────────────────────────────────────────────────────────
@aly ➜ ~ cat /sys/block/zram0/writeback_limit  
───────┬─────────────────────────────────────────────────────────────────
       │ File: /sys/block/zram0/writeback_limit
───────┼─────────────────────────────────────────────────────────────────
   1   │ 0
───────┴─────────────────────────────────────────────────────────────────
@aly ➜ ~ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.01 MiB download, 0.05 MiB unpacked):
  /nix/store/bc0as359y5y067dfp7afrq1f011m9ny3-stdenv-linux
copying path '/nix/store/bc0as359y5y067dfp7afrq1f011m9ny3-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.5, NixOS, 24.05 (Uakari), 24.05.20240822.797f7dc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/5z81la6av4j0ckp0w1949lxiwjyyykks-source`
```
