From: "rajil" <rajil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: rustdesk-flutter
Date: Fri, 21 Mar 2025 22:54:19 +0000
Message-ID: <391971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391971
X-GitHub-Login: rajil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

```
building the system configuration...
error: builder for '/nix/store/6yvph08mpcbak0gc4xvs0b02z67g8jaj-rustdesk-1.3.8.drv' failed with exit code 101;
       last 25 log lines:
       >    = help: to create the module `xss`, create file "/build/rustdesk-1.3.8-vendor/x11-2.19.0/src/xss.rs" or "/build/rustdesk-1.3.8-vendor/x11-2.19.0/src/xss/mod.rs"
       >    = note: if there is a `mod xss` elsewhere in the crate already, import it with `use crate::...` instead
       >
       > error[E0583]: file not found for module `xt`
       >   --> /build/rustdesk-1.3.8-vendor/x11-2.19.0/src/lib.rs:38:1
       >    |
       > 38 | pub mod xt;
       >    | ^^^^^^^^^^^
       >    |
       >    = help: to create the module `xt`, create file "/build/rustdesk-1.3.8-vendor/x11-2.19.0/src/xt.rs" or "/build/rustdesk-1.3.8-vendor/x11-2.19.0/src/xt/mod.rs"
       >    = note: if there is a `mod xt` elsewhere in the crate already, import it with `use crate::...` instead
       >
       > error[E0583]: file not found for module `xtest`
       >   --> /build/rustdesk-1.3.8-vendor/x11-2.19.0/src/lib.rs:39:1
       >    |
       > 39 | pub mod xtest;
       >    | ^^^^^^^^^^^^^^
       >    |
       >    = help: to create the module `xtest`, create file "/build/rustdesk-1.3.8-vendor/x11-2.19.0/src/xtest.rs" or "/build/rustdesk-1.3.8-vendor/x11-2.19.0/src/xtest/mod.rs"
       >    = note: if there is a `mod xtest` elsewhere in the crate already, import it with `use crate::...` instead
       >
       > For more information about this error, try `rustc --explain E0583`.
       > error: could not compile `x11` (lib) due to 21 previous errors
       > warning: build failed, waiting for other jobs to finish...
       > warning: `hbb_common` (lib) generated 3 warnings (1 duplicate)
       For full logs, run 'nix log /nix/store/6yvph08mpcbak0gc4xvs0b02z67g8jaj-rustdesk-1.3.8.drv'.
error: 1 dependencies of derivation '/nix/store/1x1hr391y4misxjzmfhq6121adzgfqsz-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/dbdbq35s6b40hysx3bna5fl8smi12x64-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/84qmhk99rc5rw5g14i7h9yw11jfdq90p-rustdesk-1.3.8-fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/cf6n3qmcvyj7r9civ4d1s1q368vgczvr-home-manager-generation.drv' failed to build
error: 1 dependencies of derivation '/nix/store/dnzbwn350lj4v289mns32d3l2f525n1c-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/bp8ja9mizvg359ld65djwk5qvmr8l8pb-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9hz8pcir7d0y9crh0fryi4nc0b12b5ya-nixos-system-lappy-25.05.20250319.a84ebe2.drv' failed to build

```

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
building the system configuration...
error: builder for '/nix/store/6yvph08mpcbak0gc4xvs0b02z67g8jaj-rustdesk-1.3.8.drv' failed with exit code 101;
       last 25 log lines:
       >    = help: to create the module `xss`, create file "/build/rustdesk-1.3.8-vendor/x11-2.19.0/src/xss.rs" or "/build/rustdesk-1.3.8-vendor/x11-2.19.0/src/xss/mod.rs"
       >    = note: if there is a `mod xss` elsewhere in the crate already, import it with `use crate::...` instead
       >
       > error[E0583]: file not found for module `xt`
       >   --> /build/rustdesk-1.3.8-vendor/x11-2.19.0/src/lib.rs:38:1
       >    |
       > 38 | pub mod xt;
       >    | ^^^^^^^^^^^
       >    |
       >    = help: to create the module `xt`, create file "/build/rustdesk-1.3.8-vendor/x11-2.19.0/src/xt.rs" or "/build/rustdesk-1.3.8-vendor/x11-2.19.0/src/xt/mod.rs"
       >    = note: if there is a `mod xt` elsewhere in the crate already, import it with `use crate::...` instead
       >
       > error[E0583]: file not found for module `xtest`
       >   --> /build/rustdesk-1.3.8-vendor/x11-2.19.0/src/lib.rs:39:1
       >    |
       > 39 | pub mod xtest;
       >    | ^^^^^^^^^^^^^^
       >    |
       >    = help: to create the module `xtest`, create file "/build/rustdesk-1.3.8-vendor/x11-2.19.0/src/xtest.rs" or "/build/rustdesk-1.3.8-vendor/x11-2.19.0/src/xtest/mod.rs"
       >    = note: if there is a `mod xtest` elsewhere in the crate already, import it with `use crate::...` instead
       >
       > For more information about this error, try `rustc --explain E0583`.
       > error: could not compile `x11` (lib) due to 21 previous errors
       > warning: build failed, waiting for other jobs to finish...
       > warning: `hbb_common` (lib) generated 3 warnings (1 duplicate)
       For full logs, run 'nix log /nix/store/6yvph08mpcbak0gc4xvs0b02z67g8jaj-rustdesk-1.3.8.drv'.
error: 1 dependencies of derivation '/nix/store/1x1hr391y4misxjzmfhq6121adzgfqsz-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/dbdbq35s6b40hysx3bna5fl8smi12x64-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/84qmhk99rc5rw5g14i7h9yw11jfdq90p-rustdesk-1.3.8-fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/cf6n3qmcvyj7r9civ4d1s1q368vgczvr-home-manager-generation.drv' failed to build
error: 1 dependencies of derivation '/nix/store/dnzbwn350lj4v289mns32d3l2f525n1c-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/bp8ja9mizvg359ld65djwk5qvmr8l8pb-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9hz8pcir7d0y9crh0fryi4nc0b12b5ya-nixos-system-lappy-25.05.20250319.a84ebe2.drv' failed to build
```

### Additional context

_No response_

### System metadata

```
nix-shell -p nix-info --run "nix-info -m"
these 11 paths will be fetched (6.07 MiB download, 45.25 MiB unpacked):
  /nix/store/9g4gsby96w4cx1i338kplaap0x37apdf-binutils-2.43.1
  /nix/store/ar2iccr4ddw8jrq6fxz0ccinrijbw3f2-binutils-2.43.1-lib
  /nix/store/fjk8dwvzclmrwavmbmdj4p04v4dhw6bn-binutils-wrapper-2.43.1
  /nix/store/72cbhjy7g4awjkn3d8mcnnis6f7kyg7c-expand-response-params
  /nix/store/h0z0z043akpaf5nmxq3lf84laah832rw-file-5.46
  /nix/store/ii75mhh7sxl11167m1b86p0qrjsjyjmd-gcc-wrapper-14-20241116
  /nix/store/yx755k52xksmfpvr47pzdhynnnrdd340-gnu-config-2024-01-01
  /nix/store/62ks0dh3k59im6jqmxcxyd19w9rfjcry-gnumake-4.4.1
  /nix/store/zsc85w8i8fd0sfqr7jiglmw106sxjx6b-patchelf-0.15.0
  /nix/store/5fy7sqf7zpi84wy2nbq3ijwlih085psh-stdenv-linux
  /nix/store/fk7fh076bdczdy81cfibwc6fmqljvfgs-update-autotools-gnu-config-scripts-hook
copying path '/nix/store/yx755k52xksmfpvr47pzdhynnnrdd340-gnu-config-2024-01-01' from 'https://cache.nixos.org'...
copying path '/nix/store/72cbhjy7g4awjkn3d8mcnnis6f7kyg7c-expand-response-params' from 'https://cache.nixos.org'...
copying path '/nix/store/h0z0z043akpaf5nmxq3lf84laah832rw-file-5.46' from 'https://cache.nixos.org'...
copying path '/nix/store/zsc85w8i8fd0sfqr7jiglmw106sxjx6b-patchelf-0.15.0' from 'https://cache.nixos.org'...
copying path '/nix/store/ar2iccr4ddw8jrq6fxz0ccinrijbw3f2-binutils-2.43.1-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/62ks0dh3k59im6jqmxcxyd19w9rfjcry-gnumake-4.4.1' from 'https://cache.nixos.org'...
copying path '/nix/store/fk7fh076bdczdy81cfibwc6fmqljvfgs-update-autotools-gnu-config-scripts-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/9g4gsby96w4cx1i338kplaap0x37apdf-binutils-2.43.1' from 'https://cache.nixos.org'...
copying path '/nix/store/fjk8dwvzclmrwavmbmdj4p04v4dhw6bn-binutils-wrapper-2.43.1' from 'https://cache.nixos.org'...
copying path '/nix/store/ii75mhh7sxl11167m1b86p0qrjsjyjmd-gcc-wrapper-14-20241116' from 'https://cache.nixos.org'...
copying path '/nix/store/5fy7sqf7zpi84wy2nbq3ijwlih085psh-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.17, NixOS, 25.05 (Warbler), 25.05.20250306.10069ef`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/etc/channels/nixpkgs`

```

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/391971
