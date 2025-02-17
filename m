From: "dcarosone" <dcarosone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nvi
Date: Mon, 17 Feb 2025 23:44:30 +0000
Message-ID: <382978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382978
X-GitHub-Login: dcarosone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

❯ nix shell nixpkgs#nvi


### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/287964194

### Relevant log output

```console
error: builder for '/nix/store/vnzbgmh1shngw3slf6dj4s0jny42d9sb-nvi-1.81.6.drv' failed with exit code 2;
       last 25 log lines:
       > /nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/bash ./libtool --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I. -I../dist  -D__REGEX_PRIVATE -I. -I../dist/../include -DVI=\"/nix/store/33z7hl3vq8dv67jc0x32pwnlarayzdnk-nvi-1.81.6/bin/`echo vi-ipc | sed 's,x,x,'`\" -I../dist/../regex    -O -c -o key.lo `test -f '../dist/../common/key.c' || echo '../dist/'`../dist/../common/key.c
       >  gcc -DHAVE_CONFIG_H -I. -I../dist -D__REGEX_PRIVATE -I. -I../dist/../include -DVI=\"/nix/store/33z7hl3vq8dv67jc0x32pwnlarayzdnk-nvi-1.81.6/bin/vi-ipc\" -I../dist/../regex -O -c ../dist/../common/key.c  -fPIC -DPIC -o .libs/key.o
       > /nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/bash ./libtool --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I. -I../dist  -D__REGEX_PRIVATE -I. -I../dist/../include -DVI=\"/nix/store/33z7hl3vq8dv67jc0x32pwnlarayzdnk-nvi-1.81.6/bin/`echo vi-ipc | sed 's,x,x,'`\" -I../dist/../regex    -O -c -o db.lo `test -f '../dist/../common/db.c' || echo '../dist/'`../dist/../common/db.c
       >  gcc -DHAVE_CONFIG_H -I. -I../dist -D__REGEX_PRIVATE -I. -I../dist/../include -DVI=\"/nix/store/33z7hl3vq8dv67jc0x32pwnlarayzdnk-nvi-1.81.6/bin/vi-ipc\" -I../dist/../regex -O -c ../dist/../common/db.c  -fPIC -DPIC -o .libs/db.o
       > /nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/bash ./libtool --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I. -I../dist  -D__REGEX_PRIVATE -I. -I../dist/../include -DVI=\"/nix/store/33z7hl3vq8dv67jc0x32pwnlarayzdnk-nvi-1.81.6/bin/`echo vi-ipc | sed 's,x,x,'`\" -I../dist/../regex    -O -c -o main.lo `test -f '../dist/../common/main.c' || echo '../dist/'`../dist/../common/main.c
       >  gcc -DHAVE_CONFIG_H -I. -I../dist -D__REGEX_PRIVATE -I. -I../dist/../include -DVI=\"/nix/store/33z7hl3vq8dv67jc0x32pwnlarayzdnk-nvi-1.81.6/bin/vi-ipc\" -I../dist/../regex -O -c ../dist/../common/main.c  -fPIC -DPIC -o .libs/main.o
       > ../dist/../common/main.c: In function 'editor':
       > ../dist/../common/main.c:389:23: warning: ignoring return value of 'write' declared with attribute 'warn_unused_result' [-Wunused-result]
       >   389 |                 (void)write(STDOUT_FILENO, p, len);
       >       |                       ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > /nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/bash ./libtool --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I. -I../dist  -D__REGEX_PRIVATE -I. -I../dist/../include -DVI=\"/nix/store/33z7hl3vq8dv67jc0x32pwnlarayzdnk-nvi-1.81.6/bin/`echo vi-ipc | sed 's,x,x,'`\" -I../dist/../regex    -O -c -o mark.lo `test -f '../dist/../common/mark.c' || echo '../dist/'`../dist/../common/mark.c
       >  gcc -DHAVE_CONFIG_H -I. -I../dist -D__REGEX_PRIVATE -I. -I../dist/../include -DVI=\"/nix/store/33z7hl3vq8dv67jc0x32pwnlarayzdnk-nvi-1.81.6/bin/vi-ipc\" -I../dist/../regex -O -c ../dist/../common/mark.c  -fPIC -DPIC -o .libs/mark.o
       > /nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/bash ./libtool --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I. -I../dist  -D__REGEX_PRIVATE -I. -I../dist/../include -DVI=\"/nix/store/33z7hl3vq8dv67jc0x32pwnlarayzdnk-nvi-1.81.6/bin/`echo vi-ipc | sed 's,x,x,'`\" -I../dist/../regex    -O -c -o msg.lo `test -f '../dist/../common/msg.c' || echo '../dist/'`../dist/../common/msg.c
       >  gcc -DHAVE_CONFIG_H -I. -I../dist -D__REGEX_PRIVATE -I. -I../dist/../include -DVI=\"/nix/store/33z7hl3vq8dv67jc0x32pwnlarayzdnk-nvi-1.81.6/bin/vi-ipc\" -I../dist/../regex -O -c ../dist/../common/msg.c  -fPIC -DPIC -o .libs/msg.o
       > /nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/bash ./libtool --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I. -I../dist  -D__REGEX_PRIVATE -I. -I../dist/../include -DVI=\"/nix/store/33z7hl3vq8dv67jc0x32pwnlarayzdnk-nvi-1.81.6/bin/`echo vi-ipc | sed 's,x,x,'`\" -I../dist/../regex    -O -c -o options.lo `test -f '../dist/../common/options.c' || echo '../dist/'`../dist/../common/options.c
       >  gcc -DHAVE_CONFIG_H -I. -I../dist -D__REGEX_PRIVATE -I. -I../dist/../include -DVI=\"/nix/store/33z7hl3vq8dv67jc0x32pwnlarayzdnk-nvi-1.81.6/bin/vi-ipc\" -I../dist/../regex -O -c ../dist/../common/options.c  -fPIC -DPIC -o .libs/options.o
       > /nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/bash ./libtool --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I. -I../dist  -D__REGEX_PRIVATE -I. -I../dist/../include -DVI=\"/nix/store/33z7hl3vq8dv67jc0x32pwnlarayzdnk-nvi-1.81.6/bin/`echo vi-ipc | sed 's,x,x,'`\" -I../dist/../regex    -O -c -o options_f.lo `test -f '../dist/../common/options_f.c' || echo '../dist/'`../dist/../common/options_f.c
       >  gcc -DHAVE_CONFIG_H -I. -I../dist -D__REGEX_PRIVATE -I. -I../dist/../include -DVI=\"/nix/store/33z7hl3vq8dv67jc0x32pwnlarayzdnk-nvi-1.81.6/bin/vi-ipc\" -I../dist/../regex -O -c ../dist/../common/options_f.c  -fPIC -DPIC -o .libs/options_f.o
       > ../dist/../common/options_f.c: In function 'f_encoding':
       > ../dist/../common/options_f.c:324:16: error: implicit declaration of function 'conv_enc' [-Wimplicit-function-declaration]
       >   324 |         return conv_enc(sp, offset, str);
       >       |                ^~~~~~~~
       > make[1]: *** [Makefile:902: options_f.lo] Error 1
       > make[1]: Leaving directory '/build/nvi-1.81.6/build.unix'
       > make: *** [Makefile:570: all] Error 2
```

### Additional context

last successful build 2024-02-04, also failing on `staging-next`

### System metadata


 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.13, NixOS, 25.05 (Warbler), 25.05.20250216.d74a233`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.0-dev-pre20250217-02c1231
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/dan/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/dan/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/dan/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/dan/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/store/gxdk4pwnr44ql8fzin6h1fpqfsvfyjbg-gnome-settings-daemon-47.2/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/swjziqy15fbs1hghdkghsc7ns57adq3l-lix-2.93.0-dev-pre20250217-02c1231/share`
 - nixpkgs: `/nix/store/s1fbk6a410xn8vcaj54iqv22agyn0ria-source`

### Notify maintainers


---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/382978
