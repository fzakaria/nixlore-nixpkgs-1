From: "skeuchel" <skeuchel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: Revert "disable documentation on risc-v"
Date: Sat, 24 Feb 2024 15:27:50 +0000
Message-ID: <289967.c1962401456@nixpkgs.nixlore.dev>
In-Reply-To: <289967@nixpkgs.nixlore.dev>
References: <289967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289967#issuecomment-1962401456
X-GitHub-Login: skeuchel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that it builds natively on riscv64-linux.

Build log of nix build github:NixOS/nixpkgs/e9e2111b284ac8a212efbe79e7c3c4ef3abb3d40#nix
```
got build log for '/nix/store/mcwcxlw5s08fn6xm4sxxcgbwpxa5xibz-nix-2.18.1' from 'daemon'
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: unpackPhase
unpacking source archive /nix/store/5cqc86xaqnq91wklvzqday1p832a8c0w-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: patchPhase
applying patch /nix/store/mfawrnyijkfai7dq8ar6ahbgqd0gqh1g-fix-missing-librapidcheck.patch
patching file src/libexpr/tests/local.mk
Hunk #1 succeeded at 16 (offset -4 lines).
patching script interpreter paths in tests
tests/install-darwin.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/azz7045w16k4cw5nmw0qddwfj3gl8vz0-bash-5.2p26/bin/sh"
tests/ca/post-hook.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/azz7045w16k4cw5nmw0qddwfj3gl8vz0-bash-5.2p26/bin/bash"
tests/ca/nix-run.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/azz7045w16k4cw5nmw0qddwfj3gl8vz0-bash-5.2p26/bin/bash"
tests/ca/selfref-gc.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/azz7045w16k4cw5nmw0qddwfj3gl8vz0-bash-5.2p26/bin/bash"
tests/ca/nix-shell.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/azz7045w16k4cw5nmw0qddwfj3gl8vz0-bash-5.2p26/bin/bash"
tests/ca/build-with-garbage-path.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/azz7045w16k4cw5nmw0qddwfj3gl8vz0-bash-5.2p26/bin/bash"
tests/ca/recursive.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/azz7045w16k4cw5nmw0qddwfj3gl8vz0-bash-5.2p26/bin/bash"
tests/ca/gc.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/azz7045w16k4cw5nmw0qddwfj3gl8vz0-bash-5.2p26/bin/bash"
tests/ca/concurrent-builds.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/azz7045w16k4cw5nmw0qddwfj3gl8vz0-bash-5.2p26/bin/bash"
tests/ca/nix-copy.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/azz7045w16k4cw5nmw0qddwfj3gl8vz0-bash-5.2p26/bin/bash"
tests/nix-daemon-untrusting.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/azz7045w16k4cw5nmw0qddwfj3gl8vz0-bash-5.2p26/bin/sh"
tests/push-to-store-old.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/azz7045w16k4cw5nmw0qddwfj3gl8vz0-bash-5.2p26/bin/sh"
tests/push-to-store.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/azz7045w16k4cw5nmw0qddwfj3gl8vz0-bash-5.2p26/bin/sh"
@nix { "action": "setPhase", "phase": "autoreconfPhase" }
Running phase: autoreconfPhase
autoreconf: export WARNINGS=
autoreconf: Entering directory '.'
autoreconf: configure.ac: not using Gettext
autoreconf: running: aclocal --force 
autoreconf: configure.ac: tracing
autoreconf: configure.ac: not using Libtool
autoreconf: configure.ac: not using Intltool
autoreconf: configure.ac: not using Gtkdoc
autoreconf: running: /nix/store/hbcm4wmpj8383y62xd18nqgnpr4wyj1r-autoconf-2.72/bin/autoconf --force
configure.ac:1: warning: AC_INIT: not a literal: "m4_esyscmd(bash -c "echo -n $(cat ./.version)$VERSION_SUFFIX")"
autoreconf: running: /nix/store/hbcm4wmpj8383y62xd18nqgnpr4wyj1r-autoconf-2.72/bin/autoheader --force
autoreconf: configure.ac: not using Automake
autoreconf: 'config/config.sub' is updated
autoreconf: 'config/config.guess' is updated
autoreconf: Leaving directory '.'
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
Updating Autotools / GNU config script to a newer upstream version: ./config/config.sub
Updating Autotools / GNU config script to a newer upstream version: ./config/config.guess
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: configurePhase
patching script interpreter paths in ./configure
./configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/azz7045w16k4cw5nmw0qddwfj3gl8vz0-bash-5.2p26/bin/sh"
configure flags: --prefix=/nix/store/mcwcxlw5s08fn6xm4sxxcgbwpxa5xibz-nix-2.18.1 --bindir=/nix/store/mcwcxlw5s08fn6xm4sxxcgbwpxa5xibz-nix-2.18.1/bin --sbindir=/nix/store/mcwcxlw5s08fn6xm4sxxcgbwpxa5xibz-nix-2.18.1/sbin --includedir=/nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include --oldincludedir=/nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include --mandir=/nix/store/5cfvdy1iq1816mqn15j2xdid45yx5m0p-nix-2.18.1-man/share/man --infodir=/nix/store/mcwcxlw5s08fn6xm4sxxcgbwpxa5xibz-nix-2.18.1/share/info --docdir=/nix/store/nyaf31nmxv3g0p266c97ny2r2jg505ll-nix-2.18.1-doc/share/doc/nix --libdir=/nix/store/mcwcxlw5s08fn6xm4sxxcgbwpxa5xibz-nix-2.18.1/lib --libexecdir=/nix/store/mcwcxlw5s08fn6xm4sxxcgbwpxa5xibz-nix-2.18.1/libexec --localedir=/nix/store/mcwcxlw5s08fn6xm4sxxcgbwpxa5xibz-nix-2.18.1/share/locale --with-store-dir=/nix/store --localstatedir=/nix/var --sysconfdir=/etc --enable-gc --with-sandbox-shell=/nix/store/53wvxsi72j2736xzipk4x7jywyc10mpn-busybox-1.36.1/bin/busybox --enable-lto
checking for a sed that does not truncate output... /nix/store/0byv602cjmmjbld85vrky9pypfwxz0sa-gnused-4.9/bin/sed
checking build system type... riscv64-unknown-linux-gnu
checking host system type... riscv64-unknown-linux-gnu
checking for the canonical Nix system name... riscv64-linux
checking for gcc... gcc
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables... 
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether the compiler supports GNU C... yes
checking whether gcc accepts -g... yes
checking for gcc option to enable C11 features... none needed
checking whether the compiler supports GNU C++... yes
checking whether g++ accepts -g... yes
checking for g++ option to enable C++11 features... none needed
checking how to run the C preprocessor... gcc -E
checking for ar... ar
checking for gcc option to enable large file support... none needed
checking for dirent.h that defines DIR... yes
checking for library containing opendir... none required
checking for struct dirent.d_type... yes
checking for pubsetbuf... yes
checking for statvfs... yes
checking for pipe2... yes
checking for lutimes... yes
checking whether it is possible to create a link to a symlink... yes
checking for stdio.h... yes
checking for stdlib.h... yes
checking for string.h... yes
checking for inttypes.h... yes
checking for stdint.h... yes
checking for strings.h... yes
checking for sys/stat.h... yes
checking for sys/types.h... yes
checking for unistd.h... yes
checking for locale... yes
checking for bash... /nix/store/azz7045w16k4cw5nmw0qddwfj3gl8vz0-bash-5.2p26/bin/bash
checking for flex... /nix/store/7isjva99fz2k6mp4rk689iw8wfrkx9js-flex-2.6.4/bin/flex
checking for bison... /nix/store/pasi4xlvy7klyd10pgvgv997g5kr948s-bison-3.8.2/bin/bison
checking for dot... no
checking for lsof... lsof
checking for jq... /nix/store/kiav5a4im5zwx47x0zacja9pys1n711g-jq-1.7.1-bin/bin/jq
checking for boostlib >= 1.66 (106600)... yes
checking whether -latomic is needed... no
checking pkg-config is at least version 0.9.0... yes
checking for libcrypto >= 1.1.1... yes
checking for libarchive >= 3.1.2... yes
checking for sqlite3 >= 3.6.19... yes
checking for libcurl... yes
checking for libeditline... yes
checking for libsodium... yes
checking for libbrotlienc libbrotlidec... yes
checking for libseccomp... yes
checking for aws/s3/S3Client.h... yes
checking for bdw-gc... yes
checking for gtest_main... yes
checking for rapidcheck/gtest.h... yes
checking for nlohmann_json >= 3.9... yes
checking for lowdown >= 0.9.0... yes
checking for setresuid... yes
checking for setreuid... yes
checking for lchown... yes
checking for strsignal... yes
checking for posix_fallocate... yes
checking for sysconf... yes
checking whether sandbox-shell has the standalone feature... disabled
configure: creating ./config.status
config.status: creating config.h
configurePhase completed in 59 seconds
@nix { "action": "setPhase", "phase": "buildPhase" }
Running phase: buildPhase
build flags: -j24 SHELL=/nix/store/azz7045w16k4cw5nmw0qddwfj3gl8vz0-bash-5.2p26/bin/bash --jobserver-style=pipe profiledir=\$\(out\)/etc/profile.d
  GEN    Makefile.config
  GEN    src/libexpr/parser-tab.cc
  GEN    src/libexpr/parser-tab.hh
  GEN    src/libexpr/lexer-tab.cc
  GEN    src/libexpr/lexer-tab.hh
  GEN    src/nix-channel/unpack-channel.nix.gen.hh
  GEN    src/nix-env/buildenv.nix.gen.hh
src/libexpr/lexer.l:314: warning, -s option given but default rule can be matched
src/libexpr/lexer.l:314: warning, -s option given but default rule can be matched
  GEN    src/nix/get-env.sh.gen.hh
  GEN    doc/manual/generate-manpage.nix.gen.hh
  GEN    doc/manual/utils.nix.gen.hh
  GEN    src/libexpr/flake/call-flake.nix.gen.hh
  GEN    src/libexpr/imported-drv-to-derivation.nix.gen.hh
  GEN    src/libexpr/primops/derivation.nix.gen.hh
  GEN    src/libexpr/fetchurl.nix.gen.hh
  CXX    src/libutil/archive.o
  CXX    src/libutil/args.o
  CXX    src/libutil/canon-path.o
  CXX    src/libutil/cgroup.o
  CXX    src/libutil/compression.o
  CXX    src/libutil/compute-levels.o
  CXX    src/libutil/config.o
  CXX    src/libutil/error.o
  CXX    src/libutil/experimental-features.o
  CXX    src/libutil/filesystem.o
  CXX    src/libutil/git.o
  CXX    src/libutil/hash.o
  CXX    src/libutil/hilite.o
  CXX    src/libutil/json-utils.o
  CXX    src/libutil/logging.o
  CXX    src/libutil/namespaces.o
  CXX    src/libutil/references.o
  CXX    src/libutil/serialise.o
  CXX    src/libutil/suggestions.o
  CXX    src/libutil/tarfile.o
  CXX    src/libutil/thread-pool.o
  CXX    src/libutil/url.o
  CXX    src/libutil/util.o
  CXX    src/libutil/xml-writer.o
  CXX    src/libstore/binary-cache-store.o
  CXX    src/libstore/build/derivation-goal.o
  CXX    src/libstore/build/drv-output-substitution-goal.o
  CXX    src/libstore/build/entry-points.o
  CXX    src/libstore/build/goal.o
  CXX    src/libstore/build/hook-instance.o
  CXX    src/libstore/build/local-derivation-goal.o
  CXX    src/libstore/build/personality.o
  CXX    src/libstore/build/substitution-goal.o
  CXX    src/libstore/build/worker.o
  CXX    src/libstore/builtins/buildenv.o
  CXX    src/libstore/builtins/fetchurl.o
  CXX    src/libstore/builtins/unpack-channel.o
  CXX    src/libstore/content-address.o
  CXX    src/libstore/crypto.o
  CXX    src/libstore/daemon.o
  CXX    src/libstore/derivations.o
  CXX    src/libstore/derived-path-map.o
  CXX    src/libstore/derived-path.o
  CXX    src/libstore/downstream-placeholder.o
  CXX    src/libstore/dummy-store.o
  CXX    src/libstore/export-import.o
  CXX    src/libstore/filetransfer.o
  CXX    src/libstore/gc.o
  CXX    src/libstore/globals.o
  CXX    src/libstore/http-binary-cache-store.o
  CXX    src/libstore/legacy-ssh-store.o
  CXX    src/libstore/local-binary-cache-store.o
  CXX    src/libstore/local-fs-store.o
  GEN    src/libstore/schema.sql.gen.hh
  GEN    src/libstore/ca-specific-schema.sql.gen.hh
  CXX    src/libstore/lock.o
  CXX    src/libstore/log-store.o
  CXX    src/libstore/machines.o
  CXX    src/libstore/make-content-addressed.o
  CXX    src/libstore/misc.o
  CXX    src/libstore/names.o
  CXX    src/libstore/nar-accessor.o
  CXX    src/libstore/nar-info-disk-cache.o
  CXX    src/libstore/nar-info.o
  CXX    src/libstore/optimise-store.o
  CXX    src/libstore/outputs-spec.o
  CXX    src/libstore/parsed-derivations.o
  CXX    src/libstore/path-info.o
  CXX    src/libstore/path-references.o
  CXX    src/libstore/path-with-outputs.o
  CXX    src/libstore/path.o
  CXX    src/libstore/pathlocks.o
  CXX    src/libstore/profiles.o
  CXX    src/libstore/realisation.o
  CXX    src/libstore/remote-fs-accessor.o
  CXX    src/libstore/remote-store.o
  CXX    src/libstore/s3-binary-cache-store.o
  CXX    src/libstore/sqlite.o
  CXX    src/libstore/ssh-store.o
  CXX    src/libstore/ssh.o
  CXX    src/libstore/store-api.o
  CXX    src/libstore/uds-remote-store.o
  CXX    src/libstore/worker-protocol.o
  CXX    src/libfetchers/attrs.o
  CXX    src/libfetchers/cache.o
  CXX    src/libfetchers/fetch-settings.o
  CXX    src/libfetchers/fetchers.o
  CXX    src/libfetchers/git.o
  CXX    src/libfetchers/github.o
[01m[Ksrc/libstore/profiles.cc:[m[K In function '[01m[Kvoid nix::[01;32m[KdeleteGenerationsGreaterThan[m[K(const Path&, GenerationNumber, bool)[m[K':
[01m[Ksrc/libstore/profiles.cc:186:50:[m[K [01;35m[Kwarning: [m[Kcomparison of integer expressions of different signedness: '[01m[Kint[m[K' and '[01m[Knix::GenerationNumber[m[K' {aka '[01m[Klong unsigned int[m[K'} [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wsign-compare-Wsign-compare]8;;[m[K]
  186 |     for (auto keep = 0; i != gens.rend() && [01;35m[Kkeep < max[m[K; ++i, ++keep);
      |                                             [01;35m[K~~~~~^~~~~[m[K
  CXX    src/libfetchers/indirect.o
  CXX    src/libfetchers/input-accessor.o
  CXX    src/libfetchers/mercurial.o
  CXX    src/libfetchers/path.o
  CXX    src/libfetchers/registry.o
  CXX    src/libfetchers/tarball.o
  CXX    src/libmain/common-args.o
  CXX    src/libmain/loggers.o
  CXX    src/libmain/progress-bar.o
  CXX    src/libmain/shared.o
  CXX    src/libmain/stack.o
  CXX    src/libcmd/built-path.o
  CXX    src/libcmd/command-installable-value.o
  CXX    src/libcmd/command.o
  CXX    src/libcmd/common-eval-args.o
  CXX    src/libcmd/editor-for.o
  CXX    src/libcmd/installable-attr-path.o
  CXX    src/libcmd/installable-derived-path.o
  CXX    src/libcmd/installable-flake.o
  CXX    src/libcmd/installable-value.o
  CXX    src/libcmd/installables.o
  CXX    src/libcmd/legacy.o
  CXX    src/libcmd/markdown.o
  CXX    src/libcmd/repl.o
  MKDIR  /nix/store/mcwcxlw5s08fn6xm4sxxcgbwpxa5xibz-nix-2.18.1/bin/
  LD     src/libutil/libnixutil.so
  CXX    src/libutil/tests/canon-path.o
  CXX    src/libutil/tests/chunked-vector.o
  CXX    src/libutil/tests/closure.o
  CXX    src/libutil/tests/compression.o
  CXX    src/libutil/tests/config.o
  CXX    src/libutil/tests/git.o
  CXX    src/libutil/tests/hash.o
  CXX    src/libutil/tests/hilite.o
  CXX    src/libutil/tests/logging.o
  CXX    src/libutil/tests/lru-cache.o
  CXX    src/libutil/tests/pool.o
  CXX    src/libutil/tests/references.o
  CXX    src/libutil/tests/suggestions.o
  CXX    src/libutil/tests/tests.o
  CXX    src/libutil/tests/url.o
  CXX    src/libutil/tests/xml-writer.o
  CXX    src/libstore/tests/derivation.o
  CXX    src/libstore/tests/derived-path.o
  CXX    src/libstore/tests/downstream-placeholder.o
  CXX    src/libstore/tests/machines.o
  CXX    src/libstore/tests/nar-info-disk-cache.o
  CXX    src/libstore/tests/outputs-spec.o
  CXX    src/libstore/tests/path.o
  CXX    src/libstore/tests/references.o
  CXX    src/libexpr/tests/derived-path.o
  CXX    src/libexpr/tests/error_traces.o
  CXX    src/libexpr/tests/flakeref.o
  CXX    src/libexpr/tests/json.o
  CXX    src/libexpr/tests/primops.o
  CXX    src/libexpr/tests/search-path.o
  CXX    src/libexpr/tests/trivial.o
  CXX    src/libexpr/tests/value/context.o
  CXX    src/libexpr/tests/value/print.o
  CXX    tests/test-libstoreconsumer/main.o
  GEN    scripts/nix-profile.sh
  GEN    doc/manual/nix-env.1
  GEN    doc/manual/nix-store.1
  GEN    doc/manual/nix-build.1
  GEN    doc/manual/nix-shell.1
  GEN    doc/manual/nix-instantiate.1
  GEN    doc/manual/nix-collect-garbage.1
  GEN    doc/manual/nix-prefetch-url.1
  GEN    doc/manual/nix-channel.1
  GEN    doc/manual/nix-hash.1
  GEN    doc/manual/nix-copy-closure.1
  GEN    doc/manual/nix-daemon.8
  GEN    doc/manual/nix-profiles.5
  GEN    doc/manual/nix-env-delete-generations.1
  GEN    doc/manual/nix-env-install.1
  GEN    doc/manual/nix-env-list-generations.1
  GEN    doc/manual/nix-env-query.1
  GEN    doc/manual/nix-env-set-flag.1
  GEN    doc/manual/nix-env-rollback.1
  GEN    doc/manual/nix-env-set.1
  GEN    doc/manual/nix-env-switch-generation.1
  GEN    doc/manual/nix-env-switch-profile.1
  GEN    doc/manual/nix-env-uninstall.1
  GEN    doc/manual/nix-store-add-fixed.1
  GEN    doc/manual/nix-env-upgrade.1
  GEN    doc/manual/nix-store-add.1
  GEN    doc/manual/nix-store-delete.1
  GEN    doc/manual/nix-store-dump-db.1
  GEN    doc/manual/nix-store-dump.1
  GEN    doc/manual/nix-store-export.1
  GEN    doc/manual/nix-store-gc.1
  GEN    doc/manual/nix-store-generate-binary-cache-key.1
  GEN    doc/manual/nix-store-import.1
  GEN    doc/manual/nix-store-load-db.1
  GEN    doc/manual/nix-store-optimise.1
  GEN    doc/manual/nix-store-print-env.1
  GEN    doc/manual/nix-store-query.1
  GEN    doc/manual/nix-store-read-log.1
  GEN    doc/manual/nix-store-repair-path.1
  GEN    doc/manual/nix-store-realise.1
  GEN    doc/manual/nix-store-restore.1
  GEN    doc/manual/nix-store-verify-path.1
  GEN    doc/manual/nix-store-serve.1
  CXX    src/build-remote/build-remote.o
  CXX    src/nix-build/nix-build.o
  GEN    doc/manual/nix-store-verify.1
  CXX    src/nix-channel/nix-channel.o
  CXX    src/nix-collect-garbage/nix-collect-garbage.o
  CXX    src/nix-copy-closure/nix-copy-closure.o
  CXX    src/nix-env/nix-env.o
  CXX    src/nix-env/user-env.o
  CXX    src/nix-instantiate/nix-instantiate.o
  CXX    src/nix-store/dotgraph.o
  CXX    src/nix-store/graphml.o
  CXX    src/nix-store/nix-store.o
  CXX    src/nix/add-to-store.o
  CXX    src/nix/app.o
  CXX    src/nix/build.o
  CXX    src/nix/bundle.o
  CXX    src/nix/cat.o
  CXX    src/nix/copy.o
  CXX    src/nix/daemon.o
  CXX    src/nix/derivation-add.o
  CXX    src/nix/derivation-show.o
  CXX    src/nix/derivation.o
  CXX    src/nix/develop.o
  CXX    src/nix/diff-closures.o
  CXX    src/nix/doctor.o
  CXX    src/nix/dump-path.o
  CXX    src/nix/edit.o
  CXX    src/nix/eval.o
  CXX    src/nix/flake.o
  CXX    src/nix/fmt.o
  CXX    src/nix/hash.o
  CXX    src/nix/log.o
  CXX    src/nix/ls.o
  CXX    src/nix/main.o
  CXX    src/nix/make-content-addressed.o
  CXX    src/nix/nar.o
  CXX    src/nix/optimise-store.o
  CXX    src/nix/path-from-hash-part.o
  CXX    src/nix/path-info.o
  CXX    src/nix/ping-store.o
  CXX    src/nix/prefetch.o
  GEN    src/nix/doc/files/profiles.md.gen.hh
  CXX    src/nix/realisation.o
  CXX    src/nix/registry.o
  CXX    src/nix/repl.o
  CXX    src/nix/run.o
  CXX    src/nix/search.o
  CXX    src/nix/show-config.o
  CXX    src/nix/sigs.o
  CXX    src/nix/store-copy-log.o
  CXX    src/nix/store-delete.o
  CXX    src/nix/store-gc.o
  CXX    src/nix/store-repair.o
  CXX    src/nix/store.o
  CXX    src/nix/upgrade-nix.o
  CXX    src/nix/verify.o
  CXX    src/nix/why-depends.o
  CXX    src/libexpr/attr-path.o
  CXX    src/libexpr/attr-set.o
  CXX    src/libexpr/eval-cache.o
  CXX    src/libexpr/eval-settings.o
  CXX    src/libexpr/eval.o
  CXX    src/libexpr/flake/config.o
  CXX    src/libexpr/flake/flake.o
  CXX    src/libexpr/flake/flakeref.o
  CXX    src/libexpr/flake/lockfile.o
  CXX    src/libexpr/function-trace.o
  CXX    src/libexpr/get-drvs.o
  CXX    src/libexpr/json-to-value.o
  CXX    src/libexpr/lexer-tab.o
  CXX    src/libexpr/nixexpr.o
  CXX    src/libexpr/parser-tab.o
  CXX    src/libexpr/paths.o
  CXX    src/libexpr/primops.o
  CXX    src/libexpr/primops/context.o
  CXX    src/libexpr/primops/fetchClosure.o
  CXX    src/libexpr/primops/fetchMercurial.o
  CXX    src/libexpr/primops/fetchTree.o
  CXX    src/libexpr/primops/fromTOML.o
  CXX    src/libexpr/print.o
  CXX    src/libexpr/search-path.o
  CXX    src/libexpr/value-to-json.o
  CXX    src/libexpr/value-to-xml.o
  CXX    src/libexpr/value/context.o
  LD     /nix/store/mcwcxlw5s08fn6xm4sxxcgbwpxa5xibz-nix-2.18.1/lib/libnixutil.so
  CXX    src/libstore/local-store.o
  LD     src/libutil/tests/libnixutil-tests
  LD     src/libutil/tests/libnixutil-tests.so
  CXX    src/nix/profile.o
  LD     /nix/store/mcwcxlw5s08fn6xm4sxxcgbwpxa5xibz-nix-2.18.1/lib/libnixstore.so
  LD     src/libstore/libnixstore.so
  LD     /nix/store/mcwcxlw5s08fn6xm4sxxcgbwpxa5xibz-nix-2.18.1/lib/libnixfetchers.so
  LD     /nix/store/mcwcxlw5s08fn6xm4sxxcgbwpxa5xibz-nix-2.18.1/lib/libnixmain.so
  LD     src/libfetchers/libnixfetchers.so
  LD     src/libmain/libnixmain.so
  LD     src/libstore/tests/libnixstore-tests.so
  LD     tests/test-libstoreconsumer/test-libstoreconsumer
  LD     /nix/store/mcwcxlw5s08fn6xm4sxxcgbwpxa5xibz-nix-2.18.1/lib/libnixexpr.so
  LD     src/libexpr/libnixexpr.so
  LD     src/libstore/tests/libnixstore-tests
  LD     /nix/store/mcwcxlw5s08fn6xm4sxxcgbwpxa5xibz-nix-2.18.1/lib/libnixcmd.so
  LD     src/libcmd/libnixcmd.so
  LD     src/libexpr/tests/libnixexpr-tests
  LD     /nix/store/mcwcxlw5s08fn6xm4sxxcgbwpxa5xibz-nix-2.18.1/bin/nix
In function '[01m[Kcopy[m[K',
    inlined from '[01m[K__ct [m[K' at [01m[K/nix/store/KZHCIHB1Y55ILIS63A4YJCALRRNASLSF-gcc-13.2.0/include/c++/13.2.0/bits/basic_string.h:672:23[m[K,
    inlined from '[01m[Koperator+[m[K' at [01m[K/nix/store/KZHCIHB1Y55ILIS63A4YJCALRRNASLSF-gcc-13.2.0/include/c++/13.2.0/bits/basic_string.h:3678:43[m[K,
    inlined from '[01m[KdaemonLoop[m[K' at [01m[Ksrc/nix/daemon.cc:340:13[m[K:
[01m[K/nix/store/KZHCIHB1Y55ILIS63A4YJCALRRNASLSF-gcc-13.2.0/include/c++/13.2.0/bits/char_traits.h:445:49:[m[K [01;35m[Kwarning: [m[K'[01m[K__builtin_memcpy[m[K' writing 53 bytes into a region of size 16 overflows the destination [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wstringop-overflow=-Wstringop-overflow=]8;;[m[K]
[01m[Ksrc/nix/daemon.cc:[m[K In function '[01m[KdaemonLoop[m[K':
[01m[Ksrc/nix/daemon.cc:340:13:[m[K [01;36m[Knote: [m[Kat offset 16 into destination object '[01m[K<anonymous>[m[K' of size 32
  340 |             printInfo((std::string) "accepted connection from pid %1%, user %2%" + (trusted ? " (trusted)" : ""),
      |             [01;36m[K^[m[K
  LD     src/nix/nix
In function '[01m[Kcopy[m[K',
    inlined from '[01m[K__ct [m[K' at [01m[K/nix/store/KZHCIHB1Y55ILIS63A4YJCALRRNASLSF-gcc-13.2.0/include/c++/13.2.0/bits/basic_string.h:672:23[m[K,
    inlined from '[01m[Koperator+[m[K' at [01m[K/nix/store/KZHCIHB1Y55ILIS63A4YJCALRRNASLSF-gcc-13.2.0/include/c++/13.2.0/bits/basic_string.h:3678:43[m[K,
    inlined from '[01m[KdaemonLoop[m[K' at [01m[Ksrc/nix/daemon.cc:340:13[m[K:
[01m[K/nix/store/KZHCIHB1Y55ILIS63A4YJCALRRNASLSF-gcc-13.2.0/include/c++/13.2.0/bits/char_traits.h:445:49:[m[K [01;35m[Kwarning: [m[K'[01m[K__builtin_memcpy[m[K' writing 53 bytes into a region of size 16 overflows the destination [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wstringop-overflow=-Wstringop-overflow=]8;;[m[K]
[01m[Ksrc/nix/daemon.cc:[m[K In function '[01m[KdaemonLoop[m[K':
[01m[Ksrc/nix/daemon.cc:340:13:[m[K [01;36m[Knote: [m[Kat offset 16 into destination object '[01m[K<anonymous>[m[K' of size 32
  340 |             printInfo((std::string) "accepted connection from pid %1%, user %2%" + (trusted ? " (trusted)" : ""),
      |             [01;36m[K^[m[K
  GEN    doc/manual/nix.json
  GEN    doc/manual/conf-file.json
  GEN    doc/manual/xp-features.json
warning: you don't have Internet access; disabling some network-dependent features
  GEN    doc/manual/src/command-ref/experimental-features-shortlist.md
  GEN    doc/manual/src/command-ref/new-cli
warning: you don't have Internet access; disabling some network-dependent features
warning: you don't have Internet access; disabling some network-dependent features
  GEN    doc/manual/src/command-ref/conf-file.md
warning: you don't have Internet access; disabling some network-dependent features
  GEN    doc/manual/nix.conf.5
  GEN    doc/manual/generated/man1/nix3-manpages
rm src/nix/doc/files/profiles.md
buildPhase completed in 11 minutes 42 seconds
@nix { "action": "setPhase", "phase": "installPhase" }
Running phase: installPhase
install flags: -j24 SHELL=/nix/store/azz7045w16k4cw5nmw0qddwfj3gl8vz0-bash-5.2p26/bin/bash --jobserver-style=pipe profiledir=\$\(out\)/etc/profile.d pkgconfigdir=/nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/lib/pkgconfig m4datadir=/nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/share/aclocal aclocaldir=/nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/share/aclocal sysconfdir=\$\(out\)/etc install
  MKDIR  /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/
  GEN    src/libstore/nix-store.pc
  MKDIR  /nix/store/mcwcxlw5s08fn6xm4sxxcgbwpxa5xibz-nix-2.18.1/lib/pkgconfig/
  MKDIR  /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/builtins/
  MKDIR  /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/build/
  GEN    src/libmain/nix-main.pc
  GEN    src/libexpr/nix-expr.pc
  MKDIR  /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/value/
  MKDIR  /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/flake/
  GEN    src/libcmd/nix-cmd.pc
  INST   /nix/store/mcwcxlw5s08fn6xm4sxxcgbwpxa5xibz-nix-2.18.1/bin/nix-build
  INST   /nix/store/mcwcxlw5s08fn6xm4sxxcgbwpxa5xibz-nix-2.18.1/bin/nix-channel
  INST   /nix/store/mcwcxlw5s08fn6xm4sxxcgbwpxa5xibz-nix-2.18.1/bin/nix-collect-garbage
  INST   /nix/store/mcwcxlw5s08fn6xm4sxxcgbwpxa5xibz-nix-2.18.1/bin/nix-copy-closure
  INST   /nix/store/mcwcxlw5s08fn6xm4sxxcgbwpxa5xibz-nix-2.18.1/bin/nix-daemon
  INST   /nix/store/mcwcxlw5s08fn6xm4sxxcgbwpxa5xibz-nix-2.18.1/bin/nix-env
  INST   /nix/store/mcwcxlw5s08fn6xm4sxxcgbwpxa5xibz-nix-2.18.1/bin/nix-hash
  INST   /nix/store/mcwcxlw5s08fn6xm4sxxcgbwpxa5xibz-nix-2.18.1/bin/nix-instantiate
  INST   /nix/store/mcwcxlw5s08fn6xm4sxxcgbwpxa5xibz-nix-2.18.1/bin/nix-prefetch-url
  INST   /nix/store/mcwcxlw5s08fn6xm4sxxcgbwpxa5xibz-nix-2.18.1/bin/nix-shell
  INST   /nix/store/mcwcxlw5s08fn6xm4sxxcgbwpxa5xibz-nix-2.18.1/bin/nix-store
  MKDIR  /nix/store/mcwcxlw5s08fn6xm4sxxcgbwpxa5xibz-nix-2.18.1/libexec/nix/
  MKDIR  /nix/store/mcwcxlw5s08fn6xm4sxxcgbwpxa5xibz-nix-2.18.1/etc/profile.d/
  GEN    scripts/nix-profile.fish
  GEN    scripts/nix-profile-daemon.sh
  GEN    scripts/nix-profile-daemon.fish
  MKDIR  /nix/store/mcwcxlw5s08fn6xm4sxxcgbwpxa5xibz-nix-2.18.1/share/bash-completion/completions/
  MKDIR  /nix/store/mcwcxlw5s08fn6xm4sxxcgbwpxa5xibz-nix-2.18.1/share/fish/vendor_completions.d/
  MKDIR  /nix/store/mcwcxlw5s08fn6xm4sxxcgbwpxa5xibz-nix-2.18.1/share/zsh/site-functions/
  GEN    misc/systemd/nix-daemon.socket
  MKDIR  /nix/store/mcwcxlw5s08fn6xm4sxxcgbwpxa5xibz-nix-2.18.1/lib/systemd/system/
  GEN    misc/systemd/nix-daemon.service
  GEN    misc/systemd/nix-daemon.conf
  MKDIR  /nix/store/mcwcxlw5s08fn6xm4sxxcgbwpxa5xibz-nix-2.18.1/lib/tmpfiles.d/
  GEN    misc/upstart/nix-daemon.conf
  MKDIR  /nix/store/mcwcxlw5s08fn6xm4sxxcgbwpxa5xibz-nix-2.18.1/etc/init/
  GEN    doc/manual/language.json
  MKDIR  /nix/store/5cfvdy1iq1816mqn15j2xdid45yx5m0p-nix-2.18.1-man/share/man/man1/
  GEN    doc/manual/src/contributing/experimental-feature-descriptions.md
  MKDIR  /nix/store/5cfvdy1iq1816mqn15j2xdid45yx5m0p-nix-2.18.1-man/share/man/man5/
  MKDIR  /nix/store/5cfvdy1iq1816mqn15j2xdid45yx5m0p-nix-2.18.1-man/share/man/man8/
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/config.h
  INST   /nix/store/5cfvdy1iq1816mqn15j2xdid45yx5m0p-nix-2.18.1-man/share/man/man1/nix3-manpages
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/built-path.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/command-installable-value.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/command.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/common-eval-args.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/editor-for.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/installable-attr-path.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/installable-derived-path.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/installable-flake.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/installable-value.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/installables.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/legacy.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/markdown.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/repl.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/attr-path.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/attr-set.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/eval-cache.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/eval-inline.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/eval-settings.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/eval.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/fetchurl.nix.gen.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/function-trace.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/get-drvs.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/imported-drv-to-derivation.nix.gen.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/json-to-value.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/lexer-tab.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/nixexpr.hh
warning: you don't have Internet access; disabling some network-dependent features
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/parser-tab.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/primops.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/print.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/search-path.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/symbol-table.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/value-to-json.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/value-to-xml.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/value.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/attrs.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/cache.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/fetch-settings.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/fetchers.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/input-accessor.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/registry.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/common-args.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/loggers.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/progress-bar.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/shared.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/binary-cache-store.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/build-result.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/builtins.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/ca-specific-schema.sql.gen.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/content-address.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/crypto.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/daemon.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/derivations.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/derived-path-map.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/derived-path.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/downstream-placeholder.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/filetransfer.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/fs-accessor.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/gc-store.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/globals.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/indirect-root-store.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/local-fs-store.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/local-store.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/lock.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/log-store.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/machines.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/make-content-addressed.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/names.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/nar-accessor.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/nar-info-disk-cache.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/nar-info.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/outputs-spec.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/parsed-derivations.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/path-info.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/path-references.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/path-regex.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/path-with-outputs.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/path.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/pathlocks.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/profiles.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/realisation.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/remote-fs-accessor.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/remote-store-connection.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/remote-store.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/repair-flag.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/s3-binary-cache-store.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/s3.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/schema.sql.gen.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/serve-protocol.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/sqlite.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/ssh-store-config.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/ssh.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/store-api.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/store-cast.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/uds-remote-store.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/worker-protocol-impl.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/worker-protocol.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/abstract-setting-to-json.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/ansicolor.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/archive.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/args.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/callback.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/canon-path.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/cgroup.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/chunked-vector.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/closure.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/comparator.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/compression.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/compute-levels.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/config-impl.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/config.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/error.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/experimental-features.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/finally.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/fmt.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/git.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/hash.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/hilite.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/json-impls.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/json-utils.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/logging.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/lru-cache.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/monitor-fd.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/namespaces.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/pool.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/ref.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/references.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/regex-combinators.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/serialise.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/split.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/suggestions.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/sync.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/tarfile.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/thread-pool.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/topo-sort.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/types.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/url-parts.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/url.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/util.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/variant-wrapper.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/xml-writer.hh
  INST   /nix/store/mcwcxlw5s08fn6xm4sxxcgbwpxa5xibz-nix-2.18.1/lib/pkgconfig/nix-store.pc
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/builtins/buildenv.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/build/derivation-goal.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/build/drv-output-substitution-goal.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/build/goal.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/build/hook-instance.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/build/local-derivation-goal.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/build/personality.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/build/substitution-goal.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/build/worker.hh
  INST   /nix/store/mcwcxlw5s08fn6xm4sxxcgbwpxa5xibz-nix-2.18.1/lib/pkgconfig/nix-main.pc
  INST   /nix/store/mcwcxlw5s08fn6xm4sxxcgbwpxa5xibz-nix-2.18.1/lib/pkgconfig/nix-expr.pc
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/value/context.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/flake/call-flake.nix.gen.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/flake/flake.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/flake/flakeref.hh
  INST   /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/include/nix/flake/lockfile.hh
  INST   /nix/store/mcwcxlw5s08fn6xm4sxxcgbwpxa5xibz-nix-2.18.1/lib/pkgconfig/nix-cmd.pc
  INST   /nix/store/mcwcxlw5s08fn6xm4sxxcgbwpxa5xibz-nix-2.18.1/libexec/nix/build-remote
  INST   /nix/store/mcwcxlw5s08fn6xm4sxxcgbwpxa5xibz-nix-2.18.1/etc/profile.d/nix.sh
  INST   /nix/store/mcwcxlw5s08fn6xm4sxxcgbwpxa5xibz-nix-2.18.1/etc/profile.d/nix.fish
  INST   /nix/store/mcwcxlw5s08fn6xm4sxxcgbwpxa5xibz-nix-2.18.1/etc/profile.d/nix-daemon.sh
  INST   /nix/store/mcwcxlw5s08fn6xm4sxxcgbwpxa5xibz-nix-2.18.1/etc/profile.d/nix-daemon.fish
  INST   /nix/store/mcwcxlw5s08fn6xm4sxxcgbwpxa5xibz-nix-2.18.1/share/bash-completion/completions/nix
  INST   /nix/store/mcwcxlw5s08fn6xm4sxxcgbwpxa5xibz-nix-2.18.1/share/fish/vendor_completions.d/nix.fish
  INST   /nix/store/mcwcxlw5s08fn6xm4sxxcgbwpxa5xibz-nix-2.18.1/share/zsh/site-functions/_nix
  INST   /nix/store/mcwcxlw5s08fn6xm4sxxcgbwpxa5xibz-nix-2.18.1/share/zsh/site-functions/run-help-nix
  INST   /nix/store/mcwcxlw5s08fn6xm4sxxcgbwpxa5xibz-nix-2.18.1/lib/systemd/system/nix-daemon.socket
  INST   /nix/store/mcwcxlw5s08fn6xm4sxxcgbwpxa5xibz-nix-2.18.1/lib/systemd/system/nix-daemon.service
  INST   /nix/store/mcwcxlw5s08fn6xm4sxxcgbwpxa5xibz-nix-2.18.1/lib/tmpfiles.d/nix-daemon.conf
  INST   /nix/store/mcwcxlw5s08fn6xm4sxxcgbwpxa5xibz-nix-2.18.1/etc/init/nix-daemon.conf
  INST   /nix/store/5cfvdy1iq1816mqn15j2xdid45yx5m0p-nix-2.18.1-man/share/man/man1/nix-env.1
  INST   /nix/store/5cfvdy1iq1816mqn15j2xdid45yx5m0p-nix-2.18.1-man/share/man/man1/nix-store.1
  GEN    doc/manual/src/language/builtins.md
  INST   /nix/store/5cfvdy1iq1816mqn15j2xdid45yx5m0p-nix-2.18.1-man/share/man/man1/nix-build.1
  GEN    doc/manual/src/language/builtin-constants.md
  INST   /nix/store/5cfvdy1iq1816mqn15j2xdid45yx5m0p-nix-2.18.1-man/share/man/man1/nix-shell.1
  INST   /nix/store/5cfvdy1iq1816mqn15j2xdid45yx5m0p-nix-2.18.1-man/share/man/man1/nix-instantiate.1
  INST   /nix/store/5cfvdy1iq1816mqn15j2xdid45yx5m0p-nix-2.18.1-man/share/man/man1/nix-collect-garbage.1
  INST   /nix/store/5cfvdy1iq1816mqn15j2xdid45yx5m0p-nix-2.18.1-man/share/man/man1/nix-prefetch-url.1
  INST   /nix/store/5cfvdy1iq1816mqn15j2xdid45yx5m0p-nix-2.18.1-man/share/man/man1/nix-channel.1
  INST   /nix/store/5cfvdy1iq1816mqn15j2xdid45yx5m0p-nix-2.18.1-man/share/man/man1/nix-hash.1
  INST   /nix/store/5cfvdy1iq1816mqn15j2xdid45yx5m0p-nix-2.18.1-man/share/man/man1/nix-copy-closure.1
  INST   /nix/store/5cfvdy1iq1816mqn15j2xdid45yx5m0p-nix-2.18.1-man/share/man/man5/nix.conf.5
  INST   /nix/store/5cfvdy1iq1816mqn15j2xdid45yx5m0p-nix-2.18.1-man/share/man/man8/nix-daemon.8
  INST   /nix/store/5cfvdy1iq1816mqn15j2xdid45yx5m0p-nix-2.18.1-man/share/man/man5/nix-profiles.5
  INST   /nix/store/5cfvdy1iq1816mqn15j2xdid45yx5m0p-nix-2.18.1-man/share/man/man1/nix-env-delete-generations.1
  INST   /nix/store/5cfvdy1iq1816mqn15j2xdid45yx5m0p-nix-2.18.1-man/share/man/man1/nix-env-install.1
  INST   /nix/store/5cfvdy1iq1816mqn15j2xdid45yx5m0p-nix-2.18.1-man/share/man/man1/nix-env-list-generations.1
  INST   /nix/store/5cfvdy1iq1816mqn15j2xdid45yx5m0p-nix-2.18.1-man/share/man/man1/nix-env-query.1
  INST   /nix/store/5cfvdy1iq1816mqn15j2xdid45yx5m0p-nix-2.18.1-man/share/man/man1/nix-env-rollback.1
  INST   /nix/store/5cfvdy1iq1816mqn15j2xdid45yx5m0p-nix-2.18.1-man/share/man/man1/nix-env-set-flag.1
  INST   /nix/store/5cfvdy1iq1816mqn15j2xdid45yx5m0p-nix-2.18.1-man/share/man/man1/nix-env-set.1
  INST   /nix/store/5cfvdy1iq1816mqn15j2xdid45yx5m0p-nix-2.18.1-man/share/man/man1/nix-env-switch-generation.1
  INST   /nix/store/5cfvdy1iq1816mqn15j2xdid45yx5m0p-nix-2.18.1-man/share/man/man1/nix-env-switch-profile.1
  INST   /nix/store/5cfvdy1iq1816mqn15j2xdid45yx5m0p-nix-2.18.1-man/share/man/man1/nix-env-uninstall.1
  INST   /nix/store/5cfvdy1iq1816mqn15j2xdid45yx5m0p-nix-2.18.1-man/share/man/man1/nix-env-upgrade.1
  INST   /nix/store/5cfvdy1iq1816mqn15j2xdid45yx5m0p-nix-2.18.1-man/share/man/man1/nix-store-add-fixed.1
  INST   /nix/store/5cfvdy1iq1816mqn15j2xdid45yx5m0p-nix-2.18.1-man/share/man/man1/nix-store-add.1
  INST   /nix/store/5cfvdy1iq1816mqn15j2xdid45yx5m0p-nix-2.18.1-man/share/man/man1/nix-store-delete.1
  INST   /nix/store/5cfvdy1iq1816mqn15j2xdid45yx5m0p-nix-2.18.1-man/share/man/man1/nix-store-dump-db.1
  INST   /nix/store/5cfvdy1iq1816mqn15j2xdid45yx5m0p-nix-2.18.1-man/share/man/man1/nix-store-dump.1
  INST   /nix/store/5cfvdy1iq1816mqn15j2xdid45yx5m0p-nix-2.18.1-man/share/man/man1/nix-store-export.1
  INST   /nix/store/5cfvdy1iq1816mqn15j2xdid45yx5m0p-nix-2.18.1-man/share/man/man1/nix-store-gc.1
  INST   /nix/store/5cfvdy1iq1816mqn15j2xdid45yx5m0p-nix-2.18.1-man/share/man/man1/nix-store-generate-binary-cache-key.1
  INST   /nix/store/5cfvdy1iq1816mqn15j2xdid45yx5m0p-nix-2.18.1-man/share/man/man1/nix-store-import.1
warning: you don't have Internet access; disabling some network-dependent features
warning: you don't have Internet access; disabling some network-dependent features
  INST   /nix/store/5cfvdy1iq1816mqn15j2xdid45yx5m0p-nix-2.18.1-man/share/man/man1/nix-store-load-db.1
  INST   /nix/store/5cfvdy1iq1816mqn15j2xdid45yx5m0p-nix-2.18.1-man/share/man/man1/nix-store-optimise.1
  INST   /nix/store/5cfvdy1iq1816mqn15j2xdid45yx5m0p-nix-2.18.1-man/share/man/man1/nix-store-print-env.1
  INST   /nix/store/5cfvdy1iq1816mqn15j2xdid45yx5m0p-nix-2.18.1-man/share/man/man1/nix-store-query.1
  INST   /nix/store/5cfvdy1iq1816mqn15j2xdid45yx5m0p-nix-2.18.1-man/share/man/man1/nix-store-read-log.1
  INST   /nix/store/5cfvdy1iq1816mqn15j2xdid45yx5m0p-nix-2.18.1-man/share/man/man1/nix-store-realise.1
  INST   /nix/store/5cfvdy1iq1816mqn15j2xdid45yx5m0p-nix-2.18.1-man/share/man/man1/nix-store-repair-path.1
  INST   /nix/store/5cfvdy1iq1816mqn15j2xdid45yx5m0p-nix-2.18.1-man/share/man/man1/nix-store-restore.1
  INST   /nix/store/5cfvdy1iq1816mqn15j2xdid45yx5m0p-nix-2.18.1-man/share/man/man1/nix-store-serve.1
  INST   /nix/store/5cfvdy1iq1816mqn15j2xdid45yx5m0p-nix-2.18.1-man/share/man/man1/nix-store-verify-path.1
  INST   /nix/store/5cfvdy1iq1816mqn15j2xdid45yx5m0p-nix-2.18.1-man/share/man/man1/nix-store-verify.1
  GEN    /nix/store/nyaf31nmxv3g0p266c97ny2r2jg505ll-nix-2.18.1-doc/share/doc/nix/manual/index.html
@nix { "action": "setPhase", "phase": "fixupPhase" }
Running phase: fixupPhase
Moving /nix/store/mcwcxlw5s08fn6xm4sxxcgbwpxa5xibz-nix-2.18.1/lib/pkgconfig to /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/lib/pkgconfig
Patching '/nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/lib/pkgconfig/nix-cmd.pc' includedir to output /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev
Patching '/nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/lib/pkgconfig/nix-expr.pc' includedir to output /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev
Patching '/nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/lib/pkgconfig/nix-main.pc' includedir to output /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev
Patching '/nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/lib/pkgconfig/nix-store.pc' includedir to output /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev
separating debug info from /nix/store/mcwcxlw5s08fn6xm4sxxcgbwpxa5xibz-nix-2.18.1/bin/nix (build ID b3df89c468869e0c496fe8ef4f38d4ba526f22c1)
could not find build ID of /nix/store/mcwcxlw5s08fn6xm4sxxcgbwpxa5xibz-nix-2.18.1/lib/libboost_context.so.1.81.0, skipping
could not find build ID of /nix/store/mcwcxlw5s08fn6xm4sxxcgbwpxa5xibz-nix-2.18.1/lib/libboost_system.so.1.81.0, skipping
could not find build ID of /nix/store/mcwcxlw5s08fn6xm4sxxcgbwpxa5xibz-nix-2.18.1/lib/libboost_thread.so.1.81.0, skipping
separating debug info from /nix/store/mcwcxlw5s08fn6xm4sxxcgbwpxa5xibz-nix-2.18.1/lib/libnixcmd.so (build ID 9ccb463ed27e539def4e7de109e70b0be692b256)
separating debug info from /nix/store/mcwcxlw5s08fn6xm4sxxcgbwpxa5xibz-nix-2.18.1/lib/libnixexpr.so (build ID 1c22179bd2447acc248e2840de99ccdc00263e78)
separating debug info from /nix/store/mcwcxlw5s08fn6xm4sxxcgbwpxa5xibz-nix-2.18.1/lib/libnixfetchers.so (build ID 8d0110ad3f86483aa25621c0d3d81868d9430253)
separating debug info from /nix/store/mcwcxlw5s08fn6xm4sxxcgbwpxa5xibz-nix-2.18.1/lib/libnixmain.so (build ID e93eece2a16d021b6b3b89ebcf879ab080a593b7)
separating debug info from /nix/store/mcwcxlw5s08fn6xm4sxxcgbwpxa5xibz-nix-2.18.1/lib/libnixstore.so (build ID efa5bc61f0be81731293c02f3011384ee7c7bea1)
separating debug info from /nix/store/mcwcxlw5s08fn6xm4sxxcgbwpxa5xibz-nix-2.18.1/lib/libnixutil.so (build ID 6ceef06914e42ae4245b95fd9a3aa2e0faac2277)
shrinking RPATHs of ELF executables and libraries in /nix/store/mcwcxlw5s08fn6xm4sxxcgbwpxa5xibz-nix-2.18.1
shrinking /nix/store/mcwcxlw5s08fn6xm4sxxcgbwpxa5xibz-nix-2.18.1/bin/nix
shrinking /nix/store/mcwcxlw5s08fn6xm4sxxcgbwpxa5xibz-nix-2.18.1/lib/libnixmain.so
shrinking /nix/store/mcwcxlw5s08fn6xm4sxxcgbwpxa5xibz-nix-2.18.1/lib/libnixutil.so
shrinking /nix/store/mcwcxlw5s08fn6xm4sxxcgbwpxa5xibz-nix-2.18.1/lib/libnixfetchers.so
shrinking /nix/store/mcwcxlw5s08fn6xm4sxxcgbwpxa5xibz-nix-2.18.1/lib/libboost_thread.so.1.81.0
shrinking /nix/store/mcwcxlw5s08fn6xm4sxxcgbwpxa5xibz-nix-2.18.1/lib/libnixexpr.so
shrinking /nix/store/mcwcxlw5s08fn6xm4sxxcgbwpxa5xibz-nix-2.18.1/lib/libboost_context.so.1.81.0
shrinking /nix/store/mcwcxlw5s08fn6xm4sxxcgbwpxa5xibz-nix-2.18.1/lib/libnixcmd.so
shrinking /nix/store/mcwcxlw5s08fn6xm4sxxcgbwpxa5xibz-nix-2.18.1/lib/libnixstore.so
shrinking /nix/store/mcwcxlw5s08fn6xm4sxxcgbwpxa5xibz-nix-2.18.1/lib/libboost_system.so.1.81.0
checking for references to /build/ in /nix/store/mcwcxlw5s08fn6xm4sxxcgbwpxa5xibz-nix-2.18.1...
patching script interpreter paths in /nix/store/mcwcxlw5s08fn6xm4sxxcgbwpxa5xibz-nix-2.18.1
stripping (with command strip and flags -S -p) in  /nix/store/mcwcxlw5s08fn6xm4sxxcgbwpxa5xibz-nix-2.18.1/lib /nix/store/mcwcxlw5s08fn6xm4sxxcgbwpxa5xibz-nix-2.18.1/libexec /nix/store/mcwcxlw5s08fn6xm4sxxcgbwpxa5xibz-nix-2.18.1/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev
checking for references to /build/ in /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev...
patching script interpreter paths in /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev
stripping (with command strip and flags -S -p) in  /nix/store/0gpx9ah2qr9aiapzalnrsldyg8b8xx3w-nix-2.18.1-dev/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/5cfvdy1iq1816mqn15j2xdid45yx5m0p-nix-2.18.1-man
checking for references to /build/ in /nix/store/5cfvdy1iq1816mqn15j2xdid45yx5m0p-nix-2.18.1-man...
gzipping man pages under /nix/store/5cfvdy1iq1816mqn15j2xdid45yx5m0p-nix-2.18.1-man/share/man/
patching script interpreter paths in /nix/store/5cfvdy1iq1816mqn15j2xdid45yx5m0p-nix-2.18.1-man
shrinking RPATHs of ELF executables and libraries in /nix/store/nyaf31nmxv3g0p266c97ny2r2jg505ll-nix-2.18.1-doc
checking for references to /build/ in /nix/store/nyaf31nmxv3g0p266c97ny2r2jg505ll-nix-2.18.1-doc...
patching script interpreter paths in /nix/store/nyaf31nmxv3g0p266c97ny2r2jg505ll-nix-2.18.1-doc
shrinking RPATHs of ELF executables and libraries in /nix/store/lakx5zwg3hkqy1lmgpwyf3qvqyqd2ldr-nix-2.18.1-debug
checking for references to /build/ in /nix/store/lakx5zwg3hkqy1lmgpwyf3qvqyqd2ldr-nix-2.18.1-debug...
patching script interpreter paths in /nix/store/lakx5zwg3hkqy1lmgpwyf3qvqyqd2ldr-nix-2.18.1-debug
stripping (with command strip and flags -S -p) in  /nix/store/lakx5zwg3hkqy1lmgpwyf3qvqyqd2ldr-nix-2.18.1-debug/lib
rewriting symlink /nix/store/mcwcxlw5s08fn6xm4sxxcgbwpxa5xibz-nix-2.18.1/libexec/nix/build-remote to be relative to /nix/store/mcwcxlw5s08fn6xm4sxxcgbwpxa5xibz-nix-2.18.1
@nix { "action": "setPhase", "phase": "installCheckPhase" }
Running phase: installCheckPhase
installcheck flags: -j24 SHELL=/nix/store/azz7045w16k4cw5nmw0qddwfj3gl8vz0-bash-5.2p26/bin/bash --jobserver-style=pipe profiledir=\$\(out\)/etc/profile.d installcheck
  GEN    tests/common/vars-and-functions.sh
  GEN    tests/config.nix
  GEN    tests/ca/config.nix
  GEN    tests/dyn-drv/config.nix
  CXX    tests/plugins/plugintest.o
  LD     tests/plugins/libplugintest.so
ran test tests/flakes/inputs.sh... [[33;1mSKIP[m]
ran test tests/flakes/flake-in-submodule.sh... [[33;1mSKIP[m]
ran test tests/flakes/unlocked-override.sh... [[33;1mSKIP[m]
ran test tests/flakes/follow-paths.sh... [[33;1mSKIP[m]
ran test tests/flakes/circular.sh... [[33;1mSKIP[m]
ran test tests/flakes/flakes.sh... [[33;1mSKIP[m]
ran test tests/flakes/init.sh... [[33;1mSKIP[m]
ran test tests/flakes/absolute-paths.sh... [[33;1mSKIP[m]
ran test tests/fetchMercurial.sh... [[33;1mSKIP[m]
ran test tests/flakes/mercurial.sh... [[33;1mSKIP[m]
ran test tests/test-infra.sh... [[32;1mPASS[m]
ran test tests/lang-test-infra.sh... [[32;1mPASS[m]
ran test tests/init.sh... [[32;1mPASS[m]
ran test tests/legacy-ssh-store.sh... [[32;1mPASS[m]
ran test tests/user-envs-migration.sh... [[33;1mSKIP[m]
ran test tests/fetchGitRefs.sh... [[33;1mSKIP[m]
ran test tests/fetchGit.sh... [[33;1mSKIP[m]
ran test tests/flakes/run.sh... [[32;1mPASS[m]
ran test tests/fetchPath.sh... [[32;1mPASS[m]
ran test tests/flakes/bundle.sh... [[32;1mPASS[m]
ran test tests/flakes/check.sh... [[32;1mPASS[m]
ran test tests/flakes/build-paths.sh... [[32;1mPASS[m]
ran test tests/fetchTree-file.sh... [[32;1mPASS[m]
ran test tests/experimental-features.sh... [[32;1mPASS[m]
ran test tests/substitute-with-invalid-ca.sh... [[32;1mPASS[m]
ran test tests/gc-concurrent.sh... [[32;1mPASS[m]
ran test tests/optimise-store.sh... [[32;1mPASS[m]
ran test tests/referrers.sh... [[32;1mPASS[m]
ran test tests/fetchurl.sh... [[32;1mPASS[m]
ran test tests/nix-collect-garbage-d.sh... [[32;1mPASS[m]
ran test tests/nix-build.sh... [[32;1mPASS[m]
ran test tests/gc-runtime.sh... [[32;1mPASS[m]
ran test tests/simple.sh... [[32;1mPASS[m]
ran test tests/fetchGitSubmodules.sh... [[33;1mSKIP[m]
ran test tests/export-graph.sh... [[32;1mPASS[m]
ran test tests/repair.sh... [[32;1mPASS[m]
ran test tests/multiple-outputs.sh... [[32;1mPASS[m]
ran test tests/secure-drv-outputs.sh... [[32;1mPASS[m]
ran test tests/readfile-context.sh... [[32;1mPASS[m]
ran test tests/gc-non-blocking.sh... [[32;1mPASS[m]
ran test tests/flakes/search-root.sh... [[32;1mPASS[m]
ran test tests/gc.sh... [[32;1mPASS[m]
ran test tests/check.sh... [[32;1mPASS[m]
ran test tests/recursive.sh... [[32;1mPASS[m]
ran test tests/signing.sh... [[32;1mPASS[m]
ran test tests/restricted.sh... [[32;1mPASS[m]
ran test tests/check-refs.sh... [[32;1mPASS[m]
ran test tests/tarball.sh... [[32;1mPASS[m]
ran test tests/check-reqs.sh... [[32;1mPASS[m]
ran test tests/nix-shell.sh... [[32;1mPASS[m]
ran test tests/nix-channel.sh... [[32;1mPASS[m]
ran test tests/timeout.sh... [[32;1mPASS[m]
ran test tests/dependencies.sh... [[32;1mPASS[m]
ran test tests/fixed.sh... [[32;1mPASS[m]
ran test tests/build-remote-content-addressed-fixed.sh... [[32;1mPASS[m]
ran test tests/build-remote-content-addressed-floating.sh... [[32;1mPASS[m]
ran test tests/nar-access.sh... [[32;1mPASS[m]
ran test tests/pure-eval.sh... [[32;1mPASS[m]
ran test tests/add.sh... [[32;1mPASS[m]
ran test tests/local-store.sh... [[32;1mPASS[m]
ran test tests/build-remote-input-addressed.sh... [[32;1mPASS[m]
ran test tests/config.sh... [[32;1mPASS[m]
ran test tests/binary-cache-build-remote.sh... [[32;1mPASS[m]
ran test tests/filter-source.sh... [[32;1mPASS[m]
ran test tests/eval.sh... [[32;1mPASS[m]
ran test tests/logging.sh... [[32;1mPASS[m]
ran test tests/hash.sh... [[32;1mPASS[m]
ran test tests/search.sh... [[32;1mPASS[m]
ran test tests/export.sh... [[32;1mPASS[m]
ran test tests/dump-db.sh... [[32;1mPASS[m]
ran test tests/misc.sh... [[32;1mPASS[m]
ran test tests/structured-attrs.sh... [[32;1mPASS[m]
ran test tests/zstd.sh... [[32;1mPASS[m]
ran test tests/brotli.sh... [[32;1mPASS[m]
ran test tests/compression-levels.sh... [[32;1mPASS[m]
ran test tests/user-envs.sh... [[32;1mPASS[m]
ran test tests/supplementary-groups.sh... [[32;1mPASS[m]
ran test tests/binary-cache.sh... [[32;1mPASS[m]
ran test tests/nix-copy-ssh.sh... [[32;1mPASS[m]
ran test tests/nix-copy-ssh-ng.sh... [[32;1mPASS[m]
ran test tests/shell.sh... [[32;1mPASS[m]
ran test tests/function-trace.sh... [[32;1mPASS[m]
ran test tests/derivation-json.sh... [[32;1mPASS[m]
ran test tests/nix_path.sh... [[32;1mPASS[m]
ran test tests/build-dry.sh... [[32;1mPASS[m]
ran test tests/flakes/config.sh... [[32;1mPASS[m]
ran test tests/placeholders.sh... [[32;1mPASS[m]
ran test tests/import-derivation.sh... [[32;1mPASS[m]
ran test tests/plugins.sh... [[32;1mPASS[m]
ran test tests/case-hack.sh... [[32;1mPASS[m]
ran test tests/ssh-relay.sh... [[32;1mPASS[m]
ran test tests/fmt.sh... [[32;1mPASS[m]
ran test tests/db-migration.sh... [[33;1mSKIP[m]
ran test tests/bash-profile.sh... [[32;1mPASS[m]
ran test tests/output-normalization.sh... [[32;1mPASS[m]
ran test tests/why-depends.sh... [[32;1mPASS[m]
ran test tests/eval-store.sh... [[32;1mPASS[m]
ran test tests/gc-auto.sh... [[32;1mPASS[m]
ran test tests/pass-as-file.sh... [[32;1mPASS[m]
ran test tests/post-hook.sh... [[32;1mPASS[m]
ran test tests/store-ping.sh... [[32;1mPASS[m]
ran test tests/build-remote-trustless-should-pass-0.sh... [[32;1mPASS[m]
ran test tests/linux-sandbox.sh... [[32;1mPASS[m]
ran test tests/build-remote-trustless-should-pass-1.sh... [[32;1mPASS[m]
ran test tests/repl.sh... [[32;1mPASS[m]
ran test tests/suggestions.sh... [[32;1mPASS[m]
ran test tests/selfref-gc.sh... [[32;1mPASS[m]
ran test tests/toString-path.sh... [[32;1mPASS[m]
ran test tests/path-from-hash-part.sh... [[32;1mPASS[m]
ran test tests/remote-store.sh... [[32;1mPASS[m]
ran test tests/test-libstoreconsumer.sh... [[32;1mPASS[m]
ran test tests/build-remote-trustless-should-pass-2.sh... [[32;1mPASS[m]
ran test tests/build-remote-trustless-should-fail-0.sh... [[32;1mPASS[m]
ran test tests/build-remote-trustless-should-pass-3.sh... [[32;1mPASS[m]
ran test tests/flakes/show.sh... [[32;1mPASS[m]
ran test tests/read-only-store.sh... [[32;1mPASS[m]
ran test tests/ca/derivation-json.sh... [[32;1mPASS[m]
ran test tests/ca/import-derivation.sh... [[32;1mPASS[m]
ran test tests/ca/nix-run.sh... [[32;1mPASS[m]
ran test tests/completions.sh... [[32;1mPASS[m]
ran test tests/ca/build-with-garbage-path.sh... [[32;1mPASS[m]
ran test tests/build.sh... [[32;1mPASS[m]
ran test tests/fetchClosure.sh... [[32;1mPASS[m]
ran test tests/ca/selfref-gc.sh... [[32;1mPASS[m]
ran test tests/dyn-drv/text-hashed-output.sh... [[32;1mPASS[m]
ran test tests/dyn-drv/build-built-drv.sh... [[32;1mPASS[m]
ran test tests/ca/why-depends.sh... [[32;1mPASS[m]
ran test tests/impure-derivations.sh... [[32;1mPASS[m]
ran test tests/dyn-drv/recursive-mod-json.sh... [[32;1mPASS[m]
ran test tests/dyn-drv/old-daemon-error-hack.sh... [[33;1mSKIP[m]
ran test tests/dyn-drv/dep-built-drv.sh... [[32;1mPASS[m]
ran test tests/nested-sandboxing.sh... [[32;1mPASS[m]
ran test tests/dyn-drv/eval-outputOf.sh... [[32;1mPASS[m]
ran test tests/ca/recursive.sh... [[32;1mPASS[m]
ran test tests/ca/duplicate-realisation-in-closure.sh... [[32;1mPASS[m]
ran test tests/ca/new-build-cmd.sh... [[32;1mPASS[m]
ran test tests/ca/post-hook.sh... [[32;1mPASS[m]
ran test tests/ca/build-cache.sh... [[32;1mPASS[m]
ran test tests/build-delete.sh... [[32;1mPASS[m]
ran test tests/ca/build.sh... [[32;1mPASS[m]
ran test tests/ca/gc.sh... [[32;1mPASS[m]
ran test tests/ca/nix-shell.sh... [[32;1mPASS[m]
ran test tests/ca/concurrent-builds.sh... [[32;1mPASS[m]
ran test tests/ca/nix-copy.sh... [[32;1mPASS[m]
ran test tests/nix-profile.sh... [[32;1mPASS[m]
ran test tests/ca/repl.sh... [[32;1mPASS[m]
ran test tests/ca/signatures.sh... [[32;1mPASS[m]
ran test tests/ca/substitute.sh... [[32;1mPASS[m]
ran test tests/lang.sh... [[32;1mPASS[m]
installCheckPhase completed in 48 seconds
```
