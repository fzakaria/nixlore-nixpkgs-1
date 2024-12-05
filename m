From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-24.11] maturin: 1.7.4 -> 1.7.5
Date: Thu, 05 Dec 2024 22:26:08 +0000
Message-ID: <362203.c2521594314@nixpkgs.nixlore.dev>
In-Reply-To: <362203@nixpkgs.nixlore.dev>
References: <362203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362203#issuecomment-2521594314
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built against nixos-24.11 on aarch64-linux
```console
$ nix-build -I nixpkgs=channel:nixos-24.11 test.nix -A maturin.passthru.tests --log-format bar-with-logs
/nix/store/yn4lk8xjdsfibvpvy733hglkj6yxha1i-python3.12-word-count-0.13.2
/nix/store/47g4lv03zxawgl7x8f0bs7nz4cn75ynw-maturin-1.7.5-test-version
```
```nix
let
  overlay = final: _: {
    maturin = final.callPackage ./pkgs/by-name/ma/maturin/package.nix { };
  };

  pkgs = import <nixpkgs> {
    config = { };
    overlays = [ overlay ];
  };
in

pkgs
```
