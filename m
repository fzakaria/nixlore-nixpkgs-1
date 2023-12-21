From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sqitchPg does not work on NixOS 23.11
Date: Thu, 21 Dec 2023 09:58:59 +0000
Message-ID: <275647.c1865974023@nixpkgs.nixlore.dev>
In-Reply-To: <275647@nixpkgs.nixlore.dev>
References: <275647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275647#issuecomment-1865974023
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This seems like an impurity

That made me think and perform a test. When I restart my machine and login as `root` directly, there is no problem with running `sqitch --version`.

I also noticed something odd in the output of `nix-shell -p nix-info --run "nix-info -m"`. I have migrated my machine and home-manager to NixOS 23.11 or so I believe:

```bash
[me@mymachine:~]$ sudo nix-channel --list
nixos https://channels.nixos.org/nixos-23.11

[me@mymachine:~]$ nix-channel --list
home-manager https://github.com/nix-community/home-manager/archive/release-23.11.tar.gz
```

Yet, the output of `nix-shell -p nix-info --run "nix-info -m"` shows:
```
- channels(me): `"home-manager-23.05.tar.gz"`
```
