From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsLLVM.graphene
Date: Sun, 02 Mar 2025 06:18:55 +0000
Message-ID: <386319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386319
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

1. Build `pkgsLLVM.graphene`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

N/A

### Relevant log output
```console
graphene> mesonInstallPhase flags: ''
graphene> Installing src/libgraphene-1.0.so.0.1000.8 to /nix/store/z1ayxrf9gkxhyxqww408gr8mwm7dfw6b-graphene-aarch64-unknown-linux-gnu-1.10.8/lib
graphene> Installing src/Graphene-1.0.gir to /nix/store/z1ayxrf9gkxhyxqww408gr8mwm7dfw6b-graphene-aarch64-unknown-linux-gnu-1.10.8/share/gir-1.0
graphene> Installing src/Graphene-1.0.typelib to /nix/store/z1ayxrf9gkxhyxqww408gr8mwm7dfw6b-graphene-aarch64-unknown-linux-gnu-1.10.8/lib/girepository-1.0
graphene> Installing tests/box.test to /13knmdzys86iay6mvsmncm0m168qk03kjg9580fsf7kcw7cs5hhw/share/installed-tests/graphene-1.0
graphene> Traceback (most recent call last):
graphene>   File "/nix/store/3jl841zpqya93szdnbnhrm0khgprfl54-meson-1.7.0/lib/python3.12/site-packages/mesonbuild/mesonmain.py", line 193, in run
graphene>     return options.run_func(options)
graphene>            ^^^^^^^^^^^^^^^^^^^^^^^^^
graphene>   File "/nix/store/3jl841zpqya93szdnbnhrm0khgprfl54-meson-1.7.0/lib/python3.12/site-packages/mesonbuild/minstall.py", line 875, in run
graphene>     installer.do_install(datafilename)
graphene>   File "/nix/store/3jl841zpqya93szdnbnhrm0khgprfl54-meson-1.7.0/lib/python3.12/site-packages/mesonbuild/minstall.py", line 550, in do_install
graphene>     self.install_targets(d, dm, destdir, fullprefix)
graphene>   File "/nix/store/3jl841zpqya93szdnbnhrm0khgprfl54-meson-1.7.0/lib/python3.12/site-packages/mesonbuild/minstall.py", line 752, in install_targets
graphene>     file_copied = self.do_copyfile(fname, outname, makedirs=(dm, outdir))
graphene>                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
graphene>   File "/nix/store/3jl841zpqya93szdnbnhrm0khgprfl54-meson-1.7.0/lib/python3.12/site-packages/mesonbuild/minstall.py", line 416, in do_copyfile
graphene>     dirmaker.makedirs(outdir, exist_ok=True)
graphene>   File "/nix/store/3jl841zpqya93szdnbnhrm0khgprfl54-meson-1.7.0/lib/python3.12/site-packages/mesonbuild/minstall.py", line 109, in makedirs
graphene>     self.makedirs_impl(path, exist_ok=exist_ok)
graphene>   File "/nix/store/3jl841zpqya93szdnbnhrm0khgprfl54-meson-1.7.0/lib/python3.12/site-packages/mesonbuild/minstall.py", line 316, in makedirs
graphene>     os.makedirs(*args, **kwargs)
graphene>   File "<frozen os>", line 215, in makedirs
graphene>   File "<frozen os>", line 215, in makedirs
graphene>   File "<frozen os>", line 215, in makedirs
graphene>   File "<frozen os>", line 225, in makedirs
graphene> PermissionError: [Errno 13] Permission denied: '/13knmdzys86iay6mvsmncm0m168qk03kjg9580fsf7kcw7cs5hhw'
graphene>
graphene> ERROR: Unhandled python OSError. This is probably not a Meson bug, but an issue with your build environment.
```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.12.15, NixOS, 25.05 (Warbler), 25.05.20250219.f0d609c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/s8jplygwghd8lazaa5rm8c6z32r5siyz-source`

### Notify maintainers

@bobby285271 @hedning @jtojnar @dasj19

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
GitHub: https://github.com/NixOS/nixpkgs/issues/386319
