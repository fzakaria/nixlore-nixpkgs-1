From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireless-regdb: 2023.09.01 -> 2024.01.23
Date: Tue, 06 Feb 2024 10:42:19 +0000
Message-ID: <286012.c1929238512@nixpkgs.nixlore.dev>
In-Reply-To: <286012@nixpkgs.nixlore.dev>
References: <286012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286012#issuecomment-1929238512
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect thinks this change broke the check phase of `crda`. #286715
```
abe3cbb1c1e25b28e608cf79a9b62103db5d92dd is the first bad commit
commit abe3cbb1c1e25b28e608cf79a9b62103db5d92dd
Author: Sergei Trofimovich <slyich@gmail.com>
Date:   Sat Feb 3 15:40:35 2024 +0000

    wireless-regdb: 2023.09.01 -> 2024.01.23 (#286012)

 pkgs/data/misc/wireless-regdb/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)
```
```
crda> Running phase: checkPhase
crda> check flags: -j64 SHELL=/nix/store/cjbyb45nxiqidj95c4k1mh65azn1x896-bash-5.2-p21/bin/bash PREFIX=\$\(out\) SBINDIR=\$\(out\)/bin/ UDEV_RULE_DIR=\$\(out\)/lib/udev/rules.d/ REG_BIN=/nix/store/qx9xcsda4ypxfkg1x3s3ra1v6p38k6a5-wireless-regdb-2024.01.23/lib/crda/regulatory.bin VERBOSE=y verify
crda>   CHK  /nix/store/qx9xcsda4ypxfkg1x3s3ra1v6p38k6a5-wireless-regdb-2024.01.23/lib/crda/regulatory.bin
crda> Database signature verification failed.
crda> Invalid or empty regulatory file, note: a binary regulatory file should be used.
crda> make: *** [Makefile:161: verify] Error 234
