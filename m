From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ell: 0.68 -> 0.69
Date: Thu, 29 Aug 2024 05:38:00 +0000
Message-ID: <337880.c2316754005@nixpkgs.nixlore.dev>
In-Reply-To: <337880@nixpkgs.nixlore.dev>
References: <337880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337880#issuecomment-2316754005
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Will need an `iwd` update. Otherwise fails to build on `gcc-15` as:

```
iwd>   CC       src/common.o
iwd> wired/ethdev.c: In function 'ethdev_init':
iwd> wired/ethdev.c:765:30: error: passing argument 2 of 'l_netlink_send' makes pointer from integer without a cast [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wint-conversion-Wint-conversion8;;]
iwd>   765 |         l_netlink_send(rtnl, RTM_GETLINK, NLM_F_DUMP, &msg, sizeof(msg),
iwd>       |                              ^~~~~~~~~~~
iwd>       |                              |
iwd>       |                              int
iwd> In file included from /nix/store/q7gxd3jrkpkfrwmjchprvn5fg8di0dz6-ell-0.68-dev/include/ell/ell.h:36,
iwd>                  from wired/ethdev.c:38:
iwd> /nix/store/q7gxd3jrkpkfrwmjchprvn5fg8di0dz6-ell-0.68-dev/include/ell/netlink.h:34:59: note: expected 'struct l_netlink_message *' but argument is of type 'int'
iwd>    34 |                                 struct l_netlink_message *message,
iwd>       |                                 ~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~
```
