From: "dacr" <dacr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jdk24: openjdk-24.0.1+9 build failure on java.lang.IllegalArgumentException duplicate element jdk.jsobject
Date: Fri, 30 May 2025 08:31:02 +0000
Message-ID: <412283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412283
X-GitHub-Login: dacr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

If jdk24 is recompiled to enable javaFX I get the following error : 
```
error: builder for '/nix/store/d2sy00kgjax5ihpj81r4k5lvswia3wcd-openjdk-24.0.1+9.drv' failed with exit code 2;
       last 25 log lines:
       > Error occurred during initialization of boot layer
       > java.lang.ExceptionInInitializerError
       > Caused by: java.lang.IllegalArgumentException: duplicate element: jdk.jsobject
       > make[3]: *** [Gendata.gmk:64: /build/source/build/linux-x86_64-server-release/buildtools/create_symbols_javac/_the.COMPILE_CREATE_SYMBOLS_batch] Error 1
       > make[2]: *** [make/Main.gmk:139: jdk.compiler-gendata] Error 2
       > make[2]: *** Waiting for unfinished jobs....
```



### Steps to reproduce

Can be reproduced by overriding jdk24 package definition (the first one) : 
```nix

  jdk24fx = stable.jdk24.override {
    enableJavaFX = true;
  };


  sbt24fx = stable.sbt.override {
    jre = jdk24fx;
  };
  scl24fx = unstable.scala-cli.override {
    jre = jdk24fx;
  };
  mvn24fx = stable.maven.override {
    jdk_headless = jdk24fx;
  };
  mill24fx = stable.mill.override {
    jre = jdk24fx;
  };
```


### Expected behaviour

no compilation error

### Screenshots

_No response_

### Relevant log output

```console
sudo nixos-rebuild \
	--impure \
	--flake ".#lanfeust" \
	switch
warning: Git tree '/home/dcr/nixoses' is dirty
building the system configuration...
warning: Git tree '/home/dcr/nixoses' is dirty
error: builder for '/nix/store/d2sy00kgjax5ihpj81r4k5lvswia3wcd-openjdk-24.0.1+9.drv' failed with exit code 2;
       last 25 log lines:
       > Error occurred during initialization of boot layer
       > java.lang.ExceptionInInitializerError
       > Caused by: java.lang.IllegalArgumentException: duplicate element: jdk.jsobject
       > make[3]: *** [Gendata.gmk:64: /build/source/build/linux-x86_64-server-release/buildtools/create_symbols_javac/_the.COMPILE_CREATE_SYMBOLS_batch] Error 1
       > make[2]: *** [make/Main.gmk:139: jdk.compiler-gendata] Error 2
       > make[2]: *** Waiting for unfinished jobs....
       >
       > ERROR: Build failed for target 'images' in configuration 'linux-x86_64-server-release' (exit code 2)
       > Stopping javac server
       >
       > === Output from failing command(s) repeated here ===
       > * For target buildtools_create_symbols_javac__the.COMPILE_CREATE_SYMBOLS_batch:
       > Error occurred during initialization of boot layer
       > java.lang.ExceptionInInitializerError
       > Caused by: java.lang.IllegalArgumentException: duplicate element: jdk.jsobject
       >
       > * All command lines available in /build/source/build/linux-x86_64-server-release/make-support/failure-logs.
       > === End of repeated output ===
       >
       > No indication of failed target found.
       > HELP: Try searching the build log for '] Error'.
       > HELP: Run 'make doctor' to diagnose build problems.
       >
       > make[1]: *** [/build/source/make/Init.gmk:329: main] Error 2
       > make: *** [/build/source/make/Init.gmk:195: images] Error 2
       For full logs, run:
         nix log /nix/store/d2sy00kgjax5ihpj81r4k5lvswia3wcd-openjdk-24.0.1+9.drv
error: 1 dependencies of derivation '/nix/store/f1hk5lvp382g5v7v6f8m8x497k04pbql-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/lyz9bmmjc3j5sbhxlcn4wr07p8a06yb2-nixos-system-lanfeust-25.05.20250528.7282cb5.drv' failed to build



nix log /nix/store/d2sy00kgjax5ihpj81r4k5lvswia3wcd-openjdk-24.0.1+9.drv

Using versionCheckHook
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/nmw2j5zqdkcqjci0b647gsijfvrhxj7j-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/test/micro/org/openjdk/bench/vm/runtime/NMTBenchmark_wb.java"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/3va4i4spgv3rqlixkrypwr3zvkkbnmsl-fix-java-home-jdk24.patch
patching file src/hotspot/os/linux/os_linux.cpp
applying patch /nix/store/9fkmqkfvlbqb7z79wmbn5drxhn8rn437-read-truststore-from-env-jdk24.patch
patching file src/java.base/share/classes/sun/security/ssl/TrustStoreManager.java
Hunk #1 succeeded at 68 (offset -3 lines).
Hunk #2 succeeded at 126 with fuzz 1.
applying patch /nix/store/5kqw0l5s940vbp7gxz59vk9fad25v3wr-increase-javadoc-heap-jdk13.patch
patching file make/Docs.gmk
Hunk #1 succeeded at 300 with fuzz 1 (offset 23 lines).
applying patch /nix/store/jh67fs50c9fyzps7cc1n858gh0hlsp4f-ignore-LegalNoticeFilePlugin-jdk18.patch
patching file src/jdk.jlink/share/classes/jdk/tools/jlink/internal/plugins/LegalNoticeFilePlugin.java
applying patch /nix/store/7wg0iflfgfgx79aafqz7kd6maxc8nhgk-gnumake-4.4.1
patching file make/Init.gmk
applying patch /nix/store/4192g9ynrbv0w4pchg1n1wn51zirhsji-swing-use-gtk-jdk13.patch
patching file src/java.desktop/share/classes/javax/swing/UIManager.java
Hunk #1 succeeded at 656 (offset -4 lines).
Hunk #2 succeeded at 1379 (offset -17 lines).
patching script interpreter paths in configure
configure: interpreter directive changed from "#!/bin/bash" to "/nix/store/xy4jjgw87sbgwylm5kn047d9gkbhsr9x-bash-5.2p37/bin/bash"
patching script interpreter paths in make/scripts
make/scripts/shell-profiler.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/xy4jjgw87sbgwylm5kn047d9gkbhsr9x-bash-5.2p37/bin/bash"
make/scripts/logger.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/xy4jjgw87sbgwylm5kn047d9gkbhsr9x-bash-5.2p37/bin/bash"
make/scripts/addNotices.sh: interpreter directive changed from "#! /bin/sh" to "/nix/store/xy4jjgw87sbgwylm5kn047d9gkbhsr9x-bash-5.2p37/bin/sh"
make/scripts/pandoc-troff-manpage-filter.sh.template: interpreter directive changed from "#!/bin/bash" to "/nix/store/xy4jjgw87sbgwylm5kn047d9gkbhsr9x-bash-5.2p37/bin/bash"
make/scripts/compare.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/xy4jjgw87sbgwylm5kn047d9gkbhsr9x-bash-5.2p37/bin/bash"
make/scripts/genExceptions.sh: interpreter directive changed from "#! /bin/sh" to "/nix/store/xy4jjgw87sbgwylm5kn047d9gkbhsr9x-bash-5.2p37/bin/sh"
make/scripts/lic_check.sh: interpreter directive changed from "#! /bin/sh -f" to "/nix/store/xy4jjgw87sbgwylm5kn047d9gkbhsr9x-bash-5.2p37/bin/sh -f"
make/scripts/generate-symbol-data.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/xy4jjgw87sbgwylm5kn047d9gkbhsr9x-bash-5.2p37/bin/sh"
make/scripts/update_copyright_year.sh: interpreter directive changed from "#!/bin/bash -f" to "/nix/store/xy4jjgw87sbgwylm5kn047d9gkbhsr9x-bash-5.2p37/bin/bash -f"
make/scripts/fixpath.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/xy4jjgw87sbgwylm5kn047d9gkbhsr9x-bash-5.2p37/bin/bash"
make/scripts/hotspot.sh.template: interpreter directive changed from "#!/bin/sh" to "/nix/store/xy4jjgw87sbgwylm5kn047d9gkbhsr9x-bash-5.2p37/bin/sh"
make/scripts/pandoc-html-manpage-filter.sh.template: interpreter directive changed from "#!/bin/bash" to "/nix/store/xy4jjgw87sbgwylm5kn047d9gkbhsr9x-bash-5.2p37/bin/bash"
make/scripts/hide_important_warnings_from_javac.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/xy4jjgw87sbgwylm5kn047d9gkbhsr9x-bash-5.2p37/bin/bash"
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Updating Autotools / GNU config script to a newer upstream version: ./make/autoconf/build-aux/config.sub
Updating Autotools / GNU config script to a newer upstream version: ./make/autoconf/build-aux/config.guess
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
patching script interpreter paths in ./configure
configure flags: --prefix=/nix/store/mb5y6nl1qbjjymfmv0hb51g4f59msazb-openjdk-24.0.1+9 --bindir=/nix/store/mb5y6nl1qbjjymfmv0hb51g4f59msazb-openjdk-24.0.1+9/bin --sbindir=/nix/store/mb5y6nl1qbjj>
Runnable configure script is not present
Generating runnable configure script at /build/source/build/.configure-support/generated-configure.sh
Using autoconf at /nix/store/rppb57q1ssi4pb9y60bs7h7bf3kf0h7p-autoconf-2.72/bin/autoconf [autoconf (GNU Autoconf) 2.72]
Warning: You are using misleading autoconf cross-compilation flag(s).
This is not encouraged as use of such flags during building can
quickly become confusing.
It is highly recommended that you use --openjdk-target instead.

configure: Configuration created at Fri May 30 08:01:37 UTC 2025.
checking for basename... /nix/store/87fck6hm17chxjq7badb11mq036zbyv9-coreutils-9.7/bin/basename
checking for dirname... /nix/store/87fck6hm17chxjq7badb11mq036zbyv9-coreutils-9.7/bin/dirname
checking for file... /nix/store/imhzyxqr7swq08ip81az5kfa07r07kg0-file-5.46/bin/file
checking for ldd... /nix/store/303islqk386z1w2g1ngvxnkl4glfpgrs-glibc-2.40-66-bin/bin/ldd
checking for echo... echo [builtin]
checking for tr... /nix/store/87fck6hm17chxjq7badb11mq036zbyv9-coreutils-9.7/bin/tr
checking for uname... /nix/store/87fck6hm17chxjq7badb11mq036zbyv9-coreutils-9.7/bin/uname
checking for wc... /nix/store/87fck6hm17chxjq7badb11mq036zbyv9-coreutils-9.7/bin/wc
checking for grep that handles long lines and -e... /nix/store/gqmr3gixlddz3667ba1iyqck3c0dkpvd-gnugrep-3.11/bin/grep
checking for egrep... /nix/store/gqmr3gixlddz3667ba1iyqck3c0dkpvd-gnugrep-3.11/bin/grep -E
```

### Additional context

_No response_

### System metadata

Everything is not relevant here, as I'm using the flake way to update my system (I've just switched to 25.05) :
```
> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.30, NixOS, 25.05 (Warbler), 25.05.20250528.7282cb5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(dcr): `""`
 - channels(root): `"home-manager, nixos, nixpkgs-stable-24.05, nixpkgs-unstable"`
 - nixpkgs: `/nix/store/01635adignbizr4nyz5lpawkrxn4n4g8-source`
```


### Notify maintainers

@edwtjo @Infinidoge @chayleaf @FliegendeWurst @Infinidoge @tomodachi94


---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/412283
