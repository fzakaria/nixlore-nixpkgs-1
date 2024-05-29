From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] luaPackages.neotest: enable tests
Date: Wed, 29 May 2024 22:25:37 +0000
Message-ID: <315735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315735
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

test fails  because the busted dependency of penlight is not properly propagated it seems
```
nix-build -A luaPackages.neotest
this derivation will be built:
  /nix/store/ns62kp1gqab2q7v8zfdsirb82jkkp5hb-lua5.2-neotest-5.2.3-1.drv
building '/nix/store/ns62kp1gqab2q7v8zfdsirb82jkkp5hb-lua5.2-neotest-5.2.3-1.drv'...
structuredAttrs is enabled
Sourcing luarocks-check-hook.sh
Sourcing luarocks-check-hook.sh
Running phase: unpackPhase
unpacking source archive /nix/store/iq931iim49zjssn5zl6lxcd7b5154pk5-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: buildPhase
Running phase: checkPhase
E5113: Error while calling lua chunk: ...0z-lua5.2-busted-2.2.0-1/share/lua/5.2/busted/runner.lua:3: module 'pl.path' not found:
        no field package.preload['pl.path']
        no file '/nix/store/vmq2lk74iag57vymzji8l3iqsr834w0z-lua5.2-busted-2.2.0-1/share/lua/5.2/pl/path.lua'
        no file '/nix/store/vmq2lk74iag57vymzji8l3iqsr834w0z-lua5.2-busted-2.2.0-1/share/lua/5.2/pl/path/init.lua'
        no file './pl/path.so'
        no file '/usr/local/lib/lua/5.1/pl/path.so'
        no file '/nix/store/iq8s1f6d5wjwy4k7dm24qa4jpa3iby54-luajit-2.1.1693350652/lib/lua/5.1/pl/path.so'
        no file '/usr/local/lib/lua/5.1/loadall.so'
        no file './pl.so'
        no file '/usr/local/lib/lua/5.1/pl.so'
        no file '/nix/store/iq8s1f6d5wjwy4k7dm24qa4jpa3iby54-luajit-2.1.1693350652/lib/lua/5.1/pl.so'
        no file '/usr/local/lib/lua/5.1/loadall.so'
stack traceback:
        [C]: in function 'require'
        ...0z-lua5.2-busted-2.2.0-1/share/lua/5.2/busted/runner.lua:3: in main chunk
        [C]: in function 'require'
        ...d-2.2.0-1/busted-2.2.0-1-rocks/busted/2.2.0-1/bin/busted:3: in function 'fn'
        ...28dbbcg2zxbhxigqvcq92iw79zs-lua5.2-nlua-0.1.0-1/bin/nlua:79: in main chunk
note: keeping build directory '/tmp/nix-build-lua5.2-neotest-5.2.3-1.drv-0'
error: builder for '/nix/store/ns62kp1gqab2q7v8zfdsirb82jkkp5hb-lua5.2-neotest-5.2.3-1.drv' failed with exit code 1;
       last 29 log lines:
       > structuredAttrs is enabled
       > Sourcing luarocks-check-hook.sh
       > Sourcing luarocks-check-hook.sh
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/iq931iim49zjssn5zl6lxcd7b5154pk5-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > Running phase: buildPhase
       > Running phase: checkPhase
       > E5113: Error while calling lua chunk: ...0z-lua5.2-busted-2.2.0-1/share/lua/5.2/busted/runner.lua:3: module 'pl.path' not found:
       >    no field package.preload['pl.path']
       >    no file '/nix/store/vmq2lk74iag57vymzji8l3iqsr834w0z-lua5.2-busted-2.2.0-1/share/lua/5.2/pl/path.lua'
       >  no file '/nix/store/vmq2lk74iag57vymzji8l3iqsr834w0z-lua5.2-busted-2.2.0-1/share/lua/5.2/pl/path/init.lua'
       >     no file './pl/path.so'
       >         no file '/usr/local/lib/lua/5.1/pl/path.so'
       >    no file '/nix/store/iq8s1f6d5wjwy4k7dm24qa4jpa3iby54-luajit-2.1.1693350652/lib/lua/5.1/pl/path.so'
       >     no file '/usr/local/lib/lua/5.1/loadall.so'
       >    no file './pl.so'
       >      no file '/usr/local/lib/lua/5.1/pl.so'
       >         no file '/nix/store/iq8s1f6d5wjwy4k7dm24qa4jpa3iby54-luajit-2.1.1693350652/lib/lua/5.1/pl.so'
       >  no file '/usr/local/lib/lua/5.1/loadall.so'
       > stack traceback:
       >  [C]: in function 'require'
       >     ...0z-lua5.2-busted-2.2.0-1/share/lua/5.2/busted/runner.lua:3: in main chunk
       >   [C]: in function 'require'
       >     ...d-2.2.0-1/busted-2.2.0-1-rocks/busted/2.2.0-1/bin/busted:3: in function 'fn'
       >        ...28dbbcg2zxbhxigqvcq92iw79zs-lua5.2-nlua-0.1.0-1/bin/nlua:79: in main chunk
       For full logs, run 'nix log /nix/store/ns62kp1gqab2q7v8zfdsirb82jkkp5hb-lua5.2-neotest-5.2.3-1.drv'.
```
## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/315735
base-commit: 40ad069fcb52bd9f2fc764b0b1b82e338542993d
