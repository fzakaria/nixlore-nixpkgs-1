From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] luaPackages: update on 2025-01-28; luaPackages.tree-sitter-http: init at 0.0.33-1
Date: Tue, 28 Jan 2025 22:18:22 +0000
Message-ID: <377628.c2620170802@nixpkgs.nixlore.dev>
In-Reply-To: <377628@nixpkgs.nixlore.dev>
References: <377628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377628#issuecomment-2620170802
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get this knot-resolver error on master too:
```bash
 > Assertion same() failed for test below (marked 'not ok'):
       > Expected: nil
       > Got: 'connect: Connection refused'
       > not ok 29 - AF_UNIX connect(): connect: Connection refused
       > # Trouble in /build/knot-resolver-5.7.4/modules/http/http.test.lua around line 114
       > stderr:
       > flush: No such file or directory
       > stack traceback:
       >     [C]: in function 'error'
       >       ...t2.1-compat53-0.14.3-1/share/lua/5.1/compat53/module.lua:173: in function 'assert'
       >  ...uajit2.1-http-0.3-0/share/lua/5.1/http/h2_connection.lua:441: in function 'ping'
       >    /build/knot-resolver-5.7.4/modules/http/http.test.lua:115: in function </build/knot-resolver-5.7.4/modules/http/http.test.lua:103>
       >     [C]: in function 'xpcall'
       >      /build/knot-resolver-5.7.4/tests/config/test_utils.lua:5: in function 'runtest'
       >        /build/knot-resolver-5.7.4/build/../tests/config/test.cfg:42: in function </build/knot-resolver-5.7.4/build/../tests/config/test.cfg:35
```
But hydra doesn't?
```bash
hydra-check knot-resolver --channel master
Build Status for knot-resolver.x86_64-linux on jobset nixpkgs/trunk
https://hydra.nixos.org/job/nixpkgs/trunk/knot-resolver.x86_64-linux
✔  knot-resolver-5.7.4  2025-01-25  https://hydra.nixos.org/build/286402608
✔  knot-resolver-5.7.4  2025-01-19  https://hydra.nixos.org/build/285715226
✔  knot-resolver-5.7.4  2024-12-30  https://hydra.nixos.org/build/283305378
✔  knot-resolver-5.7.4  2024-12-30  https://hydra.nixos.org/build/283281760
✔  knot-resolver-5.7.4  2024-12-23  https://hydra.nixos.org/build/282828816
✔  knot-resolver-5.7.4  2024-12-09  https://hydra.nixos.org/build/281552650
✔  knot-resolver-5.7.4  2024-12-07  https://hydra.nixos.org/build/281474688
✔  knot-resolver-5.7.4  2024-12-03  https://hydra.nixos.org/build/280848889
✔  knot-resolver-5.7.4  2024-11-29  https://hydra.nixos.org/build/280085141
✔  knot-resolver-5.7.4  2024-11-15  https://hydra.nixos.org/build/278609827
```
