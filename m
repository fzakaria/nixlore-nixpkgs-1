From: "io12" <io12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fw-ectool: unstable-2022-12-03 -> 0-unstable-2023-12-15, switch upstream
Date: Sat, 20 Apr 2024 05:25:19 +0000
Message-ID: <302719.c2067560509@nixpkgs.nixlore.dev>
In-Reply-To: <302719@nixpkgs.nixlore.dev>
References: <302719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302719#issuecomment-2067560509
X-GitHub-Login: io12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This was a breaking change for me (Framework 13th gen Intel).
> 
> May you try different interfaces? e.g. `ectool --interface lpc led power red`

Same issue (the older version with `lpc` works, but not the newer one)

```
$ sudo nix run nixpkgs#fw-ectool -- --interface dev led power off
Unable to establish host communication
Couldn't find EC
$ sudo nix run nixpkgs#fw-ectool -- --interface i2c led power off
Cannot find I2C adapter
Unable to establish host communication
Couldn't find EC
$ sudo nix run nixpkgs#fw-ectool -- --interface lpc led power off
Missing Chromium EC memory map.
Unable to establish host communication
Couldn't find EC
$ sudo nix run nixpkgs/nixos-23.11#fw-ectool -- --interface dev led power off
Unable to establish host communication
Couldn't find EC
$ sudo nix run nixpkgs/nixos-23.11#fw-ectool -- --interface i2c led power off
Cannot find I2C adapter
Unable to establish host communication
Couldn't find EC
$ sudo nix run nixpkgs/nixos-23.11#fw-ectool -- --interface lpc led power off
$ 
```
