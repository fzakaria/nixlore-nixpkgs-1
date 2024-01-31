From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] marktext: build from source
Date: Wed, 31 Jan 2024 17:33:58 +0000
Message-ID: <285320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285320
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build fails with
```
  ⨯ cannot execute  cause=exit status 1
                    out=$ node-gyp rebuild

info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.

                    errorOut=warning You don't appear to have an internet connection. Try the --offline flag to use the cache for registry queries.
    gyp info it worked if it ends with ok
    gyp info using node-gyp@10.0.1
    gyp info using node@20.11.0 | linux | x64
    gyp info find Python using Python version 3.11.7 found at "/nix/store/w4fvvhkzb0ssv0fw5j34pw09f0qw84w8-python3-3.11.7/bin/python3"
    gyp http GET https://electronjs.org/headers/v28.1.4/node-v28.1.4-headers.tar.gz
    gyp WARN install got an error, rolling back install
    gyp ERR! configure error 
    gyp ERR! stack FetchError: request to https://electronjs.org/headers/v28.1.4/node-v28.1.4-headers.tar.gz failed, reason: getaddrinfo EAI_AGAIN electronjs.org
    gyp ERR! stack at ClientRequest.<anonymous> (/nix/store/d6lkbndr98lcn8spbqxfq52f2ldvqhks-nodejs-20.11.0/lib/node_modules/npm/node_modules/minipass-fetch/lib/index.js:130:14)
    gyp ERR! stack at ClientRequest.emit (node:events:518:28)
    gyp ERR! stack at _destroy (node:_http_client:875:13)
    gyp ERR! stack at onSocketNT (node:_http_client:895:5)
    gyp ERR! stack at process.processTicksAndRejections (node:internal/process/task_queues:83:21)
    gyp ERR! System Linux 6.1.45
    gyp ERR! command "/nix/store/d6lkbndr98lcn8spbqxfq52f2ldvqhks-nodejs-20.11.0/bin/node" "/nix/store/d6lkbndr98lcn8spbqxfq52f2ldvqhks-nodejs-20.11.0/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js" "rebuild"
    gyp ERR! cwd /build/source/node_modules/keyboard-layout
    gyp ERR! node -v v20.11.0
    gyp ERR! node-gyp -v v10.0.1
    gyp ERR! not ok 
    error Command failed with exit code 1.
    
                    command=/nix/store/d6lkbndr98lcn8spbqxfq52f2ldvqhks-nodejs-20.11.0/bin/node /nix/store/l9qbkva7zmqs4gabzwq3b0r3s532p8wa-yarn-1.22.19/libexec/yarn/bin/yarn.js run install
                    workingDir=/build/source/node_modules/keyboard-layout

```
## Description of changes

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
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) (or backporting [23.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md) and [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

closes #147229

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/285320
base-commit: e3ff079965310fbe7bb19098c610709c83e07294
