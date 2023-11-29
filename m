From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ell: 0.59 -> 0.61
Date: Wed, 29 Nov 2023 08:31:50 +0000
Message-ID: <270858.c1831438596@nixpkgs.nixlore.dev>
In-Reply-To: <270858@nixpkgs.nixlore.dev>
References: <270858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270858#issuecomment-1831438596
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it exposed `iwd`'s incomplete header inclusion (or similar):

```
error: builder for '/nix/store/31yjgscir510w00a129l5kj10g4dgh4m-iwd-2.8.drv' failed with exit code 2;
       last 10 log lines:
       > src/ip-pool.c:337:34: error: invalid use of undefined type 'const struct ifaddrmsg'
       >   337 |                 rec.ifindex = ifa->ifa_index;
       >       |                                  ^~
       > src/ip-pool.c: In function 'ip_pool_init':
       > src/ip-pool.c:366:39: error: 'RTNLGRP_IPV4_IFADDR' undeclared (first use in this function)
       >   366 |         if (!l_netlink_register(rtnl, RTNLGRP_IPV4_IFADDR,
       >       |                                       ^~~~~~~~~~~~~~~~~~~
       > make[1]: *** [Makefile:2538: src/ip-pool.o] Error 1 shuffle=3868977690
       > make[1]: *** Waiting for unfinished jobs....
       > make: *** [Makefile:1710: all] Error 2 shuffle=3868977690
       For full logs, run 'nix log /nix/store/31yjgscir510w00a129l5kj10g4dgh4m-iwd-2.8.drv'.
```
