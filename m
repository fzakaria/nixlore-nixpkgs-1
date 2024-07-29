From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-option: rewrite as a nix script
Date: Mon, 29 Jul 2024 10:28:05 +0000
Message-ID: <313497.c2255565056@nixpkgs.nixlore.dev>
In-Reply-To: <313497@nixpkgs.nixlore.dev>
References: <313497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313497#issuecomment-2255565056
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compared to the cpp version of nixos-option, the nix script version is 3 times faster when showing options that display derivations like `programs.sway.package`:

```
$ nix shell nixpkgs#hyperfine nixpkgs#nixos-option
$ hyperfine 'nixos-option -I nixos-config=/etc/nixos/configuration.nix programs.sway.package'
Benchmark 1: nixos-option -I nixos-config=/etc/nixos/configuration.nix programs.sway.package
  Time (mean ± σ):      2.667 s ±  0.024 s    [User: 2.417 s, System: 0.237 s]
  Range (min … max):    2.636 s …  2.713 s    10 runs
```

```
$ nix shell nixpkgs#hyperfine .#nixos-option
$ hyperfine 'nixos-option programs.sway.package'                                          
Benchmark 1: nixos-option programs.sway.package
  Time (mean ± σ):     787.8 ms ±  32.6 ms    [User: 642.2 ms, System: 124.7 ms]
  Range (min … max):   767.7 ms … 878.1 ms    10 runs
```
