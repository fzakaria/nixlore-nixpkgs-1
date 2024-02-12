From: "MinerSebas" <MinerSebas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unix-privesc-check: init at 1.4
Date: Mon, 12 Feb 2024 19:41:40 +0000
Message-ID: <287629.c1939429844@nixpkgs.nixlore.dev>
In-Reply-To: <287629@nixpkgs.nixlore.dev>
References: <287629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287629#issuecomment-1939429844
X-GitHub-Login: MinerSebas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Succesfully builds, but still complain at runtime:
```
$ nix-build -E 'with import <nixpkgs> {}; callPackage ./package.nix {}'

these 8 derivations will be built:
  /nix/store/0ci8kn552dgki9bvvw4g6j72i1fbxpaq-unix-privesc-check-unresholved-1.4.drv
  /nix/store/3s8q8yr21pz1wqpw0iczfv1cdyvnjzpq-postgresql-15.5-binlore.drv
  /nix/store/9nz83nnmjg4m2s5yzqvqc2iikd2n19bf-net-tools-2.10-binlore.drv
  /nix/store/ihjfrqj4vi3z3b994d7b3hdb2pw3aawm-binutils-wrapper-2.40-binlore.drv
  /nix/store/p9i7wgv0f02gp26by2fa563q0h0gz4va-unix-privesc-check-unresholved-1.4-binlore.drv
  /nix/store/sbvi7i3ayrccd85xpsjgr9ljl5vadp3s-ps-procps-3.3.17-binlore.drv
  /nix/store/f3ci3j8frpkmcwzpq2b5hxsh5n2g4h1j-more-binlore.drv
  /nix/store/r8mi91l93rh1srrwfrh2n2hhwc9hjmw1-unix-privesc-check-1.4.drv
these 3 paths will be fetched (6.43 MiB download, 29.85 MiB unpacked):
  /nix/store/xgjcnbg2qj6kly471hgg6bn80bsn43d7-postgresql-15.5
  /nix/store/7f1kq4gn5jy177xjaqy93sbpvyrq7xpl-python2.7-oildev-unstable-2021-07-14
  /nix/store/bpv7938fp2fj4cs7z89ldzgg1248i6va-resholve-0.9.1
copying path '/nix/store/xgjcnbg2qj6kly471hgg6bn80bsn43d7-postgresql-15.5' from 'https://cache.nixos.org'...
copying path '/nix/store/7f1kq4gn5jy177xjaqy93sbpvyrq7xpl-python2.7-oildev-unstable-2021-07-14' from 'https://cache.nixos.org'...
building '/nix/store/0ci8kn552dgki9bvvw4g6j72i1fbxpaq-unix-privesc-check-unresholved-1.4.drv'...
building '/nix/store/ihjfrqj4vi3z3b994d7b3hdb2pw3aawm-binutils-wrapper-2.40-binlore.drv'...
building '/nix/store/9nz83nnmjg4m2s5yzqvqc2iikd2n19bf-net-tools-2.10-binlore.drv'...
building '/nix/store/sbvi7i3ayrccd85xpsjgr9ljl5vadp3s-ps-procps-3.3.17-binlore.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/1nssihpc7670iz9c5ngw50446w4syvra-unix-privesc-check-1.4.tar.gz
source root is unix-privesc-check-1.4
setting SOURCE_DATE_EPOCH to timestamp 1227470859 of file unix-privesc-check-1.4/unix-privesc-check
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
generating binlore for /nix/store/6zhs433c4cyaih7l65c11zm743sava5a-binutils-wrapper-2.40 by running:
/nix/store/5j4x20ll0n0sw11q7l71aczm15v953jz-yara-4.4.0/bin/yara --scan-list --recursive /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yar <(printf '%s\n' /nix/store/6zhs433c4cyaih7l65c11zm743sava5a-binutils-wrapper-2.40/{bin,lib,libexec}) | /nix/store/angcn8nwmm0yagv2mxpxbc680n4ya2ll-yallback-0.2.0/bin/yallback /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall
Running phase: configurePhase
generating binlore for /nix/store/i38kh84vidpjjamv69zvvb474m59igv8-net-tools-2.10 by running:
/nix/store/5j4x20ll0n0sw11q7l71aczm15v953jz-yara-4.4.0/bin/yara --scan-list --recursive /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yar <(printf '%s\n' /nix/store/i38kh84vidpjjamv69zvvb474m59igv8-net-tools-2.10/{bin,lib,libexec}) | /nix/store/angcn8nwmm0yagv2mxpxbc680n4ya2ll-yallback-0.2.0/bin/yallback /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall
error scanning /nix/store/6zhs433c4cyaih7l65c11zm743sava5a-binutils-wrapper-2.40/lib: could not open file
error scanning /nix/store/6zhs433c4cyaih7l65c11zm743sava5a-binutils-wrapper-2.40/libexec: could not open file
no configure script, doing nothing
Running phase: buildPhase
error scanning /nix/store/i38kh84vidpjjamv69zvvb474m59igv8-net-tools-2.10/lib: could not open file
error scanning /nix/store/i38kh84vidpjjamv69zvvb474m59igv8-net-tools-2.10/libexec: could not open file
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
generating binlore for /nix/store/57c0hxqan3a2m47k4qpwy17fn5208si1-ps-procps-3.3.17 by running:
/nix/store/5j4x20ll0n0sw11q7l71aczm15v953jz-yara-4.4.0/bin/yara --scan-list --recursive /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yar <(printf '%s\n' /nix/store/57c0hxqan3a2m47k4qpwy17fn5208si1-ps-procps-3.3.17/{bin,lib,libexec}) | /nix/store/angcn8nwmm0yagv2mxpxbc680n4ya2ll-yallback-0.2.0/bin/yallback /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall
using /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/overrides/ps- to generate overriden binlore for /nix/store/57c0hxqan3a2m47k4qpwy17fn5208si1-ps-procps-3.3.17
Running phase: fixupPhase
error scanning /nix/store/57c0hxqan3a2m47k4qpwy17fn5208si1-ps-procps-3.3.17/lib: could not open file
error scanning /nix/store/57c0hxqan3a2m47k4qpwy17fn5208si1-ps-procps-3.3.17/libexec: could not open file
shrinking RPATHs of ELF executables and libraries in /nix/store/mpr0h44hzbnqw3h8incdlr1sxc26pwl9-unix-privesc-check-unresholved-1.4
checking for references to /build/ in /nix/store/mpr0h44hzbnqw3h8incdlr1sxc26pwl9-unix-privesc-check-unresholved-1.4...
binlore for /nix/store/i38kh84vidpjjamv69zvvb474m59igv8-net-tools-2.10 written to /nix/store/w7x5lxpbjf1x5fygr7ysvs9y6f24rh5s-net-tools-2.10-binlore
patching script interpreter paths in /nix/store/mpr0h44hzbnqw3h8incdlr1sxc26pwl9-unix-privesc-check-unresholved-1.4
/nix/store/mpr0h44hzbnqw3h8incdlr1sxc26pwl9-unix-privesc-check-unresholved-1.4/bin/unix-privesc-check: interpreter directive changed from "#!/bin/sh" to "/nix/store/cjbyb45nxiqidj95c4k1mh65azn1x896-bash-5.2-p21/bin/sh"
binlore for /nix/store/57c0hxqan3a2m47k4qpwy17fn5208si1-ps-procps-3.3.17 written to /nix/store/8pp74cckg15qh3hp2avkhj88218q3frq-ps-procps-3.3.17-binlore
stripping (with command strip and flags -S -p) in  /nix/store/mpr0h44hzbnqw3h8incdlr1sxc26pwl9-unix-privesc-check-unresholved-1.4/bin
building '/nix/store/p9i7wgv0f02gp26by2fa563q0h0gz4va-unix-privesc-check-unresholved-1.4-binlore.drv'...
binlore for /nix/store/6zhs433c4cyaih7l65c11zm743sava5a-binutils-wrapper-2.40 written to /nix/store/j26fysv150hdgrmr8vfsy0hfprbf3nk5-binutils-wrapper-2.40-binlore
generating binlore for /nix/store/mpr0h44hzbnqw3h8incdlr1sxc26pwl9-unix-privesc-check-unresholved-1.4 by running:
/nix/store/5j4x20ll0n0sw11q7l71aczm15v953jz-yara-4.4.0/bin/yara --scan-list --recursive /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yar <(printf '%s\n' /nix/store/mpr0h44hzbnqw3h8incdlr1sxc26pwl9-unix-privesc-check-unresholved-1.4/{bin,lib,libexec}) | /nix/store/angcn8nwmm0yagv2mxpxbc680n4ya2ll-yallback-0.2.0/bin/yallback /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall
error scanning /nix/store/mpr0h44hzbnqw3h8incdlr1sxc26pwl9-unix-privesc-check-unresholved-1.4/lib: could not open file
error scanning /nix/store/mpr0h44hzbnqw3h8incdlr1sxc26pwl9-unix-privesc-check-unresholved-1.4/libexec: could not open file
binlore for /nix/store/mpr0h44hzbnqw3h8incdlr1sxc26pwl9-unix-privesc-check-unresholved-1.4 written to /nix/store/ghy7wgh1nwrjr0n6ns27b6d87na63d7n-unix-privesc-check-unresholved-1.4-binlore
copying path '/nix/store/bpv7938fp2fj4cs7z89ldzgg1248i6va-resholve-0.9.1' from 'https://cache.nixos.org'...
building '/nix/store/3s8q8yr21pz1wqpw0iczfv1cdyvnjzpq-postgresql-15.5-binlore.drv'...
generating binlore for /nix/store/xgjcnbg2qj6kly471hgg6bn80bsn43d7-postgresql-15.5 by running:
/nix/store/5j4x20ll0n0sw11q7l71aczm15v953jz-yara-4.4.0/bin/yara --scan-list --recursive /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yar <(printf '%s\n' /nix/store/xgjcnbg2qj6kly471hgg6bn80bsn43d7-postgresql-15.5/{bin,lib,libexec}) | /nix/store/angcn8nwmm0yagv2mxpxbc680n4ya2ll-yallback-0.2.0/bin/yallback /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall
error scanning /nix/store/xgjcnbg2qj6kly471hgg6bn80bsn43d7-postgresql-15.5/libexec: could not open file
binlore for /nix/store/xgjcnbg2qj6kly471hgg6bn80bsn43d7-postgresql-15.5 written to /nix/store/d8sazlp5iqi63jky90nwi569jnfrfkw5-postgresql-15.5-binlore
building '/nix/store/f3ci3j8frpkmcwzpq2b5hxsh5n2g4h1j-more-binlore.drv'...
substituteStream(): WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file '/nix/store/cisqp7pslm5032cp9gy18nfdlp5an34g-more-binlore/execers')
substituteStream(): WARNING: pattern /nix/store/mpr0h44hzbnqw3h8incdlr1sxc26pwl9-unix-privesc-check-unresholved-1.4/ doesn't match anything in file '/nix/store/cisqp7pslm5032cp9gy18nfdlp5an34g-more-binlore/wrappers'
building '/nix/store/r8mi91l93rh1srrwfrh2n2hhwc9hjmw1-unix-privesc-check-1.4.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/mpr0h44hzbnqw3h8incdlr1sxc26pwl9-unix-privesc-check-unresholved-1.4
source root is unix-privesc-check-unresholved-1.4
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: installPhase
Running phase: fixupPhase
[resholve context] : invoking resholve with PWD=/nix/store/95vgpg6hq829fhqbykiifzav6pf3bzfg-unix-privesc-check-1.4
[resholve context] RESHOLVE_LORE=/nix/store/cisqp7pslm5032cp9gy18nfdlp5an34g-more-binlore
[resholve context] RESHOLVE_EXECER='cannot:/nix/store/dvvb6frpdnimidx1f51zjgi3af8rlny1-glibc-2.38-27-bin/bin/ldd cannot:/nix/store/xgjcnbg2qj6kly471hgg6bn80bsn43d7-postgresql-15.5/bin/psql cannot:/nix/store/4idjhhrwky07qj8bq7xml7gi9frw4ss5-openssh-9.6p1/bin/ssh-add cannot:/nix/store/c9rqpsd8b3l82z0fjz90n7x28nkc0240-util-linux-2.39.3-bin/bin/swapon'
[resholve context] RESHOLVE_FAKE='external:'\''lanscan'\'';'\''mount'\'';'\''passwd'\'''
[resholve context] RESHOLVE_INPUTS=/nix/store/w48cndp5bwz4x4l49yr2gbz09g6f91dq-gawk-5.2.2/bin:/nix/store/cjbyb45nxiqidj95c4k1mh65azn1x896-bash-5.2-p21/bin:/nix/store/6zhs433c4cyaih7l65c11zm743sava5a-binutils-wrapper-2.40/bin:/nix/store/5idwbbv23b6vnqdicx97s3hsgrwwnj7j-coreutils-9.4/bin:/nix/store/kv5fs6gk153xkg4qzrnk0cs8myrc1wki-file-5.45/bin:/nix/store/4ajik70nplhkb8ndn3gqh7v0b09hmvg9-findutils-4.9.0/bin:/nix/store/dvvb6frpdnimidx1f51zjgi3af8rlny1-glibc-2.38-27-bin/bin:/nix/store/6i00hdmzlj56qy500p5gb5v88wfj6nhg-gnugrep-3.11/bin:/nix/store/9zial3lqry9f7rsw31r7vs5p1mnb7lan-gnused-4.9/bin:/nix/store/i38kh84vidpjjamv69zvvb474m59igv8-net-tools-2.10/bin:/nix/store/4idjhhrwky07qj8bq7xml7gi9frw4ss5-openssh-9.6p1/bin:/nix/store/xgjcnbg2qj6kly471hgg6bn80bsn43d7-postgresql-15.5/bin:/nix/store/57c0hxqan3a2m47k4qpwy17fn5208si1-ps-procps-3.3.17/bin:/nix/store/c9rqpsd8b3l82z0fjz90n7x28nkc0240-util-linux-2.39.3-bin/bin:/nix/store/czis9iqs3ph8rxkndks4lf2qgh752yf4-which-2.21/bin
[resholve context] RESHOLVE_INTERPRETER=/nix/store/cjbyb45nxiqidj95c4k1mh65azn1x896-bash-5.2-p21/bin/bash
[resholve context] /nix/store/bpv7938fp2fj4cs7z89ldzgg1248i6va-resholve-0.9.1/bin/resholve --overwrite bin/unix-privesc-check
Overwrote '/nix/store/95vgpg6hq829fhqbykiifzav6pf3bzfg-unix-privesc-check-1.4/bin/unix-privesc-check'
shrinking RPATHs of ELF executables and libraries in /nix/store/95vgpg6hq829fhqbykiifzav6pf3bzfg-unix-privesc-check-1.4
checking for references to /build/ in /nix/store/95vgpg6hq829fhqbykiifzav6pf3bzfg-unix-privesc-check-1.4...
patching script interpreter paths in /nix/store/95vgpg6hq829fhqbykiifzav6pf3bzfg-unix-privesc-check-1.4
stripping (with command strip and flags -S -p) in  /nix/store/95vgpg6hq829fhqbykiifzav6pf3bzfg-unix-privesc-check-1.4/bin
/nix/store/95vgpg6hq829fhqbykiifzav6pf3bzfg-unix-privesc-check-1.4
```
```
$ ./result/bin/unix-privesc-check 
unix-privesc-check v1.4 ( http://pentestmonkey.net/tools/unix-privesc-check )

Usage: unix-privesc-check { standard | detailed }

"standard" mode: Speed-optimised check of lots of security settings.

"detailed" mode: Same as standard mode, but also checks perms of open file
                 handles and called files (e.g. parsed from shell scripts,
                 linked .so files).  This mode is slow and prone to false 
                 positives but might help you find more subtle flaws in 3rd
                 party programs.

This script checks file permissions and other settings that could allow
local users to escalate privileges.

Use of this script is only permitted on systems which you have been granted
legal permission to perform a security assessment of.  Apart from this 
condition the GPL v2 applies.

Search the output for the word 'WARNING'.  If you don't see it then this
script didn't find any problems.
```
```
$ ./result/bin/unix-privesc-check standard
Assuming the OS is: linux
/nix/store/czis9iqs3ph8rxkndks4lf2qgh752yf4-which-2.21/bin/which: no file in (/run/wrappers/bin:/home/sebastian/.nix-profile/bin:/nix/profile/bin:/home/sebastian/.local/state/nix/profile/bin:/etc/profiles/per-user/sebastian/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin:/usr/bin:/bin:/sbin:/usr/sbin)
ERROR: Dependend program 'file' is mising.  Can't run.  Sorry!
```
