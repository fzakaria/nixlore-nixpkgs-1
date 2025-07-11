From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/terminfo: add alacritty-graphics to list of terminfos
Date: Fri, 11 Jul 2025 12:06:33 +0000
Message-ID: <415350.r3010005719@nixpkgs.nixlore.dev>
In-Reply-To: <415350@nixpkgs.nixlore.dev>
References: <415350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415350#pullrequestreview-3010005719
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

That won't work correct as the paths are duplicated and this will overwrite the normal alacritty.

```
 ➜ tree result-terminfo
 result-terminfo ⇒ /nix/store/yswd7jhx7dnvpi7lkpygw3xx3jy7s7cx-alacritty-0.15.1-terminfo
└──  share
    └──  terminfo
        └──  a
            ├──  alacritty
            └──  alacritty-direct
```

```
 result-terminfo ⇒ /nix/store/6nclr04m3lqxhcwjcqmamka720whmjgx-alacritty-0.15.1-graphics-terminfo
└──  share
    └──  terminfo
        └──  a
            ├──  alacritty
            └──  alacritty-direct
```
