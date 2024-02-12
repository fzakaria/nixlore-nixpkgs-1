From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-utils: unstable-2022-11-06 -> 1.2.0, resholve
Date: Mon, 12 Feb 2024 23:02:55 +0000
Message-ID: <285233.c1939753218@nixpkgs.nixlore.dev>
In-Reply-To: <285233@nixpkgs.nixlore.dev>
References: <285233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285233#issuecomment-1939753218
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`resholve` breaks cross-compilation and `xdg-utils` is a reverse dep of a lot of packages.
````
$ nix build ".#pkgsCross.aarch64-multiplatform.xdg-utils" --keep-failed --keep-going
these 27 derivations will be built:
  /nix/store/c1sbqz708i45rx8lf1n95hsk7v7hvhhz-procmail-aarch64-unknown-linux-gnu-3.24.drv
  /nix/store/3cqa7lkkjjzn7g7zvjw9q1d9dkxqwngq-procmail-aarch64-unknown-linux-gnu-3.24-binlore.drv
  /nix/store/bmqpg06vhna79rd3c9f4snw0rxbk48yy-gnugrep-aarch64-unknown-linux-gnu-3.11-binlore.drv
  /nix/store/g7aw6rh0yllvmh6947bmkbdc1n9ld1a4-dbus-aarch64-unknown-linux-gnu-1.14.10-binlore.drv
  /nix/store/gi58pczapj6s138f033yn9fmabk2grlp-xdg-user-dirs-aarch64-unknown-linux-gnu-0.18-binlore.drv
  /nix/store/gr95di5m61z9mjp1bbjhz7hqyxy3m9qq-coreutils-aarch64-unknown-linux-gnu-9.4-binlore.drv
  /nix/store/wdbf5kk3dbrrp6g7z8h9n1x897mlha8z-gnused-aarch64-unknown-linux-gnu-4.9-binlore.drv
  /nix/store/3z67j867c0f24k1fjyf8kq36h8vwq6x2-more-binlore.drv
  /nix/store/424nknk5yfjwh3ingv7szgfw663zn4j6-perl-aarch64-unknown-linux-gnu-5.38.2-binlore.drv
  /nix/store/7xsypq69bjf6zrknxkp1f8xvdkjzhf54-gawk-aarch64-unknown-linux-gnu-5.2.2-binlore.drv
  /nix/store/6w9cbgvqayacy2pxkih24i8ipr2da4yr-more-binlore.drv
  /nix/store/h08yllwbqr0xx6d9k3x1ah97fq5c7j4p-python2.7-oildev-unstable-2021-07-14.drv
  /nix/store/794yk8ynmizfr43ad5sa93q2nwhrn3lw-resholve-0.9.1.drv
  /nix/store/h93yrrrhf8cmi4vd1v592010jbrlcvxa-net-tools-aarch64-unknown-linux-gnu-2.10-binlore.drv
  /nix/store/lcz6r397an1wzq38dvbpm1ypys8p4miv-procps-aarch64-unknown-linux-gnu-3.3.17-binlore.drv
  /nix/store/l1zs03hglr9vyxy688yf553wb6611nxm-lockfile-progs-aarch64-unknown-linux-gnu-0.1.19.drv
  /nix/store/xakczbl1hrnm7cprdxx2v5d1fwchkk98-lockfile-progs-aarch64-unknown-linux-gnu-0.1.19-binlore.drv
  /nix/store/8knpc6nk91ahzqfi3smq1jxsd0rfgy26-more-binlore.drv
  /nix/store/cz2r7zwmgvihq63ad0jzhqbmlzlw4jym-jq-aarch64-unknown-linux-gnu-1.7.1-binlore.drv
  /nix/store/m9g9adqxcap6cd2yjhgbpc7nwakc6nkx-glib-aarch64-unknown-linux-gnu-2.78.4-binlore.drv
  /nix/store/hrqm0279sbihl2ja65xaigm675j8c6gv-more-binlore.drv
  /nix/store/qq9pvqxwngaxj1fg33b8hvkjissmzjrz-more-binlore.drv
  /nix/store/rk95cf1dlmpkljlwkbrsi6k635s7f6bz-more-binlore.drv
  /nix/store/pyyjj5sxp05z813w05lp6330279v19sa-file-aarch64-unknown-linux-gnu-5.45-binlore.drv
  /nix/store/sj4p39ydm8p9j40cvlvcsikfrp87g4bm-more-binlore.drv
  /nix/store/zpbw04maxkaxrwhkgbj4xciqvrfv6rih-more-binlore.drv
  /nix/store/pi9rplnq55ks17xcpm4cvxs55ab7hwq5-xdg-utils-aarch64-unknown-linux-gnu-1.2.0.drv
warning: Ignoring setting 'auto-allocate-uids' because experimental feature 'auto-allocate-uids' is not enabled
warning: Ignoring setting 'impure-env' because experimental feature 'configurable-impure-env' is not enabled
building '/nix/store/l1zs03hglr9vyxy688yf553wb6611nxm-lockfile-progs-aarch64-unknown-linux-gnu-0.1.19.drv'...
building '/nix/store/c1sbqz708i45rx8lf1n95hsk7v7hvhhz-procmail-aarch64-unknown-linux-gnu-3.24.drv'...
building '/nix/store/gr95di5m61z9mjp1bbjhz7hqyxy3m9qq-coreutils-aarch64-unknown-linux-gnu-9.4-binlore.drv'...
building '/nix/store/g7aw6rh0yllvmh6947bmkbdc1n9ld1a4-dbus-aarch64-unknown-linux-gnu-1.14.10-binlore.drv'...
building '/nix/store/pyyjj5sxp05z813w05lp6330279v19sa-file-aarch64-unknown-linux-gnu-5.45-binlore.drv'...
building '/nix/store/7xsypq69bjf6zrknxkp1f8xvdkjzhf54-gawk-aarch64-unknown-linux-gnu-5.2.2-binlore.drv'...
building '/nix/store/m9g9adqxcap6cd2yjhgbpc7nwakc6nkx-glib-aarch64-unknown-linux-gnu-2.78.4-binlore.drv'...
building '/nix/store/bmqpg06vhna79rd3c9f4snw0rxbk48yy-gnugrep-aarch64-unknown-linux-gnu-3.11-binlore.drv'...
building '/nix/store/wdbf5kk3dbrrp6g7z8h9n1x897mlha8z-gnused-aarch64-unknown-linux-gnu-4.9-binlore.drv'...
building '/nix/store/cz2r7zwmgvihq63ad0jzhqbmlzlw4jym-jq-aarch64-unknown-linux-gnu-1.7.1-binlore.drv'...
lockfile-progs-aarch64-unknown-linux-gnu> Running phase: unpackPhase
lockfile-progs-aarch64-unknown-linux-gnu> unpacking source archive /nix/store/i5p9l4n8ijv2yh1ssz65iy4is1n92qal-lockfile-progs_0.1.19.tar.gz
lockfile-progs-aarch64-unknown-linux-gnu> source root is lockfile-progs-0.1.19
lockfile-progs-aarch64-unknown-linux-gnu> setting SOURCE_DATE_EPOCH to timestamp 1630690855 of file lockfile-progs-0.1.19/debian/changelog
lockfile-progs-aarch64-unknown-linux-gnu> Running phase: patchPhase
lockfile-progs-aarch64-unknown-linux-gnu> Running phase: updateAutotoolsGnuConfigScriptsPhase
lockfile-progs-aarch64-unknown-linux-gnu> Running phase: updateAutotoolsGnuConfigScriptsPhase
lockfile-progs-aarch64-unknown-linux-gnu> Running phase: configurePhase
lockfile-progs-aarch64-unknown-linux-gnu> no configure script, doing nothing
lockfile-progs-aarch64-unknown-linux-gnu> Running phase: buildPhase
lockfile-progs-aarch64-unknown-linux-gnu> build flags: SHELL=/nix/store/5l50g7kzj7v0rdhshld1vx46rf2k5lf9-bash-5.2p26/bin/bash
lockfile-progs-aarch64-unknown-linux-gnu> aarch64-unknown-linux-gnu-gcc -g -Wall -Wformat-security -Werror -O2 -fwrapv -fno-strict-aliasing   -c -o lockfile-progs.o lockfile-progs.c
lockfile-progs-aarch64-unknown-linux-gnu> aarch64-unknown-linux-gnu-gcc -o lockfile-create  lockfile-progs.o -llockfile
procmail-aarch64-unknown-linux-gnu> Running phase: unpackPhase
procmail-aarch64-unknown-linux-gnu> unpacking source archive /nix/store/grx01vhhkk5bpmdw7c646d0xq6x5m3a4-v3.24.tar.gz
procmail-aarch64-unknown-linux-gnu> source root is procmail-3.24
procmail-aarch64-unknown-linux-gnu> setting SOURCE_DATE_EPOCH to timestamp 1646214776 of file procmail-3.24/src/variables.h
procmail-aarch64-unknown-linux-gnu> Running phase: patchPhase
procmail-aarch64-unknown-linux-gnu> applying patch /nix/store/hpf2arzp9iyz6vjb6ssghnm4i4wcvzh0-clang-16.patch
procmail-aarch64-unknown-linux-gnu> patching file initmake
procmail-aarch64-unknown-linux-gnu> patching file src/autoconf
procmail-aarch64-unknown-linux-gnu> Running phase: updateAutotoolsGnuConfigScriptsPhase
procmail-aarch64-unknown-linux-gnu> Running phase: updateAutotoolsGnuConfigScriptsPhase
procmail-aarch64-unknown-linux-gnu> Running phase: configurePhase
procmail-aarch64-unknown-linux-gnu> no configure script, doing nothing
procmail-aarch64-unknown-linux-gnu> Running phase: buildPhase
procmail-aarch64-unknown-linux-gnu> build flags: SHELL=/nix/store/5l50g7kzj7v0rdhshld1vx46rf2k5lf9-bash-5.2p26/bin/bash
procmail-aarch64-unknown-linux-gnu> /bin/sh ./initmake /bin/sh "/nix/store/5l50g7kzj7v0rdhshld1vx46rf2k5lf9-bash-5.2p26/bin/bash" "rm -f" "mv -f" "ln" \
procmail-aarch64-unknown-linux-gnu>  "-lm -ldir -lx -lsocket -lnet -linet -lnsl_s -lnsl_i -lnsl -lsun -lgen -lsockdns -ldl" \
procmail-aarch64-unknown-linux-gnu>  "/lib /usr/lib /usr/local/lib" \
procmail-aarch64-unknown-linux-gnu>  /dev/null "make" o \
procmail-aarch64-unknown-linux-gnu>  "aarch64-unknown-linux-gnu-gcc" "-O  " "-s -lm " "procmail lockfile formail mailstat" \
procmail-aarch64-unknown-linux-gnu>  "procmail formail lockfile mailstat" \
procmail-aarch64-unknown-linux-gnu>  "procmailrc procmailsc procmailex" "src man" \
procmail-aarch64-unknown-linux-gnu>  "/nix/store/57g24b211fs148pp9017ycs20vf5ia9j-procmail-aarch64-unknown-linux-gnu-3.24/bin" \
procmail-aarch64-unknown-linux-gnu>  "strip"
procmail-aarch64-unknown-linux-gnu> aarch64-unknown-linux-gnu-gcc seems to work fine, using that as the C-compiler
coreutils-aarch64-unknown-linux-gnu> generating binlore for /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4 by running:
coreutils-aarch64-unknown-linux-gnu> /nix/store/pvqlvrcqzya8zh3zzks54bwh8xjq72jl-yara-aarch64-unknown-linux-gnu-4.4.0/bin/yara --scan-list --recursive /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yar <(printf '%s\n' /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/{bin,lib,libexec}) | /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/yallback /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall
coreutils-aarch64-unknown-linux-gnu> using /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/overrides/coreutils- to generate overriden binlore for /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4
coreutils-aarch64-unknown-linux-gnu> /build/.attr-0l2nkwhif96f51f4amnlf414lhl4rv9vh8iffyp431v6s28gsr90: line 21: /nix/store/pvqlvrcqzya8zh3zzks54bwh8xjq72jl-yara-aarch64-unknown-linux-gnu-4.4.0/bin/yara: cannot execute binary file: Exec format error
coreutils-aarch64-unknown-linux-gnu> /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/.yallback-wrapped: line 4: shopt: progcomp: invalid shell option name
coreutils-aarch64-unknown-linux-gnu> /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall: line 8: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/mktemp: cannot execute binary file: Exec format error
coreutils-aarch64-unknown-linux-gnu> /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall: line 8: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/mktemp: cannot execute binary file: Exec format error
coreutils-aarch64-unknown-linux-gnu> /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/.yallback-wrapped: line 31: compgen: command not found
coreutils-aarch64-unknown-linux-gnu> /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/.yallback-wrapped: line 31: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/sort: cannot execute binary file: Exec format error
coreutils-aarch64-unknown-linux-gnu> /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/.yallback-wrapped: line 159: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/sort: cannot execute binary file: Exec format error
coreutils-aarch64-unknown-linux-gnu> /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall: line 54: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/sort: cannot execute binary file: Exec format error
coreutils-aarch64-unknown-linux-gnu> /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall: line 55: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/sort: cannot execute binary file: Exec format error
dbus-aarch64-unknown-linux-gnu> generating binlore for /nix/store/3cq9vw80j3lhkdhf0l98w6mpvhyw95c0-dbus-aarch64-unknown-linux-gnu-1.14.10 by running:
dbus-aarch64-unknown-linux-gnu> /nix/store/pvqlvrcqzya8zh3zzks54bwh8xjq72jl-yara-aarch64-unknown-linux-gnu-4.4.0/bin/yara --scan-list --recursive /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yar <(printf '%s\n' /nix/store/3cq9vw80j3lhkdhf0l98w6mpvhyw95c0-dbus-aarch64-unknown-linux-gnu-1.14.10/{bin,lib,libexec}) | /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/yallback /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall
dbus-aarch64-unknown-linux-gnu> /build/.attr-0l2nkwhif96f51f4amnlf414lhl4rv9vh8iffyp431v6s28gsr90: line 21: /nix/store/pvqlvrcqzya8zh3zzks54bwh8xjq72jl-yara-aarch64-unknown-linux-gnu-4.4.0/bin/yara: cannot execute binary file: Exec format error
dbus-aarch64-unknown-linux-gnu> /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/.yallback-wrapped: line 4: shopt: progcomp: invalid shell option name
dbus-aarch64-unknown-linux-gnu> /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall: line 8: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/mktemp: cannot execute binary file: Exec format error
dbus-aarch64-unknown-linux-gnu> /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall: line 8: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/mktemp: cannot execute binary file: Exec format error
dbus-aarch64-unknown-linux-gnu> /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/.yallback-wrapped: line 31: compgen: command not found
dbus-aarch64-unknown-linux-gnu> /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/.yallback-wrapped: line 31: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/sort: cannot execute binary file: Exec format error
dbus-aarch64-unknown-linux-gnu> /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/.yallback-wrapped: line 159: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/sort: cannot execute binary file: Exec formaterror
dbus-aarch64-unknown-linux-gnu> /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall: line 54: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/sort: cannot execute binary file: Exec format error
dbus-aarch64-unknown-linux-gnu> /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall: line 55: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/sort: cannot execute binary file: Exec format error
file-aarch64-unknown-linux-gnu> generating binlore for /nix/store/h18hh0dvgc712swys6dx5v4mkh57b4di-file-aarch64-unknown-linux-gnu-5.45 by running:
file-aarch64-unknown-linux-gnu> /nix/store/pvqlvrcqzya8zh3zzks54bwh8xjq72jl-yara-aarch64-unknown-linux-gnu-4.4.0/bin/yara --scan-list --recursive /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yar <(printf '%s\n' /nix/store/h18hh0dvgc712swys6dx5v4mkh57b4di-file-aarch64-unknown-linux-gnu-5.45/{bin,lib,libexec}) | /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/yallback /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall
file-aarch64-unknown-linux-gnu> /build/.attr-0l2nkwhif96f51f4amnlf414lhl4rv9vh8iffyp431v6s28gsr90: line 21: /nix/store/pvqlvrcqzya8zh3zzks54bwh8xjq72jl-yara-aarch64-unknown-linux-gnu-4.4.0/bin/yara: cannot execute binary file: Exec format error
file-aarch64-unknown-linux-gnu> /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/.yallback-wrapped: line 4: shopt: progcomp: invalid shell option name
file-aarch64-unknown-linux-gnu> /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall: line 8: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/mktemp: cannot execute binary file: Exec format error
file-aarch64-unknown-linux-gnu> /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall: line 8: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/mktemp: cannot execute binary file: Exec format error
file-aarch64-unknown-linux-gnu> /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/.yallback-wrapped: line 31: compgen: command not found
file-aarch64-unknown-linux-gnu> /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/.yallback-wrapped: line 31: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/sort: cannot execute binary file: Exec format error
file-aarch64-unknown-linux-gnu> /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/.yallback-wrapped: line 159: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/sort: cannot execute binary file: Exec formaterror
file-aarch64-unknown-linux-gnu> /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall: line 54: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/sort: cannot execute binary file: Exec format error
file-aarch64-unknown-linux-gnu> /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall: line 55: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/sort: cannot execute binary file: Exec format error
gawk-aarch64-unknown-linux-gnu> generating binlore for /nix/store/xiz23w515zgp80xz8s5dna46613yan3f-gawk-aarch64-unknown-linux-gnu-5.2.2 by running:
gawk-aarch64-unknown-linux-gnu> /nix/store/pvqlvrcqzya8zh3zzks54bwh8xjq72jl-yara-aarch64-unknown-linux-gnu-4.4.0/bin/yara --scan-list --recursive /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yar <(printf '%s\n' /nix/store/xiz23w515zgp80xz8s5dna46613yan3f-gawk-aarch64-unknown-linux-gnu-5.2.2/{bin,lib,libexec}) | /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/yallback /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall
gawk-aarch64-unknown-linux-gnu> /build/.attr-0l2nkwhif96f51f4amnlf414lhl4rv9vh8iffyp431v6s28gsr90: line 21: /nix/store/pvqlvrcqzya8zh3zzks54bwh8xjq72jl-yara-aarch64-unknown-linux-gnu-4.4.0/bin/yara: cannot execute binary file: Exec format error
gawk-aarch64-unknown-linux-gnu> /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/.yallback-wrapped: line 4: shopt: progcomp: invalid shell option name
gawk-aarch64-unknown-linux-gnu> /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall: line 8: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/mktemp: cannot execute binary file: Exec format error
gawk-aarch64-unknown-linux-gnu> /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall: line 8: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/mktemp: cannot execute binary file: Exec format error
gawk-aarch64-unknown-linux-gnu> /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/.yallback-wrapped: line 31: compgen: command not found
gawk-aarch64-unknown-linux-gnu> /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/.yallback-wrapped: line 31: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/sort: cannot execute binary file: Exec format error
gawk-aarch64-unknown-linux-gnu> /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/.yallback-wrapped: line 159: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/sort: cannot execute binary file: Exec formaterror
gawk-aarch64-unknown-linux-gnu> /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall: line 54: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/sort: cannot execute binary file: Exec format error
gawk-aarch64-unknown-linux-gnu> /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall: line 55: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/sort: cannot execute binary file: Exec format error
glib-aarch64-unknown-linux-gnu> generating binlore for /nix/store/h1qbz5xdx7l1g917v0pv1y1srv2286g0-glib-aarch64-unknown-linux-gnu-2.78.4-bin by running:
glib-aarch64-unknown-linux-gnu> /nix/store/pvqlvrcqzya8zh3zzks54bwh8xjq72jl-yara-aarch64-unknown-linux-gnu-4.4.0/bin/yara --scan-list --recursive /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yar <(printf '%s\n' /nix/store/h1qbz5xdx7l1g917v0pv1y1srv2286g0-glib-aarch64-unknown-linux-gnu-2.78.4-bin/{bin,lib,libexec}) | /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/yallback /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall
glib-aarch64-unknown-linux-gnu> /build/.attr-0l2nkwhif96f51f4amnlf414lhl4rv9vh8iffyp431v6s28gsr90: line 21: /nix/store/pvqlvrcqzya8zh3zzks54bwh8xjq72jl-yara-aarch64-unknown-linux-gnu-4.4.0/bin/yara: cannot execute binary file: Exec format error
glib-aarch64-unknown-linux-gnu> /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/.yallback-wrapped: line 4: shopt: progcomp: invalid shell option name
glib-aarch64-unknown-linux-gnu> /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall: line 8: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/mktemp: cannot execute binary file: Exec format error
glib-aarch64-unknown-linux-gnu> /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall: line 8: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/mktemp: cannot execute binary file: Exec format error
glib-aarch64-unknown-linux-gnu> /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/.yallback-wrapped: line 31: compgen: command not found
glib-aarch64-unknown-linux-gnu> /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/.yallback-wrapped: line 31: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/sort: cannot execute binary file: Exec format error
glib-aarch64-unknown-linux-gnu> /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/.yallback-wrapped: line 159: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/sort: cannot execute binary file: Exec formaterror
glib-aarch64-unknown-linux-gnu> /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall: line 54: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/sort: cannot execute binary file: Exec format error
glib-aarch64-unknown-linux-gnu> /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall: line 55: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/sort: cannot execute binary file: Exec format error
gnugrep-aarch64-unknown-linux-gnu> generating binlore for /nix/store/h47r45g6b1a53k6fk0v2mjpidc8m73mr-gnugrep-aarch64-unknown-linux-gnu-3.11 by running:
gnugrep-aarch64-unknown-linux-gnu> /nix/store/pvqlvrcqzya8zh3zzks54bwh8xjq72jl-yara-aarch64-unknown-linux-gnu-4.4.0/bin/yara --scan-list --recursive /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yar <(printf '%s\n' /nix/store/h47r45g6b1a53k6fk0v2mjpidc8m73mr-gnugrep-aarch64-unknown-linux-gnu-3.11/{bin,lib,libexec}) | /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/yallback /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall
gnugrep-aarch64-unknown-linux-gnu> /build/.attr-0l2nkwhif96f51f4amnlf414lhl4rv9vh8iffyp431v6s28gsr90: line 21: /nix/store/pvqlvrcqzya8zh3zzks54bwh8xjq72jl-yara-aarch64-unknown-linux-gnu-4.4.0/bin/yara: cannot execute binary file: Exec format error
gnugrep-aarch64-unknown-linux-gnu> /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/.yallback-wrapped: line 4: shopt: progcomp: invalid shell option name
gnugrep-aarch64-unknown-linux-gnu> /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall: line 8: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/mktemp: cannot execute binary file: Exec format error
gnugrep-aarch64-unknown-linux-gnu> /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall: line 8: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/mktemp: cannot execute binary file: Exec format error
gnugrep-aarch64-unknown-linux-gnu> /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/.yallback-wrapped: line 31: compgen: command not found
gnugrep-aarch64-unknown-linux-gnu> /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/.yallback-wrapped: line 31: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/sort: cannot execute binary file: Exec format error
gnugrep-aarch64-unknown-linux-gnu> /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/.yallback-wrapped: line 159: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/sort: cannot execute binary file: Exec format error
gnugrep-aarch64-unknown-linux-gnu> /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall: line 54: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/sort: cannot execute binary file: Exec format error
gnugrep-aarch64-unknown-linux-gnu> /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall: line 55: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/sort: cannot execute binary file: Exec format error
gnused-aarch64-unknown-linux-gnu> generating binlore for /nix/store/djhw7j0p8m8biy8cafgxyg7bdgq96m56-gnused-aarch64-unknown-linux-gnu-4.9 by running:
gnused-aarch64-unknown-linux-gnu> /nix/store/pvqlvrcqzya8zh3zzks54bwh8xjq72jl-yara-aarch64-unknown-linux-gnu-4.4.0/bin/yara --scan-list --recursive /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yar <(printf '%s\n' /nix/store/djhw7j0p8m8biy8cafgxyg7bdgq96m56-gnused-aarch64-unknown-linux-gnu-4.9/{bin,lib,libexec}) | /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/yallback /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall
note: keeping build directory '/comp-temp/nix-build-coreutils-aarch64-unknown-linux-gnu-9.4-binlore.drv-1'
error: builder for '/nix/store/gr95di5m61z9mjp1bbjhz7hqyxy3m9qq-coreutils-aarch64-unknown-linux-gnu-9.4-binlore.drv' failed with exit code 126;
       last 12 log lines:
       > generating binlore for /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4 by running:
       > /nix/store/pvqlvrcqzya8zh3zzks54bwh8xjq72jl-yara-aarch64-unknown-linux-gnu-4.4.0/bin/yara --scan-list --recursive /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yar <(printf '%s\n' /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/{bin,lib,libexec}) | /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/yallback /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall
       > using /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/overrides/coreutils- to generate overriden binlore for /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4
       > /build/.attr-0l2nkwhif96f51f4amnlf414lhl4rv9vh8iffyp431v6s28gsr90: line 21: /nix/store/pvqlvrcqzya8zh3zzks54bwh8xjq72jl-yara-aarch64-unknown-linux-gnu-4.4.0/bin/yara: cannot execute binary file: Exec format error
       > /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/.yallback-wrapped: line 4: shopt: progcomp: invalid shell option name
       > /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall: line 8: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/mktemp: cannot execute binary file: Exec format error
       > /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall: line 8: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/mktemp: cannot execute binary file: Exec format error
       > /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/.yallback-wrapped: line 31: compgen: command not found
       > /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/.yallback-wrapped: line 31: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/sort: cannot execute binary file: Exec format error
       > /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/.yallback-wrapped: line 159: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/sort: cannot execute binary file: Exec format error
       > /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall: line 54: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/sort: cannot execute binary file: Exec format error
       > /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall: line 55: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/sort: cannot execute binary file: Exec format error
       For full logs, run 'nix log /nix/store/gr95di5m61z9mjp1bbjhz7hqyxy3m9qq-coreutils-aarch64-unknown-linux-gnu-9.4-binlore.drv'.
note: keeping build directory '/comp-temp/nix-build-dbus-aarch64-unknown-linux-gnu-1.14.10-binlore.drv-1'
error: builder for '/nix/store/g7aw6rh0yllvmh6947bmkbdc1n9ld1a4-dbus-aarch64-unknown-linux-gnu-1.14.10-binlore.drv' failed with exit code 126;
       last 11 log lines:
       > generating binlore for /nix/store/3cq9vw80j3lhkdhf0l98w6mpvhyw95c0-dbus-aarch64-unknown-linux-gnu-1.14.10 by running:
       > /nix/store/pvqlvrcqzya8zh3zzks54bwh8xjq72jl-yara-aarch64-unknown-linux-gnu-4.4.0/bin/yara --scan-list --recursive /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yar <(printf '%s\n' /nix/store/3cq9vw80j3lhkdhf0l98w6mpvhyw95c0-dbus-aarch64-unknown-linux-gnu-1.14.10/{bin,lib,libexec}) | /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/yallback /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall
       > /build/.attr-0l2nkwhif96f51f4amnlf414lhl4rv9vh8iffyp431v6s28gsr90: line 21: /nix/store/pvqlvrcqzya8zh3zzks54bwh8xjq72jl-yara-aarch64-unknown-linux-gnu-4.4.0/bin/yara: cannot execute binary file: Exec format error
       > /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/.yallback-wrapped: line 4: shopt: progcomp: invalid shell option name
       > /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall: line 8: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/mktemp: cannot execute binary file: Exec format error
       > /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall: line 8: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/mktemp: cannot execute binary file: Exec format error
       > /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/.yallback-wrapped: line 31: compgen: command not found
       > /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/.yallback-wrapped: line 31: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/sort: cannot execute binary file: Exec format error
       > /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/.yallback-wrapped: line 159: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/sort: cannot execute binary file: Exec format error
       > /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall: line 54: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/sort: cannot execute binary file: Exec format error
       > /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall: line 55: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/sort: cannot execute binary file: Exec format error
       For full logs, run 'nix log /nix/store/g7aw6rh0yllvmh6947bmkbdc1n9ld1a4-dbus-aarch64-unknown-linux-gnu-1.14.10-binlore.drv'.
note: keeping build directory '/comp-temp/nix-build-file-aarch64-unknown-linux-gnu-5.45-binlore.drv-1'
error: builder for '/nix/store/pyyjj5sxp05z813w05lp6330279v19sa-file-aarch64-unknown-linux-gnu-5.45-binlore.drv' failed with exit code 126;
       last 11 log lines:
       > generating binlore for /nix/store/h18hh0dvgc712swys6dx5v4mkh57b4di-file-aarch64-unknown-linux-gnu-5.45 by running:
       > /nix/store/pvqlvrcqzya8zh3zzks54bwh8xjq72jl-yara-aarch64-unknown-linux-gnu-4.4.0/bin/yara --scan-list --recursive /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yar <(printf '%s\n' /nix/store/h18hh0dvgc712swys6dx5v4mkh57b4di-file-aarch64-unknown-linux-gnu-5.45/{bin,lib,libexec}) | /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/yallback /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall
       > /build/.attr-0l2nkwhif96f51f4amnlf414lhl4rv9vh8iffyp431v6s28gsr90: line 21: /nix/store/pvqlvrcqzya8zh3zzks54bwh8xjq72jl-yara-aarch64-unknown-linux-gnu-4.4.0/bin/yara: cannot execute binary file: Exec format error
       > /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/.yallback-wrapped: line 4: shopt: progcomp: invalid shell option name
       > /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall: line 8: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/mktemp: cannot execute binary file: Exec format error
       > /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall: line 8: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/mktemp: cannot execute binary file: Exec format error
       > /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/.yallback-wrapped: line 31: compgen: command not found
       > /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/.yallback-wrapped: line 31: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/sort: cannot execute binary file: Exec format error
       > /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/.yallback-wrapped: line 159: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/sort: cannot execute binary file: Exec format error
       > /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall: line 54: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/sort: cannot execute binary file: Exec format error
       > /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall: line 55: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/sort: cannot execute binary file: Exec format error
       For full logs, run 'nix log /nix/store/pyyjj5sxp05z813w05lp6330279v19sa-file-aarch64-unknown-linux-gnu-5.45-binlore.drv'.
note: keeping build directory '/comp-temp/nix-build-gawk-aarch64-unknown-linux-gnu-5.2.2-binlore.drv-1'
error: builder for '/nix/store/7xsypq69bjf6zrknxkp1f8xvdkjzhf54-gawk-aarch64-unknown-linux-gnu-5.2.2-binlore.drv' failed with exit code 126;
       last 11 log lines:
       > generating binlore for /nix/store/xiz23w515zgp80xz8s5dna46613yan3f-gawk-aarch64-unknown-linux-gnu-5.2.2 by running:
       > /nix/store/pvqlvrcqzya8zh3zzks54bwh8xjq72jl-yara-aarch64-unknown-linux-gnu-4.4.0/bin/yara --scan-list --recursive /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yar <(printf '%s\n' /nix/store/xiz23w515zgp80xz8s5dna46613yan3f-gawk-aarch64-unknown-linux-gnu-5.2.2/{bin,lib,libexec}) | /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/yallback /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall
       > /build/.attr-0l2nkwhif96f51f4amnlf414lhl4rv9vh8iffyp431v6s28gsr90: line 21: /nix/store/pvqlvrcqzya8zh3zzks54bwh8xjq72jl-yara-aarch64-unknown-linux-gnu-4.4.0/bin/yara: cannot execute binary file: Exec format error
       > /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/.yallback-wrapped: line 4: shopt: progcomp: invalid shell option name
       > /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall: line 8: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/mktemp: cannot execute binary file: Exec format error
       > /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall: line 8: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/mktemp: cannot execute binary file: Exec format error
       > /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/.yallback-wrapped: line 31: compgen: command not found
       > /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/.yallback-wrapped: line 31: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/sort: cannot execute binary file: Exec format error
       > /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/.yallback-wrapped: line 159: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/sort: cannot execute binary file: Exec format error
       > /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall: line 54: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/sort: cannot execute binary file: Exec format error
       > /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall: line 55: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/sort: cannot execute binary file: Exec format error
       For full logs, run 'nix log /nix/store/7xsypq69bjf6zrknxkp1f8xvdkjzhf54-gawk-aarch64-unknown-linux-gnu-5.2.2-binlore.drv'.
note: keeping build directory '/comp-temp/nix-build-glib-aarch64-unknown-linux-gnu-2.78.4-binlore.drv-1'
error: builder for '/nix/store/m9g9adqxcap6cd2yjhgbpc7nwakc6nkx-glib-aarch64-unknown-linux-gnu-2.78.4-binlore.drv' failed with exit code 126;
       last 11 log lines:
       > generating binlore for /nix/store/h1qbz5xdx7l1g917v0pv1y1srv2286g0-glib-aarch64-unknown-linux-gnu-2.78.4-bin by running:
       > /nix/store/pvqlvrcqzya8zh3zzks54bwh8xjq72jl-yara-aarch64-unknown-linux-gnu-4.4.0/bin/yara --scan-list --recursive /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yar <(printf '%s\n' /nix/store/h1qbz5xdx7l1g917v0pv1y1srv2286g0-glib-aarch64-unknown-linux-gnu-2.78.4-bin/{bin,lib,libexec}) | /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/yallback /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall
       > /build/.attr-0l2nkwhif96f51f4amnlf414lhl4rv9vh8iffyp431v6s28gsr90: line 21: /nix/store/pvqlvrcqzya8zh3zzks54bwh8xjq72jl-yara-aarch64-unknown-linux-gnu-4.4.0/bin/yara: cannot execute binary file: Exec format error
       > /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/.yallback-wrapped: line 4: shopt: progcomp: invalid shell option name
       > /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall: line 8: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/mktemp: cannot execute binary file: Exec format error
       > /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall: line 8: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/mktemp: cannot execute binary file: Exec format error
       > /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/.yallback-wrapped: line 31: compgen: command not found
       > /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/.yallback-wrapped: line 31: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/sort: cannot execute binary file: Exec format error
       > /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/.yallback-wrapped: line 159: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/sort: cannot execute binary file: Exec format error
       > /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall: line 54: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/sort: cannot execute binary file: Exec format error
       > /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall: line 55: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/sort: cannot execute binary file: Exec format error
       For full logs, run 'nix log /nix/store/m9g9adqxcap6cd2yjhgbpc7nwakc6nkx-glib-aarch64-unknown-linux-gnu-2.78.4-binlore.drv'.
building '/nix/store/h93yrrrhf8cmi4vd1v592010jbrlcvxa-net-tools-aarch64-unknown-linux-gnu-2.10-binlore.drv'...
building '/nix/store/424nknk5yfjwh3ingv7szgfw663zn4j6-perl-aarch64-unknown-linux-gnu-5.38.2-binlore.drv'...
building '/nix/store/lcz6r397an1wzq38dvbpm1ypys8p4miv-procps-aarch64-unknown-linux-gnu-3.3.17-binlore.drv'...
building '/nix/store/h08yllwbqr0xx6d9k3x1ah97fq5c7j4p-python2.7-oildev-unstable-2021-07-14.drv'...
building '/nix/store/gi58pczapj6s138f033yn9fmabk2grlp-xdg-user-dirs-aarch64-unknown-linux-gnu-0.18-binlore.drv'...
lockfile-progs-aarch64-unknown-linux-gnu> rm -rf bin
lockfile-progs-aarch64-unknown-linux-gnu> mkdir -p bin
lockfile-progs-aarch64-unknown-linux-gnu> cp -a lockfile-create bin
lockfile-progs-aarch64-unknown-linux-gnu> cp -a lockfile-create bin/mail-lock
lockfile-progs-aarch64-unknown-linux-gnu> cd bin && ln lockfile-create lockfile-remove
lockfile-progs-aarch64-unknown-linux-gnu> cd bin && ln lockfile-create lockfile-touch
lockfile-progs-aarch64-unknown-linux-gnu> cd bin && ln lockfile-create lockfile-check
lockfile-progs-aarch64-unknown-linux-gnu> cd bin && ln mail-lock mail-unlock
lockfile-progs-aarch64-unknown-linux-gnu> cd bin && ln mail-lock mail-touchlock
lockfile-progs-aarch64-unknown-linux-gnu> mkdir -p man
lockfile-progs-aarch64-unknown-linux-gnu> cp -a lockfile-progs.1 man
lockfile-progs-aarch64-unknown-linux-gnu> (cd man && ln -sf lockfile-progs.1 lockfile-create.1 && \
lockfile-progs-aarch64-unknown-linux-gnu>            ln -sf lockfile-progs.1 lockfile-remove.1 && \
lockfile-progs-aarch64-unknown-linux-gnu>            ln -sf lockfile-progs.1 lockfile-touch.1 && \
lockfile-progs-aarch64-unknown-linux-gnu>            ln -sf lockfile-progs.1 lockfile-check.1 && \
lockfile-progs-aarch64-unknown-linux-gnu>            ln -sf lockfile-progs.1 mail-lock.1 && \
lockfile-progs-aarch64-unknown-linux-gnu>            ln -sf lockfile-progs.1 mail-unlock.1 && \
lockfile-progs-aarch64-unknown-linux-gnu>            ln -sf lockfile-progs.1 mail-touchlock.1)
lockfile-progs-aarch64-unknown-linux-gnu> Running phase: installPhase
lockfile-progs-aarch64-unknown-linux-gnu> install: cannot run 'strip': No such file or directory
lockfile-progs-aarch64-unknown-linux-gnu> install: strip process terminated abnormally
lockfile-progs-aarch64-unknown-linux-gnu> install: cannot run 'strip': No such file or directory
lockfile-progs-aarch64-unknown-linux-gnu> install: strip process terminated abnormally
lockfile-progs-aarch64-unknown-linux-gnu> install: cannot run 'strip': No such file or directory
lockfile-progs-aarch64-unknown-linux-gnu> install: strip process terminated abnormally
lockfile-progs-aarch64-unknown-linux-gnu> install: cannot run 'strip': No such file or directory
lockfile-progs-aarch64-unknown-linux-gnu> install: strip process terminated abnormally
lockfile-progs-aarch64-unknown-linux-gnu> install: cannot run 'strip': No such file or directory
lockfile-progs-aarch64-unknown-linux-gnu> install: strip process terminated abnormally
lockfile-progs-aarch64-unknown-linux-gnu> install: cannot run 'strip': No such file or directory
lockfile-progs-aarch64-unknown-linux-gnu> install: strip process terminated abnormally
lockfile-progs-aarch64-unknown-linux-gnu> install: cannot run 'strip': No such file or directory
lockfile-progs-aarch64-unknown-linux-gnu> install: strip process terminated abnormally
procmail-aarch64-unknown-linux-gnu>     ...scanning for 13 libraries...
gnused-aarch64-unknown-linux-gnu> /build/.attr-0l2nkwhif96f51f4amnlf414lhl4rv9vh8iffyp431v6s28gsr90: line 21: /nix/store/pvqlvrcqzya8zh3zzks54bwh8xjq72jl-yara-aarch64-unknown-linux-gnu-4.4.0/bin/yara: cannot execute binary file: Exec format error
gnused-aarch64-unknown-linux-gnu> /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/.yallback-wrapped: line 4: shopt: progcomp: invalid shell option name
gnused-aarch64-unknown-linux-gnu> /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall: line 8: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/mktemp: cannot execute binary file: Exec format error
gnused-aarch64-unknown-linux-gnu> /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall: line 8: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/mktemp: cannot execute binary file: Exec format error
gnused-aarch64-unknown-linux-gnu> /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/.yallback-wrapped: line 31: compgen: command not found
gnused-aarch64-unknown-linux-gnu> /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/.yallback-wrapped: line 31: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/sort: cannot execute binary file: Exec format error
gnused-aarch64-unknown-linux-gnu> /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/.yallback-wrapped: line 159: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/sort: cannot execute binary file: Exec format error
gnused-aarch64-unknown-linux-gnu> /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall: line 54: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/sort: cannot execute binary file: Exec format error
gnused-aarch64-unknown-linux-gnu> /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall: line 55: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/sort: cannot execute binary file: Exec format error
jq-aarch64-unknown-linux-gnu> generating binlore for /nix/store/fp1238kqnzjl0qi93j6bdhaqsv3ik74j-jq-aarch64-unknown-linux-gnu-1.7.1-bin by running:
jq-aarch64-unknown-linux-gnu> /nix/store/pvqlvrcqzya8zh3zzks54bwh8xjq72jl-yara-aarch64-unknown-linux-gnu-4.4.0/bin/yara --scan-list --recursive /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yar <(printf '%s\n' /nix/store/fp1238kqnzjl0qi93j6bdhaqsv3ik74j-jq-aarch64-unknown-linux-gnu-1.7.1-bin/{bin,lib,libexec}) | /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/yallback /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall
jq-aarch64-unknown-linux-gnu> /build/.attr-0l2nkwhif96f51f4amnlf414lhl4rv9vh8iffyp431v6s28gsr90: line 21: /nix/store/pvqlvrcqzya8zh3zzks54bwh8xjq72jl-yara-aarch64-unknown-linux-gnu-4.4.0/bin/yara: cannot execute binary file: Exec format error
jq-aarch64-unknown-linux-gnu> /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/.yallback-wrapped: line 4: shopt: progcomp: invalid shell option name
jq-aarch64-unknown-linux-gnu> /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall: line 8: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/mktemp: cannot execute binary file: Exec format error
jq-aarch64-unknown-linux-gnu> /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall: line 8: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/mktemp: cannot execute binary file: Exec format error
jq-aarch64-unknown-linux-gnu> /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/.yallback-wrapped: line 31: compgen: command not found
jq-aarch64-unknown-linux-gnu> /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/.yallback-wrapped: line 31: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/sort: cannot execute binary file: Exec format error
jq-aarch64-unknown-linux-gnu> /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/.yallback-wrapped: line 159: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/sort: cannot execute binary file: Exec format error
jq-aarch64-unknown-linux-gnu> /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall: line 54: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/sort: cannot execute binary file: Exec format error
jq-aarch64-unknown-linux-gnu> /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall: line 55: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/sort: cannot execute binary file: Exec format error
net-tools-aarch64-unknown-linux-gnu> generating binlore for /nix/store/nqmpgm2lv9akljsgibyxi5sriib2vi9x-net-tools-aarch64-unknown-linux-gnu-2.10 by running:
net-tools-aarch64-unknown-linux-gnu> /nix/store/pvqlvrcqzya8zh3zzks54bwh8xjq72jl-yara-aarch64-unknown-linux-gnu-4.4.0/bin/yara --scan-list --recursive /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yar <(printf '%s\n' /nix/store/nqmpgm2lv9akljsgibyxi5sriib2vi9x-net-tools-aarch64-unknown-linux-gnu-2.10/{bin,lib,libexec}) | /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/yallback /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall
net-tools-aarch64-unknown-linux-gnu> /build/.attr-0l2nkwhif96f51f4amnlf414lhl4rv9vh8iffyp431v6s28gsr90: line 21: /nix/store/pvqlvrcqzya8zh3zzks54bwh8xjq72jl-yara-aarch64-unknown-linux-gnu-4.4.0/bin/yara: cannot execute binary file: Exec format error
net-tools-aarch64-unknown-linux-gnu> /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/.yallback-wrapped: line 4: shopt: progcomp: invalid shell option name
net-tools-aarch64-unknown-linux-gnu> /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall: line 8: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/mktemp: cannot execute binary file: Exec format error
net-tools-aarch64-unknown-linux-gnu> /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall: line 8: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/mktemp: cannot execute binary file: Exec format error
net-tools-aarch64-unknown-linux-gnu> /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/.yallback-wrapped: line 31: compgen: command not found
net-tools-aarch64-unknown-linux-gnu> /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/.yallback-wrapped: line 31: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/sort: cannot execute binary file: Exec format error
net-tools-aarch64-unknown-linux-gnu> /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/.yallback-wrapped: line 159: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/sort: cannot execute binary file: Exec format error
net-tools-aarch64-unknown-linux-gnu> /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall: line 54: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/sort: cannot execute binary file: Exec format error
net-tools-aarch64-unknown-linux-gnu> /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall: line 55: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/sort: cannot execute binary file: Exec format error
perl-aarch64-unknown-linux-gnu> generating binlore for /nix/store/00hnq25gb6lhwfksx74jbh49xjymcn0v-perl-aarch64-unknown-linux-gnu-5.38.2 by running:
perl-aarch64-unknown-linux-gnu> /nix/store/pvqlvrcqzya8zh3zzks54bwh8xjq72jl-yara-aarch64-unknown-linux-gnu-4.4.0/bin/yara --scan-list --recursive /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yar <(printf '%s\n' /nix/store/00hnq25gb6lhwfksx74jbh49xjymcn0v-perl-aarch64-unknown-linux-gnu-5.38.2/{bin,lib,libexec}) | /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/yallback /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall
perl-aarch64-unknown-linux-gnu> /build/.attr-0l2nkwhif96f51f4amnlf414lhl4rv9vh8iffyp431v6s28gsr90: line 21: /nix/store/pvqlvrcqzya8zh3zzks54bwh8xjq72jl-yara-aarch64-unknown-linux-gnu-4.4.0/bin/yara: cannot execute binary file: Exec format error
perl-aarch64-unknown-linux-gnu> /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/.yallback-wrapped: line 4: shopt: progcomp: invalid shell option name
perl-aarch64-unknown-linux-gnu> /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall: line 8: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/mktemp: cannot execute binary file: Exec format error
perl-aarch64-unknown-linux-gnu> /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall: line 8: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/mktemp: cannot execute binary file: Exec format error
perl-aarch64-unknown-linux-gnu> /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/.yallback-wrapped: line 31: compgen: command not found
perl-aarch64-unknown-linux-gnu> /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/.yallback-wrapped: line 31: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/sort: cannot execute binary file: Exec format error
perl-aarch64-unknown-linux-gnu> /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/.yallback-wrapped: line 159: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/sort: cannot execute binary file: Exec formaterror
perl-aarch64-unknown-linux-gnu> /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall: line 54: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/sort: cannot execute binary file: Exec format error
perl-aarch64-unknown-linux-gnu> /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall: line 55: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/sort: cannot execute binary file: Exec format error
procps-aarch64-unknown-linux-gnu> generating binlore for /nix/store/qp6nrwz3gyccxhyy13a2vxh3xa949n4h-procps-aarch64-unknown-linux-gnu-3.3.17 by running:
procps-aarch64-unknown-linux-gnu> /nix/store/pvqlvrcqzya8zh3zzks54bwh8xjq72jl-yara-aarch64-unknown-linux-gnu-4.4.0/bin/yara --scan-list --recursive /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yar <(printf '%s\n' /nix/store/qp6nrwz3gyccxhyy13a2vxh3xa949n4h-procps-aarch64-unknown-linux-gnu-3.3.17/{bin,lib,libexec}) | /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/yallback /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall
procps-aarch64-unknown-linux-gnu> using /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/overrides/procps- to generate overriden binlore for /nix/store/qp6nrwz3gyccxhyy13a2vxh3xa949n4h-procps-aarch64-unknown-linux-gnu-3.3.17
procps-aarch64-unknown-linux-gnu> /build/.attr-0l2nkwhif96f51f4amnlf414lhl4rv9vh8iffyp431v6s28gsr90: line 21: /nix/store/pvqlvrcqzya8zh3zzks54bwh8xjq72jl-yara-aarch64-unknown-linux-gnu-4.4.0/bin/yara: cannot execute binary file: Exec format error
procps-aarch64-unknown-linux-gnu> /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/.yallback-wrapped: line 4: shopt: progcomp: invalid shell option name
procps-aarch64-unknown-linux-gnu> /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall: line 8: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/mktemp: cannot execute binary file: Exec format error
procps-aarch64-unknown-linux-gnu> /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall: line 8: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/mktemp: cannot execute binary file: Exec format error
procps-aarch64-unknown-linux-gnu> /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/.yallback-wrapped: line 31: compgen: command not found
procps-aarch64-unknown-linux-gnu> /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/.yallback-wrapped: line 31: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/sort: cannot execute binary file: Exec format error
procps-aarch64-unknown-linux-gnu> /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/.yallback-wrapped: line 159: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/sort: cannot execute binary file: Exec format error
note: keeping build directory '/comp-temp/nix-build-gnugrep-aarch64-unknown-linux-gnu-3.11-binlore.drv-1'
error: builder for '/nix/store/bmqpg06vhna79rd3c9f4snw0rxbk48yy-gnugrep-aarch64-unknown-linux-gnu-3.11-binlore.drv' failed with exit code 126;
       last 11 log lines:
       > generating binlore for /nix/store/h47r45g6b1a53k6fk0v2mjpidc8m73mr-gnugrep-aarch64-unknown-linux-gnu-3.11 by running:
       > /nix/store/pvqlvrcqzya8zh3zzks54bwh8xjq72jl-yara-aarch64-unknown-linux-gnu-4.4.0/bin/yara --scan-list --recursive /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yar <(printf '%s\n' /nix/store/h47r45g6b1a53k6fk0v2mjpidc8m73mr-gnugrep-aarch64-unknown-linux-gnu-3.11/{bin,lib,libexec}) | /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/yallback /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall
       > /build/.attr-0l2nkwhif96f51f4amnlf414lhl4rv9vh8iffyp431v6s28gsr90: line 21: /nix/store/pvqlvrcqzya8zh3zzks54bwh8xjq72jl-yara-aarch64-unknown-linux-gnu-4.4.0/bin/yara: cannot execute binary file: Exec format error
       > /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/.yallback-wrapped: line 4: shopt: progcomp: invalid shell option name
       > /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall: line 8: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/mktemp: cannot execute binary file: Exec format error
       > /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall: line 8: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/mktemp: cannot execute binary file: Exec format error
       > /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/.yallback-wrapped: line 31: compgen: command not found
       > /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/.yallback-wrapped: line 31: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/sort: cannot execute binary file: Exec format error
       > /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/.yallback-wrapped: line 159: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/sort: cannot execute binary file: Exec format error
       > /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall: line 54: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/sort: cannot execute binary file: Exec format error
       > /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall: line 55: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/sort: cannot execute binary file: Exec format error
       For full logs, run 'nix log /nix/store/bmqpg06vhna79rd3c9f4snw0rxbk48yy-gnugrep-aarch64-unknown-linux-gnu-3.11-binlore.drv'.
procps-aarch64-unknown-linux-gnu> /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall: line 54: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/sort: cannot execute binary file: Exec format error
procps-aarch64-unknown-linux-gnu> /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall: line 55: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/sort: cannot execute binary file: Exec format error
python2.7-oildev-unstable> Sourcing python-remove-tests-dir-hook
python2.7-oildev-unstable> Sourcing python-catch-conflicts-hook.sh
python2.7-oildev-unstable> Sourcing python-remove-bin-bytecode-hook.sh
python2.7-oildev-unstable> Sourcing setuptools-build-hook
python2.7-oildev-unstable> Using setuptoolsBuildPhase
python2.7-oildev-unstable> Using setuptoolsShellHook
python2.7-oildev-unstable> Sourcing pip-install-hook
python2.7-oildev-unstable> Using pipInstallPhase
python2.7-oildev-unstable> Sourcing python-imports-check-hook.sh
python2.7-oildev-unstable> Using pythonImportsCheckPhase
python2.7-oildev-unstable> Sourcing python-catch-conflicts-hook.sh
python2.7-oildev-unstable> Sourcing setuptools-check-hook
python2.7-oildev-unstable> Using setuptoolsCheckPhase
note: keeping build directory '/comp-temp/nix-build-gnused-aarch64-unknown-linux-gnu-4.9-binlore.drv-1'
error: builder for '/nix/store/wdbf5kk3dbrrp6g7z8h9n1x897mlha8z-gnused-aarch64-unknown-linux-gnu-4.9-binlore.drv' failed with exit code 126;
       last 11 log lines:
       > generating binlore for /nix/store/djhw7j0p8m8biy8cafgxyg7bdgq96m56-gnused-aarch64-unknown-linux-gnu-4.9 by running:
       > /nix/store/pvqlvrcqzya8zh3zzks54bwh8xjq72jl-yara-aarch64-unknown-linux-gnu-4.4.0/bin/yara --scan-list --recursive /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yar <(printf '%s\n' /nix/store/djhw7j0p8m8biy8cafgxyg7bdgq96m56-gnused-aarch64-unknown-linux-gnu-4.9/{bin,lib,libexec}) | /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/yallback /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall
       > /build/.attr-0l2nkwhif96f51f4amnlf414lhl4rv9vh8iffyp431v6s28gsr90: line 21: /nix/store/pvqlvrcqzya8zh3zzks54bwh8xjq72jl-yara-aarch64-unknown-linux-gnu-4.4.0/bin/yara: cannot execute binary file: Exec format error
       > /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/.yallback-wrapped: line 4: shopt: progcomp: invalid shell option name
       > /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall: line 8: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/mktemp: cannot execute binary file: Exec format error
       > /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall: line 8: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/mktemp: cannot execute binary file: Exec format error
       > /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/.yallback-wrapped: line 31: compgen: command not found
       > /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/.yallback-wrapped: line 31: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/sort: cannot execute binary file: Exec format error
       > /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/.yallback-wrapped: line 159: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/sort: cannot execute binary file: Exec format error
       > /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall: line 54: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/sort: cannot execute binary file: Exec format error
       > /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall: line 55: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/sort: cannot execute binary file: Exec format error
       For full logs, run 'nix log /nix/store/wdbf5kk3dbrrp6g7z8h9n1x897mlha8z-gnused-aarch64-unknown-linux-gnu-4.9-binlore.drv'.
note: keeping build directory '/comp-temp/nix-build-jq-aarch64-unknown-linux-gnu-1.7.1-binlore.drv-1'
error: builder for '/nix/store/cz2r7zwmgvihq63ad0jzhqbmlzlw4jym-jq-aarch64-unknown-linux-gnu-1.7.1-binlore.drv' failed with exit code 126;
       last 11 log lines:
       > generating binlore for /nix/store/fp1238kqnzjl0qi93j6bdhaqsv3ik74j-jq-aarch64-unknown-linux-gnu-1.7.1-bin by running:
       > /nix/store/pvqlvrcqzya8zh3zzks54bwh8xjq72jl-yara-aarch64-unknown-linux-gnu-4.4.0/bin/yara --scan-list --recursive /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yar <(printf '%s\n' /nix/store/fp1238kqnzjl0qi93j6bdhaqsv3ik74j-jq-aarch64-unknown-linux-gnu-1.7.1-bin/{bin,lib,libexec}) | /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/yallback /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall
       > /build/.attr-0l2nkwhif96f51f4amnlf414lhl4rv9vh8iffyp431v6s28gsr90: line 21: /nix/store/pvqlvrcqzya8zh3zzks54bwh8xjq72jl-yara-aarch64-unknown-linux-gnu-4.4.0/bin/yara: cannot execute binary file: Exec format error
       > /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/.yallback-wrapped: line 4: shopt: progcomp: invalid shell option name
       > /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall: line 8: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/mktemp: cannot execute binary file: Exec format error
       > /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall: line 8: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/mktemp: cannot execute binary file: Exec format error
       > /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/.yallback-wrapped: line 31: compgen: command not found
       > /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/.yallback-wrapped: line 31: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/sort: cannot execute binary file: Exec format error
       > /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/.yallback-wrapped: line 159: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/sort: cannot execute binary file: Exec format error
       > /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall: line 54: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/sort: cannot execute binary file: Exec format error
       > /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall: line 55: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/sort: cannot execute binary file: Exec format error
       For full logs, run 'nix log /nix/store/cz2r7zwmgvihq63ad0jzhqbmlzlw4jym-jq-aarch64-unknown-linux-gnu-1.7.1-binlore.drv'.
note: keeping build directory '/comp-temp/nix-build-lockfile-progs-aarch64-unknown-linux-gnu-0.1.19.drv-2'
error: builder for '/nix/store/l1zs03hglr9vyxy688yf553wb6611nxm-lockfile-progs-aarch64-unknown-linux-gnu-0.1.19.drv' failed with exit code 1;
       last 20 log lines:
       >            ln -sf lockfile-progs.1 lockfile-touch.1 && \
       >            ln -sf lockfile-progs.1 lockfile-check.1 && \
       >            ln -sf lockfile-progs.1 mail-lock.1 && \
       >            ln -sf lockfile-progs.1 mail-unlock.1 && \
       >            ln -sf lockfile-progs.1 mail-touchlock.1)
       > Running phase: installPhase
       > install: cannot run 'strip': No such file or directory
       > install: strip process terminated abnormally
       > install: cannot run 'strip': No such file or directory
       > install: strip process terminated abnormally
       > install: cannot run 'strip': No such file or directory
       > install: strip process terminated abnormally
       > install: cannot run 'strip': No such file or directory
       > install: strip process terminated abnormally
       > install: cannot run 'strip': No such file or directory
       > install: strip process terminated abnormally
       > install: cannot run 'strip': No such file or directory
       > install: strip process terminated abnormally
       > install: cannot run 'strip': No such file or directory
       > install: strip process terminated abnormally
       For full logs, run 'nix log /nix/store/l1zs03hglr9vyxy688yf553wb6611nxm-lockfile-progs-aarch64-unknown-linux-gnu-0.1.19.drv'.
note: keeping build directory '/comp-temp/nix-build-net-tools-aarch64-unknown-linux-gnu-2.10-binlore.drv-1'
error: builder for '/nix/store/h93yrrrhf8cmi4vd1v592010jbrlcvxa-net-tools-aarch64-unknown-linux-gnu-2.10-binlore.drv' failed with exit code 126;
       last 11 log lines:
       > generating binlore for /nix/store/nqmpgm2lv9akljsgibyxi5sriib2vi9x-net-tools-aarch64-unknown-linux-gnu-2.10 by running:
       > /nix/store/pvqlvrcqzya8zh3zzks54bwh8xjq72jl-yara-aarch64-unknown-linux-gnu-4.4.0/bin/yara --scan-list --recursive /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yar <(printf '%s\n' /nix/store/nqmpgm2lv9akljsgibyxi5sriib2vi9x-net-tools-aarch64-unknown-linux-gnu-2.10/{bin,lib,libexec}) | /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/yallback /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall
       > /build/.attr-0l2nkwhif96f51f4amnlf414lhl4rv9vh8iffyp431v6s28gsr90: line 21: /nix/store/pvqlvrcqzya8zh3zzks54bwh8xjq72jl-yara-aarch64-unknown-linux-gnu-4.4.0/bin/yara: cannot execute binary file: Exec format error
       > /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/.yallback-wrapped: line 4: shopt: progcomp: invalid shell option name
       > /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall: line 8: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/mktemp: cannot execute binary file: Exec format error
       > /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall: line 8: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/mktemp: cannot execute binary file: Exec format error
       > /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/.yallback-wrapped: line 31: compgen: command not found
       > /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/.yallback-wrapped: line 31: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/sort: cannot execute binary file: Exec format error
       > /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/.yallback-wrapped: line 159: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/sort: cannot execute binary file: Exec format error
       > /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall: line 54: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/sort: cannot execute binary file: Exec format error
       > /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall: line 55: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/sort: cannot execute binary file: Exec format error
       For full logs, run 'nix log /nix/store/h93yrrrhf8cmi4vd1v592010jbrlcvxa-net-tools-aarch64-unknown-linux-gnu-2.10-binlore.drv'.
note: keeping build directory '/comp-temp/nix-build-perl-aarch64-unknown-linux-gnu-5.38.2-binlore.drv-1'
error: builder for '/nix/store/424nknk5yfjwh3ingv7szgfw663zn4j6-perl-aarch64-unknown-linux-gnu-5.38.2-binlore.drv' failed with exit code 126;
       last 11 log lines:
       > generating binlore for /nix/store/00hnq25gb6lhwfksx74jbh49xjymcn0v-perl-aarch64-unknown-linux-gnu-5.38.2 by running:
       > /nix/store/pvqlvrcqzya8zh3zzks54bwh8xjq72jl-yara-aarch64-unknown-linux-gnu-4.4.0/bin/yara --scan-list --recursive /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yar <(printf '%s\n' /nix/store/00hnq25gb6lhwfksx74jbh49xjymcn0v-perl-aarch64-unknown-linux-gnu-5.38.2/{bin,lib,libexec}) | /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/yallback /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall
       > /build/.attr-0l2nkwhif96f51f4amnlf414lhl4rv9vh8iffyp431v6s28gsr90: line 21: /nix/store/pvqlvrcqzya8zh3zzks54bwh8xjq72jl-yara-aarch64-unknown-linux-gnu-4.4.0/bin/yara: cannot execute binary file: Exec format error
       > /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/.yallback-wrapped: line 4: shopt: progcomp: invalid shell option name
       > /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall: line 8: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/mktemp: cannot execute binary file: Exec format error
       > /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall: line 8: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/mktemp: cannot execute binary file: Exec format error
       > /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/.yallback-wrapped: line 31: compgen: command not found
       > /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/.yallback-wrapped: line 31: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/sort: cannot execute binary file: Exec format error
       > /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/.yallback-wrapped: line 159: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/sort: cannot execute binary file: Exec format error
       > /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall: line 54: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/sort: cannot execute binary file: Exec format error
       > /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall: line 55: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/sort: cannot execute binary file: Exec format error
       For full logs, run 'nix log /nix/store/424nknk5yfjwh3ingv7szgfw663zn4j6-perl-aarch64-unknown-linux-gnu-5.38.2-binlore.drv'.
error: 1 dependencies of derivation '/nix/store/xakczbl1hrnm7cprdxx2v5d1fwchkk98-lockfile-progs-aarch64-unknown-linux-gnu-0.1.19-binlore.drv' failed to build
error: 5 dependencies of derivation '/nix/store/6w9cbgvqayacy2pxkih24i8ipr2da4yr-more-binlore.drv' failed to build
error: 6 dependencies of derivation '/nix/store/hrqm0279sbihl2ja65xaigm675j8c6gv-more-binlore.drv' failed to build
error: 6 dependencies of derivation '/nix/store/qq9pvqxwngaxj1fg33b8hvkjissmzjrz-more-binlore.drv' failed to build
error: 4 dependencies of derivation '/nix/store/rk95cf1dlmpkljlwkbrsi6k635s7f6bz-more-binlore.drv' failed to build
error: 6 dependencies of derivation '/nix/store/sj4p39ydm8p9j40cvlvcsikfrp87g4bm-more-binlore.drv' failed to build
error: 5 dependencies of derivation '/nix/store/zpbw04maxkaxrwhkgbj4xciqvrfv6rih-more-binlore.drv' failed to build
procmail-aarch64-unknown-linux-gnu> Added LDFLAGS= -lm -ldl -lc
python2.7-oildev-unstable> Running phase: unpackPhase
python2.7-oildev-unstable> unpacking source archive /nix/store/kv6mkan2wdr2a6nwbm5v69wqbccbj5f3-source
xdg-user-dirs-aarch64-unknown-linux-gnu> generating binlore for /nix/store/zjy9rsnf8n28cmfjgw8dsy9cjbby2gcj-xdg-user-dirs-aarch64-unknown-linux-gnu-0.18 by running:
xdg-user-dirs-aarch64-unknown-linux-gnu> /nix/store/pvqlvrcqzya8zh3zzks54bwh8xjq72jl-yara-aarch64-unknown-linux-gnu-4.4.0/bin/yara --scan-list --recursive /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yar <(printf '%s\n' /nix/store/zjy9rsnf8n28cmfjgw8dsy9cjbby2gcj-xdg-user-dirs-aarch64-unknown-linux-gnu-0.18/{bin,lib,libexec}) | /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/yallback /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall
xdg-user-dirs-aarch64-unknown-linux-gnu> /build/.attr-0l2nkwhif96f51f4amnlf414lhl4rv9vh8iffyp431v6s28gsr90: line 21: /nix/store/pvqlvrcqzya8zh3zzks54bwh8xjq72jl-yara-aarch64-unknown-linux-gnu-4.4.0/bin/yara: cannot execute binary file: Exec format error
xdg-user-dirs-aarch64-unknown-linux-gnu> /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/.yallback-wrapped: line 4: shopt: progcomp: invalid shell option name
xdg-user-dirs-aarch64-unknown-linux-gnu> /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall: line 8: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/mktemp: cannot execute binary file: Exec format error
xdg-user-dirs-aarch64-unknown-linux-gnu> /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall: line 8: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/mktemp: cannot execute binary file: Exec format error
xdg-user-dirs-aarch64-unknown-linux-gnu> /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/.yallback-wrapped: line 31: compgen: command not found
xdg-user-dirs-aarch64-unknown-linux-gnu> /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/.yallback-wrapped: line 31: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/sort: cannot execute binary file: Exec format error
xdg-user-dirs-aarch64-unknown-linux-gnu> /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/.yallback-wrapped: line 159: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/sort: cannot execute binary file: Exec format error
xdg-user-dirs-aarch64-unknown-linux-gnu> /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall: line 54: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/sort: cannot execute binary file: Exec format error
xdg-user-dirs-aarch64-unknown-linux-gnu> /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall: line 55: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/sort: cannot execute binary file: Exec format error
note: keeping build directory '/comp-temp/nix-build-procps-aarch64-unknown-linux-gnu-3.3.17-binlore.drv-1'
error: builder for '/nix/store/lcz6r397an1wzq38dvbpm1ypys8p4miv-procps-aarch64-unknown-linux-gnu-3.3.17-binlore.drv' failed with exit code 126;
       last 12 log lines:
       > generating binlore for /nix/store/qp6nrwz3gyccxhyy13a2vxh3xa949n4h-procps-aarch64-unknown-linux-gnu-3.3.17 by running:
       > /nix/store/pvqlvrcqzya8zh3zzks54bwh8xjq72jl-yara-aarch64-unknown-linux-gnu-4.4.0/bin/yara --scan-list --recursive /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yar <(printf '%s\n' /nix/store/qp6nrwz3gyccxhyy13a2vxh3xa949n4h-procps-aarch64-unknown-linux-gnu-3.3.17/{bin,lib,libexec}) | /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/yallback /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall
       > using /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/overrides/procps- to generate overriden binlore for /nix/store/qp6nrwz3gyccxhyy13a2vxh3xa949n4h-procps-aarch64-unknown-linux-gnu-3.3.17
       > /build/.attr-0l2nkwhif96f51f4amnlf414lhl4rv9vh8iffyp431v6s28gsr90: line 21: /nix/store/pvqlvrcqzya8zh3zzks54bwh8xjq72jl-yara-aarch64-unknown-linux-gnu-4.4.0/bin/yara: cannot execute binary file: Exec format error
       > /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/.yallback-wrapped: line 4: shopt: progcomp: invalid shell option name
       > /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall: line 8: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/mktemp: cannot execute binary file: Exec format error
       > /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall: line 8: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/mktemp: cannot execute binary file: Exec format error
       > /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/.yallback-wrapped: line 31: compgen: command not found
       > /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/.yallback-wrapped: line 31: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/sort: cannot execute binary file: Exec format error
       > /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/.yallback-wrapped: line 159: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/sort: cannot execute binary file: Exec format error
       > /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall: line 54: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/sort: cannot execute binary file: Exec format error
       > /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall: line 55: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/sort: cannot execute binary file: Exec format error
       For full logs, run 'nix log /nix/store/lcz6r397an1wzq38dvbpm1ypys8p4miv-procps-aarch64-unknown-linux-gnu-3.3.17-binlore.drv'.
note: keeping build directory '/comp-temp/nix-build-xdg-user-dirs-aarch64-unknown-linux-gnu-0.18-binlore.drv-1'
error: builder for '/nix/store/gi58pczapj6s138f033yn9fmabk2grlp-xdg-user-dirs-aarch64-unknown-linux-gnu-0.18-binlore.drv' failed with exit code 126;
       last 11 log lines:
       > generating binlore for /nix/store/zjy9rsnf8n28cmfjgw8dsy9cjbby2gcj-xdg-user-dirs-aarch64-unknown-linux-gnu-0.18 by running:
       > /nix/store/pvqlvrcqzya8zh3zzks54bwh8xjq72jl-yara-aarch64-unknown-linux-gnu-4.4.0/bin/yara --scan-list --recursive /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yar <(printf '%s\n' /nix/store/zjy9rsnf8n28cmfjgw8dsy9cjbby2gcj-xdg-user-dirs-aarch64-unknown-linux-gnu-0.18/{bin,lib,libexec}) | /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/yallback /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall
       > /build/.attr-0l2nkwhif96f51f4amnlf414lhl4rv9vh8iffyp431v6s28gsr90: line 21: /nix/store/pvqlvrcqzya8zh3zzks54bwh8xjq72jl-yara-aarch64-unknown-linux-gnu-4.4.0/bin/yara: cannot execute binary file: Exec format error
       > /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/.yallback-wrapped: line 4: shopt: progcomp: invalid shell option name
       > /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall: line 8: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/mktemp: cannot execute binary file: Exec format error
       > /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall: line 8: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/mktemp: cannot execute binary file: Exec format error
       > /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/.yallback-wrapped: line 31: compgen: command not found
       > /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/.yallback-wrapped: line 31: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/sort: cannot execute binary file: Exec format error
       > /nix/store/4p0m4lm5slzlhvz44vaz81zngnw7c4yk-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/.yallback-wrapped: line 159: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/sort: cannot execute binary file: Exec format error
       > /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall: line 54: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/sort: cannot execute binary file: Exec format error
       > /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall: line 55: /nix/store/vfyahlsqdgky720mggq7938ffp9cxc7f-coreutils-aarch64-unknown-linux-gnu-9.4/bin/sort: cannot execute binary file: Exec format error
       For full logs, run 'nix log /nix/store/gi58pczapj6s138f033yn9fmabk2grlp-xdg-user-dirs-aarch64-unknown-linux-gnu-0.18-binlore.drv'.
error: 5 dependencies of derivation '/nix/store/3z67j867c0f24k1fjyf8kq36h8vwq6x2-more-binlore.drv' failed to build
python2.7-oildev-unstable> source root is source
python2.7-oildev-unstable> setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/vendor/typing.py
python2.7-oildev-unstable> Running phase: patchPhase
python2.7-oildev-unstable> applying patch /nix/store/icfx9xgs699mn6fx6lhjh9mr6hyg7sgf-source/0001-add_setup_py.patch
python2.7-oildev-unstable> patching file setup.py
python2.7-oildev-unstable> applying patch /nix/store/icfx9xgs699mn6fx6lhjh9mr6hyg7sgf-source/0002-add_MANIFEST_in.patch
python2.7-oildev-unstable> patching file MANIFEST.in
python2.7-oildev-unstable> applying patch /nix/store/icfx9xgs699mn6fx6lhjh9mr6hyg7sgf-source/0004-disable-internal-py-yajl-for-nix-built.patch
python2.7-oildev-unstable> patching file build/py.sh
python2.7-oildev-unstable> applying patch /nix/store/icfx9xgs699mn6fx6lhjh9mr6hyg7sgf-source/0006-disable_failing_libc_tests.patch
python2.7-oildev-unstable> patching file pyext/libc_test.py
python2.7-oildev-unstable> applying patch /nix/store/icfx9xgs699mn6fx6lhjh9mr6hyg7sgf-source/0007-namespace_via_init.patch
python2.7-oildev-unstable> patching file __init__.py
python2.7-oildev-unstable> applying patch /nix/store/icfx9xgs699mn6fx6lhjh9mr6hyg7sgf-source/0009-avoid_nix_arch64_darwin_toolchain_bug.patch
python2.7-oildev-unstable> patching file configure
python2.7-oildev-unstable> Hunk #1 succeeded at 158 (offset 2 lines).
python2.7-oildev-unstable> applying patch /nix/store/icfx9xgs699mn6fx6lhjh9mr6hyg7sgf-source/0010-disable-line-input.patch
python2.7-oildev-unstable> patching file build/py.sh
python2.7-oildev-unstable> applying patch /nix/store/icfx9xgs699mn6fx6lhjh9mr6hyg7sgf-source/0011-disable-fanos.patch
python2.7-oildev-unstable> patching file build/py.sh
python2.7-oildev-unstable> Hunk #1 succeeded at 408 with fuzz 1.
python2.7-oildev-unstable> applying patch /nix/store/icfx9xgs699mn6fx6lhjh9mr6hyg7sgf-source/0012-disable-doc-cmark.patch
python2.7-oildev-unstable> patching file build/py.sh
python2.7-oildev-unstable> applying patch /nix/store/icfx9xgs699mn6fx6lhjh9mr6hyg7sgf-source/0013-fix-pyverify.patch
python2.7-oildev-unstable> patching file pyext/posixmodule.c
python2.7-oildev-unstable> patching script interpreter paths in asdl build core doctools frontend pyext oil_lang
python2.7-oildev-unstable> asdl/gen_python_test.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/g39lzlrdmpaqhi78gvxad5dqqkdrxmc1-python-2.7.18.7/bin/python2"
python2.7-oildev-unstable> asdl/old.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/5l50g7kzj7v0rdhshld1vx46rf2k5lf9-bash-5.2p26/bin/bash"
python2.7-oildev-unstable> asdl/front_end_test.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/g39lzlrdmpaqhi78gvxad5dqqkdrxmc1-python-2.7.18.7/bin/python2"
python2.7-oildev-unstable> asdl/TEST.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/5l50g7kzj7v0rdhshld1vx46rf2k5lf9-bash-5.2p26/bin/bash"
python2.7-oildev-unstable> asdl/asdl_main.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/g39lzlrdmpaqhi78gvxad5dqqkdrxmc1-python-2.7.18.7/bin/python2"
python2.7-oildev-unstable> asdl/examples/typed_arith_parse.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/g39lzlrdmpaqhi78gvxad5dqqkdrxmc1-python-2.7.18.7/bin/python2"
python2.7-oildev-unstable> asdl/examples/typed_arith_parse_test.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/g39lzlrdmpaqhi78gvxad5dqqkdrxmc1-python-2.7.18.7/bin/python2"
python2.7-oildev-unstable> asdl/examples/typed_demo.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/g39lzlrdmpaqhi78gvxad5dqqkdrxmc1-python-2.7.18.7/bin/python2"
python2.7-oildev-unstable> asdl/format_test.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/g39lzlrdmpaqhi78gvxad5dqqkdrxmc1-python-2.7.18.7/bin/python2"
python2.7-oildev-unstable> build/cpp.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/5l50g7kzj7v0rdhshld1vx46rf2k5lf9-bash-5.2p26/bin/bash"
python2.7-oildev-unstable> build/cpython-defs.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/5l50g7kzj7v0rdhshld1vx46rf2k5lf9-bash-5.2p26/bin/bash"
python2.7-oildev-unstable> build/cpython_defs.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/g39lzlrdmpaqhi78gvxad5dqqkdrxmc1-python-2.7.18.7/bin/python2"
python2.7-oildev-unstable> build/dev.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/5l50g7kzj7v0rdhshld1vx46rf2k5lf9-bash-5.2p26/bin/bash"
python2.7-oildev-unstable> build/doc.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/5l50g7kzj7v0rdhshld1vx46rf2k5lf9-bash-5.2p26/bin/bash"
python2.7-oildev-unstable> build/dynamic-deps.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/5l50g7kzj7v0rdhshld1vx46rf2k5lf9-bash-5.2p26/bin/bash"
python2.7-oildev-unstable> build/dynamic_deps_test.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/g39lzlrdmpaqhi78gvxad5dqqkdrxmc1-python-2.7.18.7/bin/python2"
python2.7-oildev-unstable> build/make_zip.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/g39lzlrdmpaqhi78gvxad5dqqkdrxmc1-python-2.7.18.7/bin/python2"
python2.7-oildev-unstable> build/native.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/5l50g7kzj7v0rdhshld1vx46rf2k5lf9-bash-5.2p26/bin/bash"
python2.7-oildev-unstable> build/ninja-rules-cpp.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/5l50g7kzj7v0rdhshld1vx46rf2k5lf9-bash-5.2p26/bin/bash"
python2.7-oildev-unstable> build/ninja-rules-py.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/5l50g7kzj7v0rdhshld1vx46rf2k5lf9-bash-5.2p26/bin/bash"
python2.7-oildev-unstable> build/ninja_lib_test.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/g39lzlrdmpaqhi78gvxad5dqqkdrxmc1-python-2.7.18.7/bin/python2"
python2.7-oildev-unstable> build/ninja_main.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/g39lzlrdmpaqhi78gvxad5dqqkdrxmc1-python-2.7.18.7/bin/python2"
python2.7-oildev-unstable> build/old-ovm-test.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/5l50g7kzj7v0rdhshld1vx46rf2k5lf9-bash-5.2p26/bin/bash"
python2.7-oildev-unstable> build/ovm-actions.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/5l50g7kzj7v0rdhshld1vx46rf2k5lf9-bash-5.2p26/bin/bash"
python2.7-oildev-unstable> build/ovm-compile.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/5l50g7kzj7v0rdhshld1vx46rf2k5lf9-bash-5.2p26/bin/bash"
python2.7-oildev-unstable> build/testdata/future_import.py: interpreter directive changed from "#!/usr/bin/env python" to "/nix/store/g39lzlrdmpaqhi78gvxad5dqqkdrxmc1-python-2.7.18.7/bin/python"
python2.7-oildev-unstable> build/testdata/hello.py: interpreter directive changed from "#!/usr/bin/env python" to "/nix/store/g39lzlrdmpaqhi78gvxad5dqqkdrxmc1-python-2.7.18.7/bin/python"
python2.7-oildev-unstable> build/c_module_srcs.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/g39lzlrdmpaqhi78gvxad5dqqkdrxmc1-python-2.7.18.7/bin/python2"
python2.7-oildev-unstable> build/c_module_toc.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/g39lzlrdmpaqhi78gvxad5dqqkdrxmc1-python-2.7.18.7/bin/python2"
python2.7-oildev-unstable> build/clean.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/5l50g7kzj7v0rdhshld1vx46rf2k5lf9-bash-5.2p26/bin/bash"
python2.7-oildev-unstable> build/py.sh.orig: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/5l50g7kzj7v0rdhshld1vx46rf2k5lf9-bash-5.2p26/bin/bash"
python2.7-oildev-unstable> build/py.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/5l50g7kzj7v0rdhshld1vx46rf2k5lf9-bash-5.2p26/bin/bash"
python2.7-oildev-unstable> core/TEST.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/5l50g7kzj7v0rdhshld1vx46rf2k5lf9-bash-5.2p26/bin/bash"
python2.7-oildev-unstable> core/alloc_test.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/g39lzlrdmpaqhi78gvxad5dqqkdrxmc1-python-2.7.18.7/bin/python2"
python2.7-oildev-unstable> core/comp_ui_test.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/g39lzlrdmpaqhi78gvxad5dqqkdrxmc1-python-2.7.18.7/bin/python2"
python2.7-oildev-unstable> core/completion.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/g39lzlrdmpaqhi78gvxad5dqqkdrxmc1-python-2.7.18.7/bin/python2"
python2.7-oildev-unstable> core/completion_test.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/g39lzlrdmpaqhi78gvxad5dqqkdrxmc1-python-2.7.18.7/bin/python2"
python2.7-oildev-unstable> core/optview_gen.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/g39lzlrdmpaqhi78gvxad5dqqkdrxmc1-python-2.7.18.7/bin/python2"
python2.7-oildev-unstable> core/process_test.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/g39lzlrdmpaqhi78gvxad5dqqkdrxmc1-python-2.7.18.7/bin/python2"
python2.7-oildev-unstable> core/property_tests.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/g39lzlrdmpaqhi78gvxad5dqqkdrxmc1-python-2.7.18.7/bin/python2"
python2.7-oildev-unstable> core/pyutil_test.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/g39lzlrdmpaqhi78gvxad5dqqkdrxmc1-python-2.7.18.7/bin/python2"
python2.7-oildev-unstable> core/state_test.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/g39lzlrdmpaqhi78gvxad5dqqkdrxmc1-python-2.7.18.7/bin/python2"
python2.7-oildev-unstable> core/test_lib.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/g39lzlrdmpaqhi78gvxad5dqqkdrxmc1-python-2.7.18.7/bin/python2"
python2.7-oildev-unstable> core/ui_test.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/g39lzlrdmpaqhi78gvxad5dqqkdrxmc1-python-2.7.18.7/bin/python2"
python2.7-oildev-unstable> core/util_test.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/g39lzlrdmpaqhi78gvxad5dqqkdrxmc1-python-2.7.18.7/bin/python2"
python2.7-oildev-unstable> doctools/cmark.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/g39lzlrdmpaqhi78gvxad5dqqkdrxmc1-python-2.7.18.7/bin/python2"
python2.7-oildev-unstable> doctools/cmark.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/5l50g7kzj7v0rdhshld1vx46rf2k5lf9-bash-5.2p26/bin/bash"
python2.7-oildev-unstable> doctools/cmark_test.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/g39lzlrdmpaqhi78gvxad5dqqkdrxmc1-python-2.7.18.7/bin/python2"
python2.7-oildev-unstable> doctools/html_head.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/g39lzlrdmpaqhi78gvxad5dqqkdrxmc1-python-2.7.18.7/bin/python2"
python2.7-oildev-unstable> doctools/lint.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/5l50g7kzj7v0rdhshld1vx46rf2k5lf9-bash-5.2p26/bin/bash"
python2.7-oildev-unstable> doctools/make_help.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/g39lzlrdmpaqhi78gvxad5dqqkdrxmc1-python-2.7.18.7/bin/python2"
python2.7-oildev-unstable> doctools/make_help_test.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/g39lzlrdmpaqhi78gvxad5dqqkdrxmc1-python-2.7.18.7/bin/python2"
python2.7-oildev-unstable> doctools/oil_doc.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/g39lzlrdmpaqhi78gvxad5dqqkdrxmc1-python-2.7.18.7/bin/python2"
python2.7-oildev-unstable> doctools/oil_doc_test.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/g39lzlrdmpaqhi78gvxad5dqqkdrxmc1-python-2.7.18.7/bin/python2"
python2.7-oildev-unstable> doctools/spelling.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/g39lzlrdmpaqhi78gvxad5dqqkdrxmc1-python-2.7.18.7/bin/python2"
python2.7-oildev-unstable> doctools/spelling.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/5l50g7kzj7v0rdhshld1vx46rf2k5lf9-bash-5.2p26/bin/bash"
python2.7-oildev-unstable> doctools/spelling_test.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/g39lzlrdmpaqhi78gvxad5dqqkdrxmc1-python-2.7.18.7/bin/python2"
python2.7-oildev-unstable> doctools/split_doc.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/g39lzlrdmpaqhi78gvxad5dqqkdrxmc1-python-2.7.18.7/bin/python2"
python2.7-oildev-unstable> doctools/split_doc_test.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/g39lzlrdmpaqhi78gvxad5dqqkdrxmc1-python-2.7.18.7/bin/python2"
python2.7-oildev-unstable> frontend/flag_gen.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/g39lzlrdmpaqhi78gvxad5dqqkdrxmc1-python-2.7.18.7/bin/python2"
python2.7-oildev-unstable> frontend/id_kind_def.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/g39lzlrdmpaqhi78gvxad5dqqkdrxmc1-python-2.7.18.7/bin/python2"
python2.7-oildev-unstable> frontend/id_kind_def_test.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/g39lzlrdmpaqhi78gvxad5dqqkdrxmc1-python-2.7.18.7/bin/python2"
python2.7-oildev-unstable> frontend/lexer_def_test.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/g39lzlrdmpaqhi78gvxad5dqqkdrxmc1-python-2.7.18.7/bin/python2"
python2.7-oildev-unstable> frontend/lexer_gen.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/g39lzlrdmpaqhi78gvxad5dqqkdrxmc1-python-2.7.18.7/bin/python2"
python2.7-oildev-unstable> frontend/lexer_gen_test.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/g39lzlrdmpaqhi78gvxad5dqqkdrxmc1-python-2.7.18.7/bin/python2"
python2.7-oildev-unstable> frontend/lexer_test.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/g39lzlrdmpaqhi78gvxad5dqqkdrxmc1-python-2.7.18.7/bin/python2"
python2.7-oildev-unstable> frontend/match_test.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/g39lzlrdmpaqhi78gvxad5dqqkdrxmc1-python-2.7.18.7/bin/python2"
python2.7-oildev-unstable> frontend/option_gen.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/g39lzlrdmpaqhi78gvxad5dqqkdrxmc1-python-2.7.18.7/bin/python2"
python2.7-oildev-unstable> frontend/reader_test.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/g39lzlrdmpaqhi78gvxad5dqqkdrxmc1-python-2.7.18.7/bin/python2"
python2.7-oildev-unstable> frontend/signal_gen.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/g39lzlrdmpaqhi78gvxad5dqqkdrxmc1-python-2.7.18.7/bin/python2"
python2.7-oildev-unstable> frontend/TEST.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/5l50g7kzj7v0rdhshld1vx46rf2k5lf9-bash-5.2p26/bin/bash"
python2.7-oildev-unstable> frontend/args_test.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/g39lzlrdmpaqhi78gvxad5dqqkdrxmc1-python-2.7.18.7/bin/python2"
python2.7-oildev-unstable> frontend/consts_gen.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/g39lzlrdmpaqhi78gvxad5dqqkdrxmc1-python-2.7.18.7/bin/python2"
python2.7-oildev-unstable> pyext/fanos_test.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/g39lzlrdmpaqhi78gvxad5dqqkdrxmc1-python-2.7.18.7/bin/python2"
python2.7-oildev-unstable> pyext/fastlex_test.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/g39lzlrdmpaqhi78gvxad5dqqkdrxmc1-python-2.7.18.7/bin/python2"
python2.7-oildev-unstable> pyext/line_input_test.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/g39lzlrdmpaqhi78gvxad5dqqkdrxmc1-python-2.7.18.7/bin/python2"
python2.7-oildev-unstable> pyext/posix_test.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/g39lzlrdmpaqhi78gvxad5dqqkdrxmc1-python-2.7.18.7/bin/python2"
python2.7-oildev-unstable> pyext/setup_fanos.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/g39lzlrdmpaqhi78gvxad5dqqkdrxmc1-python-2.7.18.7/bin/python2"
python2.7-oildev-unstable> pyext/setup_fastlex.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/g39lzlrdmpaqhi78gvxad5dqqkdrxmc1-python-2.7.18.7/bin/python2"
python2.7-oildev-unstable> pyext/setup_libc.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/g39lzlrdmpaqhi78gvxad5dqqkdrxmc1-python-2.7.18.7/bin/python2"
python2.7-oildev-unstable> pyext/setup_line_input.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/g39lzlrdmpaqhi78gvxad5dqqkdrxmc1-python-2.7.18.7/bin/python2"
python2.7-oildev-unstable> pyext/setup_posix.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/g39lzlrdmpaqhi78gvxad5dqqkdrxmc1-python-2.7.18.7/bin/python2"
python2.7-oildev-unstable> pyext/libc_test.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/g39lzlrdmpaqhi78gvxad5dqqkdrxmc1-python-2.7.18.7/bin/python2"
python2.7-oildev-unstable> oil_lang/run.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/5l50g7kzj7v0rdhshld1vx46rf2k5lf9-bash-5.2p26/bin/bash"
python2.7-oildev-unstable> oil_lang/builtin_oil_test.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/g39lzlrdmpaqhi78gvxad5dqqkdrxmc1-python-2.7.18.7/bin/python2"
python2.7-oildev-unstable> oil_lang/expr_parse_test.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/g39lzlrdmpaqhi78gvxad5dqqkdrxmc1-python-2.7.18.7/bin/python2"
python2.7-oildev-unstable> oil_lang/grammar_gen.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/g39lzlrdmpaqhi78gvxad5dqqkdrxmc1-python-2.7.18.7/bin/python2"
python2.7-oildev-unstable> oil_lang/objects_test.py: interpreter directive changed from "#!/usr/bin/env python2" to "/nix/store/g39lzlrdmpaqhi78gvxad5dqqkdrxmc1-python-2.7.18.7/bin/python2"
python2.7-oildev-unstable> substituteStream(): WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file 'pyext/fastlex.c')
python2.7-oildev-unstable> Running phase: updateAutotoolsGnuConfigScriptsPhase
python2.7-oildev-unstable> Running phase: configurePhase
python2.7-oildev-unstable> fixing libtool script ./benchmarks/testdata/ltmain.sh
python2.7-oildev-unstable> patching script interpreter paths in ./configure
python2.7-oildev-unstable> ./configure: interpreter directive changed from "#!/bin/sh" to "/nix/store/5l50g7kzj7v0rdhshld1vx46rf2k5lf9-bash-5.2p26/bin/sh"
python2.7-oildev-unstable> configure flags: --prefix=/nix/store/6as4l1rcbwy4dqfyngha2963g1z56rxb-python2.7-oildev-unstable-2021-07-14 --bindir=/nix/store/6as4l1rcbwy4dqfyngha2963g1z56rxb-python2.7-oildev-unstable-2021-07-14/bin --sbindir=/nix/store/6as4l1rcbwy4dqfyngha2963g1z56rxb-python2.7-oildev-unstable-2021-07-14/sbin --includedir=/nix/store/6as4l1rcbwy4dqfyngha2963g1z56rxb-python2.7-oildev-unstable-2021-07-14/include --oldincludedir=/nix/store/6as4l1rcbwy4dqfyngha2963g1z56rxb-python2.7-oildev-unstable-2021-07-14/include --mandir=/nix/store/6as4l1rcbwy4dqfyngha2963g1z56rxb-python2.7-oildev-unstable-2021-07-14/share/man --infodir=/nix/store/6as4l1rcbwy4dqfyngha2963g1z56rxb-python2.7-oildev-unstable-2021-07-14/share/info --docdir=/nix/store/6as4l1rcbwy4dqfyngha2963g1z56rxb-python2.7-oildev-unstable-2021-07-14/share/doc/python2.7-oildev-unstable --libdir=/nix/store/6as4l1rcbwy4dqfyngha2963g1z56rxb-python2.7-oildev-unstable-2021-07-14/lib --libexecdir=/nix/store/6as4l1rcbwy4dqfyngha2963g1z56rxb-python2.7-oildev-unstable-2021-07-14/libexec --localedir=/nix/store/6as4l1rcbwy4dqfyngha2963g1z56rxb-python2.7-oildev-unstable-2021-07-14/share/locale --without-readline
python2.7-oildev-unstable> ./configure INFO: Argument '--bindir=/nix/store/6as4l1rcbwy4dqfyngha2963g1z56rxb-python2.7-oildev-unstable-2021-07-14/bin' not used by this configure script
python2.7-oildev-unstable> ./configure INFO: Argument '--sbindir=/nix/store/6as4l1rcbwy4dqfyngha2963g1z56rxb-python2.7-oildev-unstable-2021-07-14/sbin' not used by this configure script
python2.7-oildev-unstable> ./configure INFO: Argument '--includedir=/nix/store/6as4l1rcbwy4dqfyngha2963g1z56rxb-python2.7-oildev-unstable-2021-07-14/include' not used by this configure script
python2.7-oildev-unstable> ./configure INFO: Argument '--oldincludedir=/nix/store/6as4l1rcbwy4dqfyngha2963g1z56rxb-python2.7-oildev-unstable-2021-07-14/include' not used by this configure script
python2.7-oildev-unstable> ./configure INFO: Argument '--mandir=/nix/store/6as4l1rcbwy4dqfyngha2963g1z56rxb-python2.7-oildev-unstable-2021-07-14/share/man' not used by this configure script
python2.7-oildev-unstable> ./configure INFO: Argument '--infodir=/nix/store/6as4l1rcbwy4dqfyngha2963g1z56rxb-python2.7-oildev-unstable-2021-07-14/share/info' not used by this configure script
python2.7-oildev-unstable> ./configure INFO: Argument '--docdir=/nix/store/6as4l1rcbwy4dqfyngha2963g1z56rxb-python2.7-oildev-unstable-2021-07-14/share/doc/python2.7-oildev-unstable' not used by this configure script
python2.7-oildev-unstable> ./configure INFO: Argument '--libdir=/nix/store/6as4l1rcbwy4dqfyngha2963g1z56rxb-python2.7-oildev-unstable-2021-07-14/lib' not used by this configure script
python2.7-oildev-unstable> ./configure INFO: Argument '--libexecdir=/nix/store/6as4l1rcbwy4dqfyngha2963g1z56rxb-python2.7-oildev-unstable-2021-07-14/libexec' not used by this configure script
python2.7-oildev-unstable> ./configure INFO: Argument '--localedir=/nix/store/6as4l1rcbwy4dqfyngha2963g1z56rxb-python2.7-oildev-unstable-2021-07-14/share/locale' not used by this configure script
python2.7-oildev-unstable> ./configure: Wrote _build/detected-cpp-config.h
procmail-aarch64-unknown-linux-gnu> cd src; make ../autoconf.h
procmail-aarch64-unknown-linux-gnu> make[1]: Entering directory '/build/procmail-3.24/src'
procmail-aarch64-unknown-linux-gnu> /nix/store/5l50g7kzj7v0rdhshld1vx46rf2k5lf9-bash-5.2p26/bin/bash ./autoconf /nix/store/5l50g7kzj7v0rdhshld1vx46rf2k5lf9-bash-5.2p26/bin/bash "rm -f" "mv -f" /dev/null \
procmail-aarch64-unknown-linux-gnu>  "grep -F" "make" o "__defaults__" \
procmail-aarch64-unknown-linux-gnu>  "/nix/store/57g24b211fs148pp9017ycs20vf5ia9j-procmail-aarch64-unknown-linux-gnu-3.24/bin" ../autoconf.h
procmail-aarch64-unknown-linux-gnu> ==============================================================================
procmail-aarch64-unknown-linux-gnu> In order for the kernel-locking tests to work as intended I have to be able to
procmail-aarch64-unknown-linux-gnu> test-lock files on as many semantically different filesystems as possible (for
procmail-aarch64-unknown-linux-gnu> more information about this, READ PARAGRAPH TWO in INSTALL).  To suppress this
procmail-aarch64-unknown-linux-gnu> prompt you can set the LOCKINGTEST variable in the Makefile.
procmail-aarch64-unknown-linux-gnu>
procmail-aarch64-unknown-linux-gnu> Please add writable directories to the list.  You should only add directories
procmail-aarch64-unknown-linux-gnu> that reside on filesystems that have unique characteristics.  E.g. if you have
procmail-aarch64-unknown-linux-gnu> several remote NFS partitions, pick some unique client-server pairs, there is
procmail-aarch64-unknown-linux-gnu> little use in picking the same server twice from the same client-machine.
procmail-aarch64-unknown-linux-gnu> An excellent candidate would be a remotely mounted mail spool directory.
procmail-aarch64-unknown-linux-gnu> ==============================================================================
procmail-aarch64-unknown-linux-gnu> I will temporarily use a testdirectory named _locktest
procmail-aarch64-unknown-linux-gnu> in the following directories:
procmail-aarch64-unknown-linux-gnu> /tmp .
procmail-aarch64-unknown-linux-gnu> If you would like to add any, please specify them below,
procmail-aarch64-unknown-linux-gnu> press return to continue:
procmail-aarch64-unknown-linux-gnu> Initiating fcntl()/kernel-locking-support tests
procmail-aarch64-unknown-linux-gnu> Proceeding with kernel-locking-support tests in the background
procmail-aarch64-unknown-linux-gnu> Testing for const
procmail-aarch64-unknown-linux-gnu> ./autoconf: line 735: ./_autotst: cannot execute binary file: Exec format error
procmail-aarch64-unknown-linux-gnu> Testing for volatile
procmail-aarch64-unknown-linux-gnu> Testing for enum
procmail-aarch64-unknown-linux-gnu> ./autoconf: line 790: ./_autotst: cannot execute binary file: Exec format error
procmail-aarch64-unknown-linux-gnu> Your system appears to not (correctly) support at least one of:
procmail-aarch64-unknown-linux-gnu> const, volatile, function prototypes, and enum types.  Future
procmail-aarch64-unknown-linux-gnu> versions of procmail will probably require support for all of them,
procmail-aarch64-unknown-linux-gnu> so you should either upgrade your compiler to one that's compliant
procmail-aarch64-unknown-linux-gnu> with the ISO C standard (the standard's over 10 years old, for
procmail-aarch64-unknown-linux-gnu> goodness sake), or send email to <bug@procmail.org> explaining why
procmail-aarch64-unknown-linux-gnu> you need procmail to continue to support K&R C.
procmail-aarch64-unknown-linux-gnu> Checking for POSIX and ANSI/ISO system include files
procmail-aarch64-unknown-linux-gnu> Checking for network/comsat/biff support
procmail-aarch64-unknown-linux-gnu> Testing for void*, size_t, off_t, pid_t, time_t, mode_t, uid_t & gid_t
procmail-aarch64-unknown-linux-gnu> Checking realloc implementation
python2.7-oildev-unstable> ./configure: Wrote _build/detected-config.sh and _build/detected-config.h
python2.7-oildev-unstable> Running phase: buildPhase
python2.7-oildev-unstable> Executing setuptoolsBuildPhase
python2.7-oildev-unstable> Removing _devbuild/gen/*
procmail-aarch64-unknown-linux-gnu> The test program failed somehow.  Assuming realloc is fine
procmail-aarch64-unknown-linux-gnu> Testing for WIFEXITED(), WIFSTOPPED(), WEXITSTATUS() & WSIGTERM()
python2.7-oildev-unstable> asdl/hnode.asdl -> (asdl_main) -> _devbuild/gen/hnode_asdl.py
procmail-aarch64-unknown-linux-gnu> Testing for various struct passwd members
procmail-aarch64-unknown-linux-gnu> Testing for memmove, strchr, strpbrk, strcspn, strtol, strstr,
procmail-aarch64-unknown-linux-gnu>     rename, setrgid, setegid, pow, opendir, mkdir, waitpid, fsync,
procmail-aarch64-unknown-linux-gnu>     ftruncate, strtod, strncasecmp, strerror, strlcat,
procmail-aarch64-unknown-linux-gnu>     memset, bzero, and _exit
python2.7-oildev-unstable> frontend/types.asdl -> (asdl_main) -> _devbuild/gen/types_asdl.py
python2.7-oildev-unstable> core/runtime.asdl -> (asdl_main) -> _devbuild/gen/runtime_asdl.py
procmail-aarch64-unknown-linux-gnu> Determining the maximum number of 16 byte arguments execv() takes
python2.7-oildev-unstable> tools/find/find.asdl -> (asdl_main) -> _devbuild/gen/find_asdl.py
python2.7-oildev-unstable>   (frontend/consts_gen) -> _devbuild/gen/id_kind_asdl.py
python2.7-oildev-unstable>   (frontend/consts_gen) -> _devbuild/gen/id_kind.py
procmail-aarch64-unknown-linux-gnu> Whoeaaa!  This actually can't happen.
procmail-aarch64-unknown-linux-gnu> You have a look and see if you detect anything uncanny:
procmail-aarch64-unknown-linux-gnu> *******************************************************
procmail-aarch64-unknown-linux-gnu> _autotst.c: In function 'main':
procmail-aarch64-unknown-linux-gnu> _autotst.c:110:9: warning: ignoring return value of 'setgid' declared with attribute 'warn_unused_result' [-Wunused-result]
procmail-aarch64-unknown-linux-gnu>   110 |       { setgid(2);
procmail-aarch64-unknown-linux-gnu>       |         ^~~~~~~~~
procmail-aarch64-unknown-linux-gnu> _autotst.c:114:12: warning: ignoring return value of 'setuid' declared with attribute 'warn_unused_result' [-Wunused-result]
procmail-aarch64-unknown-linux-gnu>   114 |          { setuid(2);
procmail-aarch64-unknown-linux-gnu>       |            ^~~~~~~~~
procmail-aarch64-unknown-linux-gnu> _autotst.c:127:12: warning: ignoring return value of 'setegid' declared with attribute 'warn_unused_result' [-Wunused-result]
procmail-aarch64-unknown-linux-gnu>   127 |          { setegid(groups[i]);
procmail-aarch64-unknown-linux-gnu>       |            ^~~~~~~~~~~~~~~~~~
procmail-aarch64-unknown-linux-gnu> _autotst.c:145:6: warning: ignoring return value of 'chown' declared with attribute 'warn_unused_result' [-Wunused-result]
procmail-aarch64-unknown-linux-gnu>   145 |      chown(argv[1],2,getegid());setuid(2);     /* adjust the directory first */
procmail-aarch64-unknown-linux-gnu>       |      ^~~~~~~~~~~~~~~~~~~~~~~~~~
procmail-aarch64-unknown-linux-gnu> _autotst.c:145:33: warning: ignoring return value of 'setuid' declared with attribute 'warn_unused_result' [-Wunused-result]
procmail-aarch64-unknown-linux-gnu>   145 |      chown(argv[1],2,getegid());setuid(2);     /* adjust the directory first */
procmail-aarch64-unknown-linux-gnu>       |                                 ^~~~~~~~~
procmail-aarch64-unknown-linux-gnu> ./autoconf: line 1401: ./_autotst: cannot execute binary file: Exec format error
procmail-aarch64-unknown-linux-gnu> *******************************************************
procmail-aarch64-unknown-linux-gnu> I suggest you take a look at the definition of LDFLAGS*
procmail-aarch64-unknown-linux-gnu> in the Makefile before you try make again.
procmail-aarch64-unknown-linux-gnu> make[1]: *** [Makefile:124: ../autoconf.h] Error 1
procmail-aarch64-unknown-linux-gnu> make[1]: Leaving directory '/build/procmail-3.24/src'
procmail-aarch64-unknown-linux-gnu> make: *** [Makefile:155: autoconf.h] Error 2
note: keeping build directory '/comp-temp/nix-build-procmail-aarch64-unknown-linux-gnu-3.24.drv-2'
error: builder for '/nix/store/c1sbqz708i45rx8lf1n95hsk7v7hvhhz-procmail-aarch64-unknown-linux-gnu-3.24.drv' failed with exit code 2;
       last 20 log lines:
       >       |         ^~~~~~~~~
       > _autotst.c:114:12: warning: ignoring return value of 'setuid' declared with attribute 'warn_unused_result' [-Wunused-result]
       >   114 |          { setuid(2);
       >       |            ^~~~~~~~~
       > _autotst.c:127:12: warning: ignoring return value of 'setegid' declared with attribute 'warn_unused_result' [-Wunused-result]
       >   127 |          { setegid(groups[i]);
       >       |            ^~~~~~~~~~~~~~~~~~
       > _autotst.c:145:6: warning: ignoring return value of 'chown' declared with attribute 'warn_unused_result' [-Wunused-result]
       >   145 |      chown(argv[1],2,getegid());setuid(2);     /* adjust the directory first */
       >       |      ^~~~~~~~~~~~~~~~~~~~~~~~~~
       > _autotst.c:145:33: warning: ignoring return value of 'setuid' declared with attribute 'warn_unused_result' [-Wunused-result]
       >   145 |      chown(argv[1],2,getegid());setuid(2);     /* adjust the directory first */
       >       |                                 ^~~~~~~~~
       > ./autoconf: line 1401: ./_autotst: cannot execute binary file: Exec format error
       > *******************************************************
       > I suggest you take a look at the definition of LDFLAGS*
       > in the Makefile before you try make again.
       > make[1]: *** [Makefile:124: ../autoconf.h] Error 1
       > make[1]: Leaving directory '/build/procmail-3.24/src'
       > make: *** [Makefile:155: autoconf.h] Error 2
       For full logs, run 'nix log /nix/store/c1sbqz708i45rx8lf1n95hsk7v7hvhhz-procmail-aarch64-unknown-linux-gnu-3.24.drv'.
error: 1 dependencies of derivation '/nix/store/3cqa7lkkjjzn7g7zvjw9q1d9dkxqwngq-procmail-aarch64-unknown-linux-gnu-3.24-binlore.drv' failed to build
error: 9 dependencies of derivation '/nix/store/8knpc6nk91ahzqfi3smq1jxsd0rfgy26-more-binlore.drv' failed to build
python2.7-oildev-unstable>   (frontend/option_gen) -> _devbuild/gen/option_asdl.py
python2.7-oildev-unstable>   (frontend/flag_gen) -> _devbuild/gen/arg_types.py
python2.7-oildev-unstable> frontend/syntax.asdl -> (asdl_main) -> _devbuild/gen/syntax_asdl.py
python2.7-oildev-unstable> mycpp/examples/expr.asdl -> (asdl_main) -> _devbuild/gen/expr_asdl.py
python2.7-oildev-unstable> asdl/examples/demo_lib.asdl -> (asdl_main) -> _devbuild/gen/demo_lib_asdl.py
python2.7-oildev-unstable> asdl/examples/typed_demo.asdl -> (asdl_main) -> _devbuild/gen/typed_demo_asdl.py
python2.7-oildev-unstable> asdl/examples/shared_variant.asdl -> (asdl_main) -> _devbuild/gen/shared_variant_asdl.py
python2.7-oildev-unstable> asdl/examples/typed_arith.asdl -> (asdl_main) -> _devbuild/gen/typed_arith_asdl.py
python2.7-oildev-unstable> oil_lang/grammar.pgen2 -> (oil_lang/grammar_gen) -> _devbuild/gen/grammar{.marshal,_nt.py}
python2.7-oildev-unstable> tools/find/find.pgen2 -> (oil_lang/grammar_gen) -> _devbuild/gen/find{.marshal,_nt.py}
python2.7-oildev-unstable> mycpp/examples/arith.pgen2 -> (oil_lang/grammar_gen) -> _devbuild/gen/arith{.marshal,_nt.py}
python2.7-oildev-unstable>   (pyext/setup_libc.py) -> libc.so
python2.7-oildev-unstable> In file included from /nix/store/g39lzlrdmpaqhi78gvxad5dqqkdrxmc1-python-2.7.18.7/include/python2.7/Python.h:8,
python2.7-oildev-unstable>                  from pyext/libc.c:22:
python2.7-oildev-unstable> /nix/store/g39lzlrdmpaqhi78gvxad5dqqkdrxmc1-python-2.7.18.7/include/python2.7/pyconfig.h:1292: warning: "_POSIX_C_SOURCE" redefined
python2.7-oildev-unstable>  1292 | #define _POSIX_C_SOURCE 200112L
python2.7-oildev-unstable>       |
python2.7-oildev-unstable> In file included from /nix/store/iwxsnv263d6gmqrs9wxpzm6l4p7cdz6j-glibc-2.38-44-dev/include/bits/libc-header-start.h:33,
python2.7-oildev-unstable>                  from /nix/store/iwxsnv263d6gmqrs9wxpzm6l4p7cdz6j-glibc-2.38-44-dev/include/stdio.h:27,
python2.7-oildev-unstable>                  from pyext/libc.c:12:
python2.7-oildev-unstable> /nix/store/iwxsnv263d6gmqrs9wxpzm6l4p7cdz6j-glibc-2.38-44-dev/include/features.h:292: note: this is the location of the previous definition
python2.7-oildev-unstable>   292 | # define _POSIX_C_SOURCE        200809L
python2.7-oildev-unstable>       |
python2.7-oildev-unstable> /nix/store/g39lzlrdmpaqhi78gvxad5dqqkdrxmc1-python-2.7.18.7/include/python2.7/pyconfig.h:1311: warning: "_XOPEN_SOURCE" redefined
python2.7-oildev-unstable>  1311 | #define _XOPEN_SOURCE 600
python2.7-oildev-unstable>       |
python2.7-oildev-unstable> /nix/store/iwxsnv263d6gmqrs9wxpzm6l4p7cdz6j-glibc-2.38-44-dev/include/features.h:216: note: this is the location of the previous definition
python2.7-oildev-unstable>   216 | # define _XOPEN_SOURCE  700
python2.7-oildev-unstable>       |
python2.7-oildev-unstable> OK _test/unit/pyext/libc_test.py.log
python2.7-oildev-unstable>   (pyext/setup_posix.py) -> posix_.so
python2.7-oildev-unstable> OK _test/unit/pyext/posix_test.py.log
python2.7-oildev-unstable>   (asdl_main c) -> _gen/frontend/types.asdl_c.h
python2.7-oildev-unstable>   (frontend/consts_gen c) -> _gen/frontend/id_kind.asdl_c.h
python2.7-oildev-unstable>   (lexer_gen) -> _build/tmp/frontend/match.re2c.txt
python2.7-oildev-unstable> build/py.sh: line 289: /nix/store/y6jvbxq84s6sj3453zb1rzh60gfj9bqh-re2c-aarch64-unknown-linux-gnu-1.0.3/bin/re2c: cannot execute binary file: Exec format error
python2.7-oildev-unstable> /nix/store/yq9qag5ak3w15nhcqplnhxpny6295l36-stdenv-linux/setup: line 131: pop_var_context: head of shell_variables not a function context
note: keeping build directory '/comp-temp/nix-build-python2.7-oildev-unstable-2021-07-14.drv-1'
error: builder for '/nix/store/h08yllwbqr0xx6d9k3x1ah97fq5c7j4p-python2.7-oildev-unstable-2021-07-14.drv' failed with exit code 126;
       last 20 log lines:
       > In file included from /nix/store/iwxsnv263d6gmqrs9wxpzm6l4p7cdz6j-glibc-2.38-44-dev/include/bits/libc-header-start.h:33,
       >                  from /nix/store/iwxsnv263d6gmqrs9wxpzm6l4p7cdz6j-glibc-2.38-44-dev/include/stdio.h:27,
       >                  from pyext/libc.c:12:
       > /nix/store/iwxsnv263d6gmqrs9wxpzm6l4p7cdz6j-glibc-2.38-44-dev/include/features.h:292: note: this is the location of the previous definition
       >   292 | # define _POSIX_C_SOURCE        200809L
       >       |
       > /nix/store/g39lzlrdmpaqhi78gvxad5dqqkdrxmc1-python-2.7.18.7/include/python2.7/pyconfig.h:1311: warning: "_XOPEN_SOURCE" redefined
       >  1311 | #define _XOPEN_SOURCE 600
       >       |
       > /nix/store/iwxsnv263d6gmqrs9wxpzm6l4p7cdz6j-glibc-2.38-44-dev/include/features.h:216: note: this is the location of the previous definition
       >   216 | # define _XOPEN_SOURCE  700
       >       |
       > OK _test/unit/pyext/libc_test.py.log
       >   (pyext/setup_posix.py) -> posix_.so
       > OK _test/unit/pyext/posix_test.py.log
       >   (asdl_main c) -> _gen/frontend/types.asdl_c.h
       >   (frontend/consts_gen c) -> _gen/frontend/id_kind.asdl_c.h
       >   (lexer_gen) -> _build/tmp/frontend/match.re2c.txt
       > build/py.sh: line 289: /nix/store/y6jvbxq84s6sj3453zb1rzh60gfj9bqh-re2c-aarch64-unknown-linux-gnu-1.0.3/bin/re2c: cannot execute binary file: Exec format error
       > /nix/store/yq9qag5ak3w15nhcqplnhxpny6295l36-stdenv-linux/setup: line 131: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/h08yllwbqr0xx6d9k3x1ah97fq5c7j4p-python2.7-oildev-unstable-2021-07-14.drv'.
error: 1 dependencies of derivation '/nix/store/794yk8ynmizfr43ad5sa93q2nwhrn3lw-resholve-0.9.1.drv' failed to build
error: 11 dependencies of derivation '/nix/store/pi9rplnq55ks17xcpm4cvxs55ab7hwq5-xdg-utils-aarch64-unknown-linux-gnu-1.2.0.drv' failed to build
````
