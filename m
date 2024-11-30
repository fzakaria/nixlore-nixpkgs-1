From: "sei40kr" <sei40kr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] zinit: refactor and modernize; fix {manpage,_zinit} not found;
Date: Sat, 30 Nov 2024 04:45:03 +0000
Message-ID: <358234.c2508828210@nixpkgs.nixlore.dev>
In-Reply-To: <358234@nixpkgs.nixlore.dev>
References: <358234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358234#issuecomment-2508828210
X-GitHub-Login: sei40kr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Somehow the build fails in my environment.~~

Sorry, it was likely due to my environment, ignore this:
https://github.com/sei40kr/dotfiles/blob/master/overlays/zinit/no-doc-copy.patch

---
```
this derivation will be built:
  /nix/store/0xy6rljmy0ymwv89s46xnf9rs2l1fpkh-zinit-3.13.1.drv
building '/nix/store/0xy6rljmy0ymwv89s46xnf9rs2l1fpkh-zinit-3.13.1.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/mvg6yjwa53x02ysfwqd84rp909zjl9cc-source
source root is source
Running phase: patchPhase
applying patch /nix/store/5l4m1064fll2wiw3jb34syma9y4hyrd5-no-doc-copy.patch
patching file zinit.zsh
Hunk #1 succeeded at 1315 with fuzz 2 (offset 9 lines).
Hunk #2 succeeded at 2888 (offset 12 lines).
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
build flags: SHELL=/nix/store/0irlcqx2n3qm6b1pc9rsd2i8qpvcccaj-bash-5.2p37/bin/bash
rm -rf *.zwc doc/zsdoc/zinit{'','-additional','-autoload','-install','-side'}.zsh.adoc doc/zsdoc/data/
Running phase: installPhase
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/9x0602ddaxl7iskr218zjw65ikggqp6i-zinit-3.13.1
checking for references to /build/ in /nix/store/9x0602ddaxl7iskr218zjw65ikggqp6i-zinit-3.13.1...
patching script interpreter paths in /nix/store/9x0602ddaxl7iskr218zjw65ikggqp6i-zinit-3.13.1
shrinking RPATHs of ELF executables and libraries in /nix/store/s2aw4nn39ar2gsjkkwws1mz2fifnw3a5-zinit-3.13.1-man
checking for references to /build/ in /nix/store/s2aw4nn39ar2gsjkkwws1mz2fifnw3a5-zinit-3.13.1-man...
gzipping man pages under /nix/store/s2aw4nn39ar2gsjkkwws1mz2fifnw3a5-zinit-3.13.1-man/share/man/
patching script interpreter paths in /nix/store/s2aw4nn39ar2gsjkkwws1mz2fifnw3a5-zinit-3.13.1-man
substituteStream() in derivation zinit-3.13.1: ERROR: pattern zinit.1 doesn't match anything in file '/nix/store/9x0602ddaxl7iskr218zjw65ikggqp6i-zinit-3.13.1/share/zinit/zinit.zsh'
error: builder for '/nix/store/0xy6rljmy0ymwv89s46xnf9rs2l1fpkh-zinit-3.13.1.drv' failed with exit code 1;
       last 24 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/mvg6yjwa53x02ysfwqd84rp909zjl9cc-source
       > source root is source
       > Running phase: patchPhase
       > applying patch /nix/store/5l4m1064fll2wiw3jb34syma9y4hyrd5-no-doc-copy.patch
       > patching file zinit.zsh
       > Hunk #1 succeeded at 1315 with fuzz 2 (offset 9 lines).
       > Hunk #2 succeeded at 2888 (offset 12 lines).
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > build flags: SHELL=/nix/store/0irlcqx2n3qm6b1pc9rsd2i8qpvcccaj-bash-5.2p37/bin/bash
       > rm -rf *.zwc doc/zsdoc/zinit{'','-additional','-autoload','-install','-side'}.zsh.adoc doc/zsdoc/data/
       > Running phase: installPhase
       > Running phase: fixupPhase
       > shrinking RPATHs of ELF executables and libraries in /nix/store/9x0602ddaxl7iskr218zjw65ikggqp6i-zinit-3.13.1
       > checking for references to /build/ in /nix/store/9x0602ddaxl7iskr218zjw65ikggqp6i-zinit-3.13.1...
       > patching script interpreter paths in /nix/store/9x0602ddaxl7iskr218zjw65ikggqp6i-zinit-3.13.1
       > shrinking RPATHs of ELF executables and libraries in /nix/store/s2aw4nn39ar2gsjkkwws1mz2fifnw3a5-zinit-3.13.1-man
       > checking for references to /build/ in /nix/store/s2aw4nn39ar2gsjkkwws1mz2fifnw3a5-zinit-3.13.1-man...
       > gzipping man pages under /nix/store/s2aw4nn39ar2gsjkkwws1mz2fifnw3a5-zinit-3.13.1-man/share/man/
       > patching script interpreter paths in /nix/store/s2aw4nn39ar2gsjkkwws1mz2fifnw3a5-zinit-3.13.1-man
       > substituteStream() in derivation zinit-3.13.1: ERROR: pattern zinit.1 doesn't match anything in file '/nix/store/9x0602ddaxl7iskr218zjw65ikggqp6i-zinit-3.13.1/share/zinit/zinit.zsh'
       For full logs, run 'nix log /nix/store/0xy6rljmy0ymwv89s46xnf9rs2l1fpkh-zinit-3.13.1.drv'.
```
nix-shell -p nix-info --run "nix-info -m"
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.10, NixOS, 24.11 (Vicuna), 24.11.20241125.a9330c1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/sei40kr/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/sei40kr/.nix-profile/etc/xdg/nix/nix.conf:/home/sei40kr/.local/state/nix/profile/etc/xdg/nix/nix.conf:/home/sei40kr/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/sei40kr/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/kqpjnkkpv1drbnvrqbhnyd2ixy9dymzb-lix-2.91.1/share`
 - nixpkgs: `/nix/store/4d98a8yy9v4ifll1cig1rmqcgigv31r3-source`
 ```
