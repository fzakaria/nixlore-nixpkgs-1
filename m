From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python314: 3.14.0a2 -> 3.14.0a4
Date: Fri, 17 Jan 2025 10:34:13 +0000
Message-ID: <366127.c2597932264@nixpkgs.nixlore.dev>
In-Reply-To: <366127@nixpkgs.nixlore.dev>
References: <366127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366127#issuecomment-2597932264
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, now I realize how to fix it the right way.
The header path was hardcoded into the newly introduced json.

```fish
❯ jq '.CONFIGURE_CPPFLAGS' (nix build .#python314 --no-link --print-out-paths)/lib/python3.14/_sysconfig_vars*.json
"-I/nix/store/8b6a13p92vfxl4v4wjjj2aznknzac35z-bzip2-1.0.8-dev/include -I/nix/store/gl44zqv3rn5waj6bmjfrmrv2xi3a34a0-expat-2.6.4-dev/include -I/nix/store/w661s7ai2rbh411r3w94fbfp802xnz8y-libffi-3.4.6-dev/include -I/nix/store/6cr0spsvymmrp1hj5n0kbaxw55w1lqyp-libxcrypt-4.4.36/include -I/nix/store/g6s3z6mhy553v0vqf2zh5r459s629shn-mpdecimal-4.0.0-dev/include -I/nix/store/3lbb9lx1gmis6qm8clq9g9k37i5l8l52-ncurses-6.4.20221231-dev/include -I/nix/store/pp2zf8bdgyz60ds8vcshk2603gcjgp72-openssl-3.3.2-dev/include -I/nix/store/i47d0rzbbnihcxkcaj48jgii5pj58djc-sqlite-3.47.0-dev/include -I/nix/store/26153nk3n2qm4ql1dkldzxcyb46r11as-xz-5.6.3-dev/include -I/nix/store/1lggwqzapn5mn49l9zy4h566ysv9kzdb-zlib-1.3.1-dev/include -I/nix/store/jg9352s498lvc03bdyq1qv3ja8px39zq-tzdata-2024b-dev/include -I/nix/store/y2glz5pfsv7n6wmnw2gh6bjwp0h3yxha-gdbm-1.24-dev/include -I/nix/store/1pafirffbpnyc7w81zf1743c068hhd74-readline-8.2p13-dev/include"
```
