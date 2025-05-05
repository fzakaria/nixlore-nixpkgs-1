From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: haskellPackages.hercules-ci-cnix-store
Date: Mon, 05 May 2025 22:40:57 +0000
Message-ID: <404506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404506
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

`nix build nixpkgs#haskellPackages.hercules-ci-cnix-store --system aarch64-darwin`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/295790120/nixlog/1

### Relevant log output
```console
❯ nix build .#haskellPackages.hercules-ci-cnix-store --system aarch64-darwin
error: build of '/nix/store/hilhxdfkd7kl1xlf7xfwghmhn2p6zx2r-hercules-ci-cnix-store-0.3.6.1.drv' on 'ssh-ng://nix@cortana' failed: builder for '/nix/store/hilhxdfkd7kl1xlf7xfwghmhn2p6zx2r-hercules-ci-cnix-store-0.3.6.1.drv' failed with exit code 1;
       last 25 log lines:
       >     |
       > 387 |       return new StorePath(std::move((*$(refStore* store))->parseStorePath(std::string($bs-ptr:bs, $bs-len:bs))));
       >     |                            ^
       > 1 warning generated.
       > ld: warning: /nix/store/phzzjrksk8nnmjsbrpbkvv4pr383ab6v-libiconv-109/lib/libiconv.dylib, ignoring unexpected dylib file
       > ld: warning: /nix/store/f5787h407j2jajnc64jq6zv0jrn3qz5j-gettext-0.22.5/lib/libintl.dylib, ignoring unexpected dylib file
       > [13 of 15] Compiling Hercules.CNix.Util ( src/Hercules/CNix/Util.hs, dist/build/Hercules/CNix/Util.p_o )
       > ld: warning: /nix/store/phzzjrksk8nnmjsbrpbkvv4pr383ab6v-libiconv-109/lib/libiconv.dylib, ignoring unexpected dylib file
       > ld: warning: /nix/store/f5787h407j2jajnc64jq6zv0jrn3qz5j-gettext-0.22.5/lib/libintl.dylib, ignoring unexpected dylib file
       > [14 of 15] Compiling Hercules.CNix.Verbosity ( src/Hercules/CNix/Verbosity.hs, dist/build/Hercules/CNix/Verbosity.p_o )
       > ld: warning: /nix/store/phzzjrksk8nnmjsbrpbkvv4pr383ab6v-libiconv-109/lib/libiconv.dylib, ignoring unexpected dylib file
       > ld: warning: /nix/store/f5787h407j2jajnc64jq6zv0jrn3qz5j-gettext-0.22.5/lib/libintl.dylib, ignoring unexpected dylib file
       > [15 of 15] Compiling Hercules.CNix    ( src/Hercules/CNix.hs, dist/build/Hercules/CNix.p_o )
       > ld: warning: /nix/store/phzzjrksk8nnmjsbrpbkvv4pr383ab6v-libiconv-109/lib/libiconv.dylib, ignoring unexpected dylib file
       > ld: warning: /nix/store/f5787h407j2jajnc64jq6zv0jrn3qz5j-gettext-0.22.5/lib/libintl.dylib, ignoring unexpected dylib file
       > Preprocessing test suite 'hercules-ci-cnix-store-unit-tests' for hercules-ci-cnix-store-0.3.6.1..
       > Building test suite 'hercules-ci-cnix-store-unit-tests' for hercules-ci-cnix-store-0.3.6.1..
       > [1 of 7] Compiling Hercules.CNix.SettingsSpec ( test/Hercules/CNix/SettingsSpec.hs, dist/build/hercules-ci-cnix-store-unit-tests/hercules-ci-cnix-store-unit-tests-tmp/Hercules/CNix/SettingsSpec.o )
       > [2 of 7] Compiling Hercules.CNix.Std.SetSpec ( test/Hercules/CNix/Std/SetSpec.hs, dist/build/hercules-ci-cnix-store-unit-tests/hercules-ci-cnix-store-unit-tests-tmp/Hercules/CNix/Std/SetSpec.o )
       >
       > <no location info>: error:
       >     dlopen(/nix/store/448nl79c6bci4pqxhq22g2gb3d8qwljw-nix-2.24.14/lib/libnixmain.dylib, 0x0005): symbol not found in flat namespace '__ZN3nix10nixVersionE'
       > [3 of 7] Compiling Hercules.CNix.Store.TestUtil ( test/Hercules/CNix/Store/TestUtil.hs, dist/build/hercules-ci-cnix-store-unit-tests/hercules-ci-cnix-store-unit-tests-tmp/Hercules/CNix/Store/TestUtil.o )
       > [4 of 7] Compiling Hercules.CNix.Store.DerivationSpec ( test/Hercules/CNix/Store/DerivationSpec.hs, dist/build/hercules-ci-cnix-store-unit-tests/hercules-ci-cnix-store-unit-tests-tmp/Hercules/CNix/Store/DerivationSpec.o )
       > [5 of 7] Compiling Hercules.CNix.VerbositySpec ( test/Hercules/CNix/VerbositySpec.hs, dist/build/hercules-ci-cnix-store-unit-tests/hercules-ci-cnix-store-unit-tests-tmp/Hercules/CNix/VerbositySpec.o )
       For full logs, run 'nix log /nix/store/hilhxdfkd7kl1xlf7xfwghmhn2p6zx2r-hercules-ci-cnix-store-0.3.6.1.drv'.
error: builder for '/nix/store/hilhxdfkd7kl1xlf7xfwghmhn2p6zx2r-hercules-ci-cnix-store-0.3.6.1.drv' failed with exit code 1
```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.2.0, macOS 15.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/xb087rbbnw0fdmx86s8wm86rh7da5afi-source`

### Notify maintainers

@roberth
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
GitHub: https://github.com/NixOS/nixpkgs/issues/404506
