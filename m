From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networking: don't add extra names to ::1
Date: Thu, 19 Dec 2024 13:40:44 +0000
Message-ID: <362132.c2554045039@nixpkgs.nixlore.dev>
In-Reply-To: <362132@nixpkgs.nixlore.dev>
References: <362132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362132#issuecomment-2554045039
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The internet seems to agree with you.

I had a quick look around to see what other major distros are doing:

```
- Debian/Ubuntu: custom implemantation https://salsa.debian.org/meskes/hostname
- Archlinux: none in the default install, but point to inetutils in the wiki.
- Fedora: no hostname in default install, point to hostnamectl in the doc :/
```

Looking at its man page, Inetutils seem to embed more stuff than nettools, it shows a bit in its closure size:

```
~/code-root/github.com/NixOS/nixpkgs » nix path-info .#inetutils --json | jq   
{
  "/nix/store/hbz5yk0q8r4gcxpcwgw9vdyxap1hlw1c-inetutils-2.5": {
    "narSize": 2609744,
    "references": [
      "/nix/store/1p1j0iv3c909kcs4d5300kcsnlwmbwyj-ncurses-6.4.20221231",
      "/nix/store/b1wvkjx96i3s7wblz38ya0zr8i93zbc5-coreutils-9.5",
      "/nix/store/hbz5yk0q8r4gcxpcwgw9vdyxap1hlw1c-inetutils-2.5",
      "/nix/store/sbc37bmgpzr7wvlbm9lgf4y6q6dyz40q-libxcrypt-4.4.36",
      "/nix/store/wn7v2vhyyyi6clcyn0s9ixvl7d4d87ic-glibc-2.40-36"
    ],
  }
}

~/code-root/github.com/NixOS/nixpkgs » nix path-info .#nettools --json | jq  
{
  "/nix/store/j3mb8cfv3k995ll5kj3hv90jlcrlzlaw-net-tools-2.10": {

    "narSize": 534352,
    "references": [
      "/nix/store/wn7v2vhyyyi6clcyn0s9ixvl7d4d87ic-glibc-2.40-36"
    ],
  }
}
```

I guess we could try to split the "sysadmin" part of inetutils from the other clients to a specific output to reduce the overhead? (we're talking about 500k here, not sure it worth the trouble).

Aside from this, I don't see no reason why we couldn't try replacing nettool's implementation with this one in the scripted networking module.
