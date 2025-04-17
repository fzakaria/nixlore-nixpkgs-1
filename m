From: "acpuchades" <acpuchades@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rPackages.curl: fails to build on aarch64-darwin
Date: Thu, 17 Apr 2025 08:58:10 +0000
Message-ID: <399419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399419
X-GitHub-Login: acpuchades
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

`darwin-rebuild switch --flake ${flake-root}` fails with flake.nix containing rPackages.curl (both flake.nix and error log attached).

### Steps to reproduce

The following `flake.nix` file triggers the bug on my system

[flake.nix.txt](https://github.com/user-attachments/files/19791421/flake.nix.txt)

### Expected behaviour

The package should build and install without error.

### Screenshots

![Screenshot](https://github.com/user-attachments/assets/d5c5731d-4ce0-4a0c-835b-dd9ff03fe3ed)

### Relevant log output

```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/7yf13ccw374zglcagzwsxqq73m0jcn40-curl_5.2.1.tar.gz
source root is curl
setting SOURCE_DATE_EPOCH to timestamp 1709335366 of file curl/MD5
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
patching script interpreter paths in configure
configure: interpreter directive changed from "#!/bin/sh" to "/nix/store/qzwsj5ihx6kjwikr0g77dnhcfxm1by68-bash-5.2p37/bin/sh"
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
* installing *source* package ‘curl’ ...
file ‘configure’ has the wrong MD5 checksum
** using staged installation
Using PKG_CFLAGS=
Using PKG_LIBS=-lcurl
** libs
using C compiler: ‘clang version 16.0.6’
using SDK: ‘’
rm -f curl.so callbacks.o curl.o download.o escape.o fetch.o findport.o form.o getdate.o handle.o ieproxy.o init.o interrupt.o multi.o nslookup.o options.o reflist.o split.o ssl.o typechecking.o utils.o version.o winidn.o writer.o
/nix/store/9fbzrya8pqaw0lfhg9q0g3pscy2aw7kz-clang-wrapper-16.0.6/bin/cc -I"/nix/store/llwn0y5h80psl5yiixvp2sc4mzwrzyyj-R-4.4.1/lib/R/include" -DNDEBUG -DSTRICT_R_HEADERS -DR_NO_REMAP  -isystem /nix/store/j1mlla2l2zniz2vh630acmwi5vvwxj6c-libcxx-16.0.6-dev/include/c++/v1    -fPIC  -g -O2  -c callbacks.c -o callbacks.o
/nix/store/9fbzrya8pqaw0lfhg9q0g3pscy2aw7kz-clang-wrapper-16.0.6/bin/cc -I"/nix/store/llwn0y5h80psl5yiixvp2sc4mzwrzyyj-R-4.4.1/lib/R/include" -DNDEBUG -DSTRICT_R_HEADERS -DR_NO_REMAP  -isystem /nix/store/j1mlla2l2zniz2vh630acmwi5vvwxj6c-libcxx-16.0.6-dev/include/c++/v1    -fPIC  -g -O2  -c curl.c -o curl.o
/nix/store/9fbzrya8pqaw0lfhg9q0g3pscy2aw7kz-clang-wrapper-16.0.6/bin/cc -I"/nix/store/llwn0y5h80psl5yiixvp2sc4mzwrzyyj-R-4.4.1/lib/R/include" -DNDEBUG -DSTRICT_R_HEADERS -DR_NO_REMAP  -isystem /nix/store/j1mlla2l2zniz2vh630acmwi5vvwxj6c-libcxx-16.0.6-dev/include/c++/v1    -fPIC  -g -O2  -c download.c -o download.o
/nix/store/9fbzrya8pqaw0lfhg9q0g3pscy2aw7kz-clang-wrapper-16.0.6/bin/cc -I"/nix/store/llwn0y5h80psl5yiixvp2sc4mzwrzyyj-R-4.4.1/lib/R/include" -DNDEBUG -DSTRICT_R_HEADERS -DR_NO_REMAP  -isystem /nix/store/j1mlla2l2zniz2vh630acmwi5vvwxj6c-libcxx-16.0.6-dev/include/c++/v1    -fPIC  -g -O2  -c escape.c -o escape.o
/nix/store/9fbzrya8pqaw0lfhg9q0g3pscy2aw7kz-clang-wrapper-16.0.6/bin/cc -I"/nix/store/llwn0y5h80psl5yiixvp2sc4mzwrzyyj-R-4.4.1/lib/R/include" -DNDEBUG -DSTRICT_R_HEADERS -DR_NO_REMAP  -isystem /nix/store/j1mlla2l2zniz2vh630acmwi5vvwxj6c-libcxx-16.0.6-dev/include/c++/v1    -fPIC  -g -O2  -c fetch.c -o fetch.o
/nix/store/9fbzrya8pqaw0lfhg9q0g3pscy2aw7kz-clang-wrapper-16.0.6/bin/cc -I"/nix/store/llwn0y5h80psl5yiixvp2sc4mzwrzyyj-R-4.4.1/lib/R/include" -DNDEBUG -DSTRICT_R_HEADERS -DR_NO_REMAP  -isystem /nix/store/j1mlla2l2zniz2vh630acmwi5vvwxj6c-libcxx-16.0.6-dev/include/c++/v1    -fPIC  -g -O2  -c findport.c -o findport.o
/nix/store/9fbzrya8pqaw0lfhg9q0g3pscy2aw7kz-clang-wrapper-16.0.6/bin/cc -I"/nix/store/llwn0y5h80psl5yiixvp2sc4mzwrzyyj-R-4.4.1/lib/R/include" -DNDEBUG -DSTRICT_R_HEADERS -DR_NO_REMAP  -isystem /nix/store/j1mlla2l2zniz2vh630acmwi5vvwxj6c-libcxx-16.0.6-dev/include/c++/v1    -fPIC  -g -O2  -c form.c -o form.o
/nix/store/9fbzrya8pqaw0lfhg9q0g3pscy2aw7kz-clang-wrapper-16.0.6/bin/cc -I"/nix/store/llwn0y5h80psl5yiixvp2sc4mzwrzyyj-R-4.4.1/lib/R/include" -DNDEBUG -DSTRICT_R_HEADERS -DR_NO_REMAP  -isystem /nix/store/j1mlla2l2zniz2vh630acmwi5vvwxj6c-libcxx-16.0.6-dev/include/c++/v1    -fPIC  -g -O2  -c getdate.c -o getdate.o
/nix/store/9fbzrya8pqaw0lfhg9q0g3pscy2aw7kz-clang-wrapper-16.0.6/bin/cc -I"/nix/store/llwn0y5h80psl5yiixvp2sc4mzwrzyyj-R-4.4.1/lib/R/include" -DNDEBUG -DSTRICT_R_HEADERS -DR_NO_REMAP  -isystem /nix/store/j1mlla2l2zniz2vh630acmwi5vvwxj6c-libcxx-16.0.6-dev/include/c++/v1    -fPIC  -g -O2  -c handle.c -o handle.o
/nix/store/9fbzrya8pqaw0lfhg9q0g3pscy2aw7kz-clang-wrapper-16.0.6/bin/cc -I"/nix/store/llwn0y5h80psl5yiixvp2sc4mzwrzyyj-R-4.4.1/lib/R/include" -DNDEBUG -DSTRICT_R_HEADERS -DR_NO_REMAP  -isystem /nix/store/j1mlla2l2zniz2vh630acmwi5vvwxj6c-libcxx-16.0.6-dev/include/c++/v1    -fPIC  -g -O2  -c ieproxy.c -o ieproxy.o
/nix/store/9fbzrya8pqaw0lfhg9q0g3pscy2aw7kz-clang-wrapper-16.0.6/bin/cc -I"/nix/store/llwn0y5h80psl5yiixvp2sc4mzwrzyyj-R-4.4.1/lib/R/include" -DNDEBUG -DSTRICT_R_HEADERS -DR_NO_REMAP  -isystem /nix/store/j1mlla2l2zniz2vh630acmwi5vvwxj6c-libcxx-16.0.6-dev/include/c++/v1    -fPIC  -g -O2  -c init.c -o init.o
/nix/store/9fbzrya8pqaw0lfhg9q0g3pscy2aw7kz-clang-wrapper-16.0.6/bin/cc -I"/nix/store/llwn0y5h80psl5yiixvp2sc4mzwrzyyj-R-4.4.1/lib/R/include" -DNDEBUG -DSTRICT_R_HEADERS -DR_NO_REMAP  -isystem /nix/store/j1mlla2l2zniz2vh630acmwi5vvwxj6c-libcxx-16.0.6-dev/include/c++/v1    -fPIC  -g -O2  -c interrupt.c -o interrupt.o
/nix/store/9fbzrya8pqaw0lfhg9q0g3pscy2aw7kz-clang-wrapper-16.0.6/bin/cc -I"/nix/store/llwn0y5h80psl5yiixvp2sc4mzwrzyyj-R-4.4.1/lib/R/include" -DNDEBUG -DSTRICT_R_HEADERS -DR_NO_REMAP  -isystem /nix/store/j1mlla2l2zniz2vh630acmwi5vvwxj6c-libcxx-16.0.6-dev/include/c++/v1    -fPIC  -g -O2  -c multi.c -o multi.o
/nix/store/9fbzrya8pqaw0lfhg9q0g3pscy2aw7kz-clang-wrapper-16.0.6/bin/cc -I"/nix/store/llwn0y5h80psl5yiixvp2sc4mzwrzyyj-R-4.4.1/lib/R/include" -DNDEBUG -DSTRICT_R_HEADERS -DR_NO_REMAP  -isystem /nix/store/j1mlla2l2zniz2vh630acmwi5vvwxj6c-libcxx-16.0.6-dev/include/c++/v1    -fPIC  -g -O2  -c nslookup.c -o nslookup.o
/nix/store/9fbzrya8pqaw0lfhg9q0g3pscy2aw7kz-clang-wrapper-16.0.6/bin/cc -I"/nix/store/llwn0y5h80psl5yiixvp2sc4mzwrzyyj-R-4.4.1/lib/R/include" -DNDEBUG -DSTRICT_R_HEADERS -DR_NO_REMAP  -isystem /nix/store/j1mlla2l2zniz2vh630acmwi5vvwxj6c-libcxx-16.0.6-dev/include/c++/v1    -fPIC  -g -O2  -c options.c -o options.o
/nix/store/9fbzrya8pqaw0lfhg9q0g3pscy2aw7kz-clang-wrapper-16.0.6/bin/cc -I"/nix/store/llwn0y5h80psl5yiixvp2sc4mzwrzyyj-R-4.4.1/lib/R/include" -DNDEBUG -DSTRICT_R_HEADERS -DR_NO_REMAP  -isystem /nix/store/j1mlla2l2zniz2vh630acmwi5vvwxj6c-libcxx-16.0.6-dev/include/c++/v1    -fPIC  -g -O2  -c reflist.c -o reflist.o
/nix/store/9fbzrya8pqaw0lfhg9q0g3pscy2aw7kz-clang-wrapper-16.0.6/bin/cc -I"/nix/store/llwn0y5h80psl5yiixvp2sc4mzwrzyyj-R-4.4.1/lib/R/include" -DNDEBUG -DSTRICT_R_HEADERS -DR_NO_REMAP  -isystem /nix/store/j1mlla2l2zniz2vh630acmwi5vvwxj6c-libcxx-16.0.6-dev/include/c++/v1    -fPIC  -g -O2  -c split.c -o split.o
/nix/store/9fbzrya8pqaw0lfhg9q0g3pscy2aw7kz-clang-wrapper-16.0.6/bin/cc -I"/nix/store/llwn0y5h80psl5yiixvp2sc4mzwrzyyj-R-4.4.1/lib/R/include" -DNDEBUG -DSTRICT_R_HEADERS -DR_NO_REMAP  -isystem /nix/store/j1mlla2l2zniz2vh630acmwi5vvwxj6c-libcxx-16.0.6-dev/include/c++/v1    -fPIC  -g -O2  -c ssl.c -o ssl.o
/nix/store/9fbzrya8pqaw0lfhg9q0g3pscy2aw7kz-clang-wrapper-16.0.6/bin/cc -I"/nix/store/llwn0y5h80psl5yiixvp2sc4mzwrzyyj-R-4.4.1/lib/R/include" -DNDEBUG -DSTRICT_R_HEADERS -DR_NO_REMAP  -isystem /nix/store/j1mlla2l2zniz2vh630acmwi5vvwxj6c-libcxx-16.0.6-dev/include/c++/v1    -fPIC  -g -O2  -c typechecking.c -o typechecking.o
/nix/store/9fbzrya8pqaw0lfhg9q0g3pscy2aw7kz-clang-wrapper-16.0.6/bin/cc -I"/nix/store/llwn0y5h80psl5yiixvp2sc4mzwrzyyj-R-4.4.1/lib/R/include" -DNDEBUG -DSTRICT_R_HEADERS -DR_NO_REMAP  -isystem /nix/store/j1mlla2l2zniz2vh630acmwi5vvwxj6c-libcxx-16.0.6-dev/include/c++/v1    -fPIC  -g -O2  -c utils.c -o utils.o
/nix/store/9fbzrya8pqaw0lfhg9q0g3pscy2aw7kz-clang-wrapper-16.0.6/bin/cc -I"/nix/store/llwn0y5h80psl5yiixvp2sc4mzwrzyyj-R-4.4.1/lib/R/include" -DNDEBUG -DSTRICT_R_HEADERS -DR_NO_REMAP  -isystem /nix/store/j1mlla2l2zniz2vh630acmwi5vvwxj6c-libcxx-16.0.6-dev/include/c++/v1    -fPIC  -g -O2  -c version.c -o version.o
/nix/store/9fbzrya8pqaw0lfhg9q0g3pscy2aw7kz-clang-wrapper-16.0.6/bin/cc -I"/nix/store/llwn0y5h80psl5yiixvp2sc4mzwrzyyj-R-4.4.1/lib/R/include" -DNDEBUG -DSTRICT_R_HEADERS -DR_NO_REMAP  -isystem /nix/store/j1mlla2l2zniz2vh630acmwi5vvwxj6c-libcxx-16.0.6-dev/include/c++/v1    -fPIC  -g -O2  -c winidn.c -o winidn.o
/nix/store/9fbzrya8pqaw0lfhg9q0g3pscy2aw7kz-clang-wrapper-16.0.6/bin/cc -I"/nix/store/llwn0y5h80psl5yiixvp2sc4mzwrzyyj-R-4.4.1/lib/R/include" -DNDEBUG -DSTRICT_R_HEADERS -DR_NO_REMAP  -isystem /nix/store/j1mlla2l2zniz2vh630acmwi5vvwxj6c-libcxx-16.0.6-dev/include/c++/v1    -fPIC  -g -O2  -c writer.c -o writer.o
/nix/store/9fbzrya8pqaw0lfhg9q0g3pscy2aw7kz-clang-wrapper-16.0.6/bin/cc -dynamiclib -Wl,-headerpad_max_install_names -undefined dynamic_lookup -L/nix/store/llwn0y5h80psl5yiixvp2sc4mzwrzyyj-R-4.4.1/lib/R/lib -L/nix/store/q9nkyf9gpmfgych5jv10q7xpdksqx0h4-libcxx-16.0.6/lib -o curl.so callbacks.o curl.o download.o escape.o fetch.o findport.o form.o getdate.o handle.o ieproxy.o init.o interrupt.o multi.o nslookup.o options.o reflist.o split.o ssl.o typechecking.o utils.o version.o winidn.o writer.o -lcurl -L/nix/store/llwn0y5h80psl5yiixvp2sc4mzwrzyyj-R-4.4.1/lib/R/lib -lR -lintl -Wl,-framework -Wl,CoreFoundation
installing to /nix/store/3yr8hpwkgwx6a6lwnym95s6yw0nav0hn-r-curl-5.2.1/library/00LOCK-curl/00new/curl/libs
** R
** inst
** byte-compile and prepare package for lazy loading
Error in source("tools/option_table.txt", env) : 
  tools/option_table.txt:23:20: unexpected input
22:   CURLOPT_HTTPHEADER = 10000 + 23
23:   CURLOPT_HTTPPOST _
                       ^
Error: no s'ha pogut carregar el codi d'R al paquet ‘curl’
Ejecución interrumpida
ERROR: lazy loading failed for package ‘curl’
* removing ‘/nix/store/3yr8hpwkgwx6a6lwnym95s6yw0nav0hn-r-curl-5.2.1/library/curl’
```

### Additional context

The `rPackages.curl` package is a dependency for a lot of commonly used packages such as `rPackages.tidyverse`. Please consider prioritizing this issue.

### System metadata

warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.4.0, macOS 15.4.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.14`
 - nixpkgs: `/nix/store/27cfqcd2jvn341z0hyywmq0x9zqkzfr8-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/399419
