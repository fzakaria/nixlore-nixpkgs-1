From: "leomeinel" <leomeinel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `nixos-rebuild boot --flake .` fails due to build error for `git-2.42.0`
Date: Sat, 30 Mar 2024 11:31:23 +0000
Message-ID: <300212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300212
X-GitHub-Login: leomeinel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When trying to rebuild my current flake that I installed ~1 week ago, I get a weird build error for `git-2.42.0`. I am currently on 23.11-stable (x86_64).

It seems to fail here:

*From `nix log /nix/store/b5r7m5dm6rb4wljndp3ynwjqjpzb9g3p-git-2.42.0.drv`*
```
[...]
install -d -m 755 /usr/local/libexec/git-core
install: cannot create directory '/usr': Permission denied.
[...]
```
### Steps To Reproduce

Steps to reproduce the behavior:

1. Rebuild my current flake ([This](https://git.meinel.link/public-leo/nixos-install) is somewhat similar)

### Expected behavior

A successful rebuild

### Additional context

*Error*
```
warning: Git tree '/root/src/nixos-install' is dirty
warning: creating lock file '/root/src/nixos-install/flake.lock'
warning: Git tree '/root/src/nixos-install' is dirty
building the system configuration...
warning: Git tree '/root/src/nixos-install' is dirty
error: builder for '/nix/store/b5r7m5dm6rb4wljndp3ynwjqjpzb9g3p-git-2.42.0.drv' failed with exit code 2;
       last 10 log lines:
       > make: Entering directory '/build/git-2.42.0/contrib/subtree'
       > make -C ../../ GIT-VERSION-FILE
       > make[1]: Entering directory '/build/git-2.42.0'
       > make[1]: 'GIT-VERSION-FILE' is up to date.
       > make[1]: Leaving directory '/build/git-2.42.0'
       > install -d -m 755 /usr/local/libexec/git-core
       > install: cannot create directory '/usr': Permission denied
       > make: *** [Makefile:69: install] Error 1
       > make: Leaving directory '/build/git-2.42.0/contrib/subtree'
       > /nix/store/10i1kjjq5szjn1gp6418x8bc1hswqc90-stdenv-linux/setup: line 131: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/b5r7m5dm6rb4wljndp3ynwjqjpzb9g3p-git-2.42.0.drv'.
error: 1 dependencies of derivation '/nix/store/x1q2zxk1r2way7ac18bbfw3in0ii1fxi-hm_gitconfig.drv' failed to build
error: 1 dependencies of derivation '/nix/store/7khwv9vs3i9vqqknjjr73zpg4y68zk17-home-manager-files.drv' failed to build
error: 1 dependencies of derivation '/nix/store/wqr7ckgagrfgrdxd6wii7h4kj7byhbzs-home-manager-files.drv' failed to build
error: 1 dependencies of derivation '/nix/store/7lgzhrgbfik58g33hsf0jn8y1yc2gm5m-home-manager-generation.drv' failed to build
error: 1 dependencies of derivation '/nix/store/sdz4h6nf69hdi9x362zpfqhq65lfpxcx-home-manager-generation.drv' failed to build
error: 1 dependencies of derivation '/nix/store/fc34z9bmqkr3zh0xpxmff5ym9a9w7vhn-unit-home-manager-root.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/c0xpsbpbrh5br7daf7bx4yckjb9rpxdx-system-units.drv' failed to build
error: 1 dependencies of derivation '/nix/store/7np27w59vh0727r111f5f6b2g7ikqr5x-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/cawdayy0fallmgyv2zb3zlf2abjajlw1-nixos-system-cyan-23.11.20240328.219951b.drv' failed to build
```
*`nix log /nix/store/b5r7m5dm6rb4wljndp3ynwjqjpzb9g3p-git-2.42.0.drv`*
```
warning: The interpretation of store paths arguments ending in `.drv` recently changed. If this command is now failing try again with '/nix/store/b5r7m5dm6rb4wljndp3ynwjqjpzb9g3p-git-2.42.0.drv^*'
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: unpackPhase
unpacking source archive /nix/store/rz9r1pcv1r0yw5f9x1hfvbsz254l71b8-git-2.42.0.tar.xz
source root is git-2.42.0
setting SOURCE_DATE_EPOCH to timestamp 1692638720 of file git-2.42.0/xdiff/xutils.h
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: patchPhase
applying patch /nix/store/j6vpikcvv4ry0pwalvpz1m65k2wckavl-docbook2texi.patch
patching file Documentation/Makefile
Hunk #1 succeeded at 167 (offset 35 lines).
[...]
t/lib-commit-graph.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/r9h133c9m8f6jnlsqzwf89zg9w0w78s8-bash-5.2-p15/bin/sh"
t/t0000-basic.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/r9h133c9m8f6jnlsqzwf89zg9w0w78s8-bash-5.2-p15/bin/sh"
[...]
t/t9903-bash-prompt.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/r9h133c9m8f6jnlsqzwf89zg9w0w78s8-bash-5.2-p15/bin/sh"
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: configurePhase
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
Running phase: buildPhase
build flags: -j8 SHELL=/nix/store/r9h133c9m8f6jnlsqzwf89zg9w0w78s8-bash-5.2-p15/bin/bash prefix=\$\{out\} SHELL_PATH=/nix/store/r9h133c9m8f6jnlsqzwf89zg9w0w78s8-bash-5.2-p15/bin/bash PERL_PATH=/nix/store/rk5xpm1vmkqzk90wabxpjdq10l016bnv-pe>
GIT_VERSION = 2.42.0
    * new build flags
    CC oss-fuzz/fuzz-commit-graph.o
[...]
    SUBDIR git-gui
GITGUI_VERSION = 0.21.GITGUI
    * new locations or Tcl/Tk interpreter
    MSGFMT    po/bg.msg     MSGFMT    po/de.msg     MSGFMT    po/el.msg     MSGFMT    po/fr.msg     MSGFMT    po/hu.msg     MSGFMT    po/it.msg     MSGFMT    po/ja.msg     MSGFMT    po/nb.msg 520 translated.
[...]
317 translated messages.
    SUBDIR templates
[...]
    GEN gitweb/gitweb.cgi
make: Entering directory '/build/git-2.42.0/contrib/subtree'
make -C ../../ GIT-VERSION-FILE
make[1]: Entering directory '/build/git-2.42.0'
make[1]: 'GIT-VERSION-FILE' is up to date.
make[1]: Leaving directory '/build/git-2.42.0'
[...]
buildPhase completed in 45 seconds
@nix { "action": "setPhase", "phase": "glibPreInstallPhase" }
Running phase: glibPreInstallPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Running phase: installPhase
install flags: -j8 SHELL=/nix/store/r9h133c9m8f6jnlsqzwf89zg9w0w78s8-bash-5.2-p15/bin/bash prefix=\$\{out\} SHELL_PATH=/nix/store/r9h133c9m8f6jnlsqzwf89zg9w0w78s8-bash-5.2-p15/bin/bash PERL_PATH=/nix/store/rk5xpm1vmkqzk90wabxpjdq10l016bnv->
install -d -m 755 '/nix/store/jz9dh0mmm8yfs6hka1kca5xi698ssha1-git-2.42.0/share/gitweb'
install -m 755 gitweb/gitweb.cgi '/nix/store/jz9dh0mmm8yfs6hka1kca5xi698ssha1-git-2.42.0/share/gitweb'
install -d -m 755 '/nix/store/jz9dh0mmm8yfs6hka1kca5xi698ssha1-git-2.42.0/share/gitweb/static'
[...]
make -C git-gui gitexecdir='/nix/store/jz9dh0mmm8yfs6hka1kca5xi698ssha1-git-2.42.0/libexec/git-core' install
make[1]: Entering directory '/build/git-2.42.0/git-gui'
  DEST /nix/store/jz9dh0mmm8yfs6hka1kca5xi698ssha1-git-2.42.0/libexec/git-core
    INSTALL 755 git-gui
[...]
    INSTALL 644 zh_cn.msg
make[1]: Leaving directory '/build/git-2.42.0/git-gui'
bindir=$(cd '/nix/store/jz9dh0mmm8yfs6hka1kca5xi698ssha1-git-2.42.0/bin' && pwd) && \
execdir=$(cd '/nix/store/jz9dh0mmm8yfs6hka1kca5xi698ssha1-git-2.42.0/libexec/git-core' && pwd) && \
destdir_from_execdir_SQ=$(echo 'libexec/git-core' | sed -e 's|[^/][^/]*|..|g') && \
{ test "$bindir/" = "$execdir/" || \
  for p in git scalar git-shell git-cvsserver; do \
        rm -f "$execdir/$p" && \
        test -n "" && \
        ln -s "$destdir_from_execdir_SQ/bin/$p" "$execdir/$p" || \
        { test -z "1" && \
          ln "$bindir/$p" "$execdir/$p" 2>/dev/null || \
          cp "$bindir/$p" "$execdir/$p" || exit; } \
  done; \
} && \
for p in git-receive-pack git-upload-archive git-upload-pack; do \
        rm -f "$bindir/$p" && \
        test -n "" &&install -m 644 gitweb/static/gitweb.js gitweb/static/gitweb.css gitweb/static/git-logo.png gitweb/static/git-favicon.png \
        '/nix/store/jz9dh0mmm8yfs6hka1kca5xi698ssha1-git-2.42.0/share/gitweb/static'
    SUBDIR git-gui
    SUBDIR gitk-git
    SUBDIR templates
install -d -m 755 '/nix/store/jz9dh0mmm8yfs6hka1kca5xi698ssha1-git-2.42.0/bin'
install -d -m 755 '/nix/store/jz9dh0mmm8yfs6hka1kca5xi698ssha1-git-2.42.0/libexec/git-core'
install   git-daemon git-http-backend git-imap-send git-sh-i18n--envsubst git-shell git-http-fetch git-http-push git-remote-http git-remote-https git-remote-ftp git-remote-ftps '/nix/store/jz9dh0mmm8yfs6hka1kca5xi698ssha1-git-2.42.0/libexe>
install git-difftool--helper git-filter-branch git-merge-octopus git-merge-one-file git-merge-resolve git-mergetool git-quiltimport git-request-pull git-submodule git-web--browse git-archimport git-cvsexportcommit git-cvsimport git-cvsserv>
install -m 644 git-mergetool--lib git-sh-i18n git-sh-setup '/nix/store/jz9dh0mmm8yfs6hka1kca5xi698ssha1-git-2.42.0/libexec/git-core'
install  git scalar git-receive-pack git-shell git-upload-archive git-upload-pack '/nix/store/jz9dh0mmm8yfs6hka1kca5xi698ssha1-git-2.42.0/bin'
install git-cvsserver '/nix/store/jz9dh0mmm8yfs6hka1kca5xi698ssha1-git-2.42.0/bin'
make -C templates DESTDIR='' install
make[1]: Entering directory '/build/git-2.42.0/templates'
install -d -m 755 '/nix/store/jz9dh0mmm8yfs6hka1kca5xi698ssha1-git-2.42.0/share/git-core/templates'
(cd blt && tar cf - .) | \
(cd '/nix/store/jz9dh0mmm8yfs6hka1kca5xi698ssha1-git-2.42.0/share/git-core/templates' && umask 022 && tar xof -)
make[1]: Leaving directory '/build/git-2.42.0/templates'
install -d -m 755 '/nix/store/jz9dh0mmm8yfs6hka1kca5xi698ssha1-git-2.42.0/libexec/git-core/mergetools'
install -m 644 mergetools/* '/nix/store/jz9dh0mmm8yfs6hka1kca5xi698ssha1-git-2.42.0/libexec/git-core/mergetools'
install -d -m 755 '/nix/store/jz9dh0mmm8yfs6hka1kca5xi698ssha1-git-2.42.0/share/locale'
(cd po/build/locale && tar cf - .) | \
(cd '/nix/store/jz9dh0mmm8yfs6hka1kca5xi698ssha1-git-2.42.0/share/locale' && umask 022 && tar xof -)
install -d -m 755 '/nix/store/jz9dh0mmm8yfs6hka1kca5xi698ssha1-git-2.42.0/lib/perl5/site_perl/5.38.2'
(cd perl/build/lib && tar cf - .) | \
(cd '/nix/store/jz9dh0mmm8yfs6hka1kca5xi698ssha1-git-2.42.0/lib/perl5/site_perl/5.38.2' && umask 022 && tar xof -)
make -C gitk-git install
make[1]: Entering directory '/build/git-2.42.0/gitk-git'
install -d -m 755 '/nix/store/jz9dh0mmm8yfs6hka1kca5xi698ssha1-git-2.42.0/bin'
install -m 755 gitk-wish '/nix/store/jz9dh0mmm8yfs6hka1kca5xi698ssha1-git-2.42.0/bin'/gitk
install -d -m 755 '/nix/store/jz9dh0mmm8yfs6hka1kca5xi698ssha1-git-2.42.0/share/gitk/lib/msgs'
install -m 644 po/bg.msg '/nix/store/jz9dh0mmm8yfs6hka1kca5xi698ssha1-git-2.42.0/share/gitk/lib/msgs' &&  install -m 644 po/ca.msg '/nix/store/jz9dh0mmm8yfs6hka1kca5xi698ssha1-git-2.42.0/share/gitk/lib/msgs' &&  install -m 644 po/de.msg '/>
make[1]: Leaving directory '/build/git-2.42.0/gitk-git' \
        ln -s "git" "$bindir/$p" || \
        { test -z "1" && \
          ln "$bindir/git" "$bindir/$p" 2>/dev/null || \
          ln -s "git" "$bindir/$p" 2>/dev/null || \
          cp "$bindir/git" "$bindir/$p" || exit; }; \
done && \
for p in git-add git-am git-annotate git-apply git-archive git-bisect git-blame git-branch git-bugreport git-bundle git-cat-file git-check-attr git-check-ignore git-check-mailmap git-check-ref-format git-checkout--worker git-checkout-index>
        rm -f "$execdir/$p" && \
        if test -z ""; \
        then \
                test -n "" && \
                ln -s "$destdir_from_execdir_SQ/bin/git" "$execdir/$p" || \
                { test -z "1" && \
                  ln "$execdir/git" "$execdir/$p" 2>/dev/null || \
                  ln -s "git" "$execdir/$p" 2>/dev/null || \
                  cp "$execdir/git" "$execdir/$p" || exit; }; \
        fi \
done && \
remote_curl_aliases="git-remote-https git-remote-ftp git-remote-ftps" && \
for p in $remote_curl_aliases; do \
        rm -f "$execdir/$p" && \
        test -n "" && \
        ln -s "git-remote-http" "$execdir/$p" || \
        { test -z "1" && \
          ln "$execdir/git-remote-http" "$execdir/$p" 2>/dev/null || \
          ln -s "git-remote-http" "$execdir/$p" 2>/dev/null || \
          cp "$execdir/git-remote-http" "$execdir/$p" || exit; } \
done
make: Entering directory '/build/git-2.42.0/contrib/subtree'
make -C ../../ GIT-VERSION-FILE
make[1]: Entering directory '/build/git-2.42.0'
make[1]: 'GIT-VERSION-FILE' is up to date.
make[1]: Leaving directory '/build/git-2.42.0'
install -d -m 755 /usr/local/libexec/git-core
install: cannot create directory '/usr': Permission denied
make: *** [Makefile:69: install] Error 1
make: Leaving directory '/build/git-2.42.0/contrib/subtree'
/nix/store/10i1kjjq5szjn1gp6418x8bc1hswqc90-stdenv-linux/setup: line 131: pop_var_context: head of shell_variables not a function context
```
### Notify maintainers

@primeos
@wmertens
@globin
@kashw2
### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[root@cyan:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.81-hardened1, NixOS, 23.11 (Tapir), 23.11.20240326.4473351`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/300212
