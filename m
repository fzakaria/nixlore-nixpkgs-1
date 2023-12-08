From: "hgmich" <hgmich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gerbil 0.18 cannot produce working executables on macOS
Date: Fri, 08 Dec 2023 18:13:07 +0000
Message-ID: <272967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272967
X-GitHub-Login: hgmich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
gerbil 0.18 in nixpkgs is compiled with `--enable-shared`, which prohibits gxc from producing static executables ([this comment][gerbil-static-note] appears to suggest that it is not working from a Nix context; it is also probably undesirable for Gerbil executables to be statically linked if packaged in nixpkgs anyway). However, the linked executable links with `libgerbil` incorrectly. The reason appears to be that the `gxc` driver in gerbil hard-codes the distribution home dir at compile time: [see the affected code in v0.18.0](https://github.com/mighty-gerbils/gerbil/blob/v0.18/src/gerbil/compiler/driver.ss#L161-L165). Obviously, in Nix, the final install dir cannot be known at compile time; the end result is that the temporary directory used during the derivation is used instead when linking `libgerbil`. This obviously results in a linker error at runtime:
```console
bash-5.2$ gerbil build
... build in current directory
... compile hello/lib
... compile hello/main
... compile exe hello/main -> /Users/cepheus/projects/gerbil/hello-world/.gerbil/bin/hello
/tmp/gxc.1702058718.314978/cepheus__hello__main.scm:
/Users/cepheus/projects/gerbil/hello-world/.gerbil/bin/hello.scmx:
/tmp/gxc.1702058718.314978/cepheus__hello__main.c:
/Users/cepheus/projects/gerbil/hello-world/.gerbil/bin/hello.c:
/Users/cepheus/projects/gerbil/hello-world/.gerbil/bin/hello_.c:
bash-5.2$ gerbil env hello
dyld[27681]: Library not loaded: /private/tmp/nix-build-gerbil-0.18.drv-0/source/build/lib/libgerbil.so
  Referenced from: <no uuid> /Users/cepheus/projects/gerbil/hello-world/.gerbil/bin/hello
  Reason: tried: '/private/tmp/nix-build-gerbil-0.18.drv-0/source/build/lib/libgerbil.so' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/private/tmp/nix-build-gerbil-0.18.drv-0/source/build/lib/libgerbil.so' (no such file), '/private/tmp/nix-build-gerbil-0.18.drv-0/source/build/lib/libgerbil.so' (no such file), '/usr/local/lib/libgerbil.so' (no such file), '/usr/lib/libgerbil.so' (no such file, not in dyld cache)
*** ERROR IN std/misc/process#run-process__% -- 
*** ERROR IN "misc/process.ss"@28.35 [ProcessError]: process exited with non-zero status
--- irritants: "hello" 6 (path: "hello" arguments: () environment: #f directory: #f stdin-redirection: #f stdout-redirection: #f stderr-redirection: #f pseudo-terminal: #f show-console: #f) 
--- continuation backtrace:
0  raise                                                                              
1  std/misc/process#run-process__%                                                                                                                                       ((if (let () (declare (not safe)) (procedure? _check-status555844_)) _check-status5...
```
Given that [glow-lang][glow-lang-deriv] appears to use `gxi` (the Gerbil interpreter), it would appear that this defect is at least known to some maintainers; however, it does not appear to be documented.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Create a nix-shell or other config with `gerbil` installed
2. Follow the steps in gerbil's [prepare your project tutorial][hello-world-tutorial] to create a skeleton project
3. run `gerbil build` to build the project
4. run `gerbil env hello` to run the `hello` program compiled in step 3.

### Expected behavior
The program should act as expected in the tutorial; that is, the program should exit due to an not-implemented error.

### Screenshots
Screenshots of terminal text aren't useful; appropriate output has been supplied elsewhere.

### Additional context
This was only tested on `aarch64-darwin`, but based on symptoms all platforms are likely to be affected.
Since the `lib` dir of the Gerbil runtime is on path in nix, usage of `install_name_tool` can be used to fixup builds on darwin by using rpath; of course, this should only be considered acceptable when unpackaged as packaged executables should always be linked by store path. Some level of fixup is possible in that context but ideally such fixup should be provided as a util in nixpkgs or made unnecessary.
```console
bash-5.2$ install_name_tool -change /private/tmp/nix-build-gerbil-0.18.drv-0/source/build/lib/libgerbil.so @rpath/libgerbil.so .gerbil/bin/hello
bash-5.2$ .gerbil/bin/hello
*** ERROR -- 
*** ERROR IN ? [Error]: Implement me!
--- continuation backtrace:
0  error  
```
`otool -L` output on sample executable:
```console
bash-5.2$ otool -L .gerbil/bin/hello
.gerbil/bin/hello:
        /private/tmp/nix-build-gerbil-0.18.drv-0/source/build/lib/libgerbil.so (compatibility version 0.0.0, current version 0.0.0)
        /nix/store/fvwpdi9zj1dw6nk2ncgg93iz7m8d6y9f-gerbil-0.18/gerbil/v0.18/lib/libgambit.dylib (compatibility version 0.0.0, current version 0.0.0)
        /nix/store/a377d66g1rgsd4vkzxdhkza5g55fkmky-zlib-1.3/lib/libz.dylib (compatibility version 1.0.0, current version 1.3.0)
        /nix/store/16ccmy0kylpjgnplh0rkyx4az3gzy5rj-openssl-3.0.12/lib/libssl.3.dylib (compatibility version 3.0.0, current version 3.0.0)
        /nix/store/16ccmy0kylpjgnplh0rkyx4az3gzy5rj-openssl-3.0.12/lib/libcrypto.3.dylib (compatibility version 3.0.0, current version 3.0.0)
        /nix/store/cbs4djx36kk5h04fn91p51wprmlapbsr-sqlite-3.43.2/lib/libsqlite3.0.dylib (compatibility version 9.0.0, current version 9.6.0)
        /usr/lib/libSystem.B.dylib (compatibility version 1.0.0, current version 1292.60.1)
```
Note that the `GERBIL_BUILD_PREFIX` is only interpreted at build time, and refers to the location of the current build context; as such, setting it to the nix store location of `gerbil` does not fix the problem and instead causes local package resolution to fail.

Per [this comment](https://github.com/NixOS/nixpkgs/issues/272967#issuecomment-1849251855), it appears this issue only affects macOS.

### Notify maintainers

~~No maintainers are listed in `meta.maintainers`;~~ @fare appears to be the last to touch the `gerbil` package.

### Metadata
N.B.: actual command run was `nix-shell -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/09ec6a0881e1a36c29d67497693a67a16f4da573.tar.gz -p nix-info --run "nix-info -m"` as I am using the Determinate Systems Nix installer which does not set up `nix-channel`.
```console
$ nix-shell -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/09ec6a0881e1a36c29d67497693a67a16f4da573.tar.gz -p nix-info --run "nix-info -m"
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.0.0, macOS 14.0`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `not found`
```
From `flake.lock` for my `nix-darwin` configuration, I am using the above mentioned `nixpkgs-unstable` version (`09ec6a0881e1a36c29d67497693a67a16f4da573`), since `nix-info` can't rely on channel info.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc
[hello-world-tut]: https://cons.io/guide/getting-started.html#prepare-your-project
[glow-lang-deriv]: https://github.com/NixOS/nixpkgs/blob/0a2c90162b5e4b0a2bd0f482dfc9423b1e4c788e/pkgs/development/compilers/gerbil/glow-lang.nix
[gerbil-static-note]: https://github.com/NixOS/nixpkgs/blob/0a2c90162b5e4b0a2bd0f482dfc9423b1e4c788e/pkgs/development/compilers/gerbil/build.nix#L20-L22

---
GitHub: https://github.com/NixOS/nixpkgs/issues/272967
