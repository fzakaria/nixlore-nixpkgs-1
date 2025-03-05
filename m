From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dockerTools: add `CMD` override support to `streamNixShellImage`
Date: Wed, 05 Mar 2025 04:40:20 +0000
Message-ID: <387173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387173
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds `CMD` override support to `dockerTools.streamNixShellImage` for CI/CD support.

Also adds `dockerTools.writeImageStream` to support composing image streams with overrides before writing them out.

Fixes https://github.com/NixOS/nixpkgs/issues/211454.

### Issue

The helper currently produces images that rely on their default `CMD` to start a Nix shell. CI/CD providers with bring-your-own-containerized-environments, however, overwrite `CMD` when starting the container.

For example, the GitLab Runner Docker executor essentially runs `docker run {image} sh -c "{build command}"` ([docs](https://docs.gitlab.com/runner/executors/docker/#configure-a-docker-entrypoint)) which overwrites `CMD` to `sh -c "{build command}"`.

These images have limited use when `CMD` is overwritten since the default `PATH` only has the specified shell and the `buildDerivation` binary. Users need to know the Bash startup file's path in the Nix store to include it in a `bash --rcfile {startup file Nix store path}` invocation which...well good luck.

### Context

At a high level, `nix-shell` sets up shells by:

1. Setting generic Nix environment variables (e.g. `NIX_STORE`).
2. Setting derivation-specific environment variables by invoking `$stdenv/setup` (e.g. adding build inputs to `PATH`).
3. Invoking the derivation's `shellHook`.

`nix-shell` does 2 + 3 by creating a Bash startup file and calling `bash --rcfile {startup file Nix store path}`.

The current helper does the same, with some additional modifications needed for containers.

Startup files, however, are only run for certain `bash`/`sh` + (non-)interactive + (non-)login shell permutations. In fact, some permutations ignore all shell startup files (e.g. `sh` + non-interactive + non-login).

https://www.gnu.org/software/bash/manual/html_node/Bash-Startup-Files.html

Since users can specify the shell type, relying on Bash startup files isn't ideal.

### Changes

- __Move Nix shell initialization from a Bash startup file to a Nix shell shim executable.__
   - The shim will always be run unlike Bash startup files.
- __Make the Nix shell shim executable the image's default `ENTRYPOINT`.__
   - `{ENTRYPOINT} {CMD}` is executed when running a container ([doc](https://docs.docker.com/reference/dockerfile#understand-how-cmd-and-entrypoint-interact)).
      - Using `ENTRYPOINT` to run the Nix shell shim lets users overwrite `CMD`.
      - Lets users set `CMD` to `bash -c "{build command}"`/`sh -c "{build command}"` unlike when `ENTRYPOINT` is `bash --rcfile {startup file Nix store path} -c` (can't chain multiple `-c` options).
- __Make the `buildDerivation` binary optional.__
   - Including it by default for backwards compatibility.
- __Make `/usr/bin/env` and `/bin/sh` optional.__
   - Including them by default for backwards compatibility.
- __Allow extra non-store contents.__
   - For dealing with CI/CD providers that check for files in fixed locations (e.g. GitLab Runner shell detection).
- __Add `writeImageStream` to enable image overrides.__
   - `buildLayeredImage` and `buildNixShellImage` create the image stream internally and only return the compressor, so image stream attribute overrides aren't allowed.

### Testing

Created a test Clojure project that creates a Nix shell image from a `mkShell` derivation.

https://github.com/commiterate/test-nix-shell-image-rewrite
```shell
# Build the Nix shell image.
$ nix build .#nix-shell-image

# Load the Nix shell image.
$ docker image load -i result
# ...
Loaded image: nix-shell-image:h3w0kshs0lzrn06s6d4l6816rcdzwh00

# Try a command in the Nix shell.
$ docker run -it nix-shell-image:h3w0kshs0lzrn06s6d4l6816rcdzwh00 clojure --version
⚗️
Clojure CLI version 1.12.0.1530

# Try a command in a Bash subshell.
$ docker run -it nix-shell-image:h3w0kshs0lzrn06s6d4l6816rcdzwh00 bash -c 'echo "Hello!"'
⚗️
Hello!

# Try a command in an Sh subshell.
$ docker run -it nix-shell-image:h3w0kshs0lzrn06s6d4l6816rcdzwh00 sh -c 'echo "Hello!"'
⚗️
Hello!

# Try entering the Nix shell.
$ docker run -it nix-shell-image:h3w0kshs0lzrn06s6d4l6816rcdzwh00
⚗️

# Check if `PATH` has:
#
# - The specified shell.
# - The derivation's build inputs (added by `$stdenv/setup`).
bash-5.2$ printenv PATH | tr ":" "\n"
/nix/store/41pi0jiyvlhxgpfhxzvb44w1skc8yp4z-bash-interactive-5.2p37/bin
/nix/store/zhpgx7kcf8ii2awhk1lz6p565vv27jv5-attr-2.5.2-bin/bin
/nix/store/1191qk37q1bxyj43j0y1l534jvsckyma-acl-2.3.2-bin/bin
/nix/store/a15rc9v3f5zb0wdxll7mxcidbvp78nny-libarchive-3.7.8/bin
/nix/store/gwxwbrzzlvw1pr2d72ia9hnjpjh4amip-nix-2.28.3/bin
/nix/store/jg21p1hbfkjl2s8n3ig6js2x30jn1nc0-nixfmt-unstable-2025-04-04/bin
/nix/store/87fck6hm17chxjq7badb11mq036zbyv9-coreutils-9.7/bin
/nix/store/805a5wv1cyah5awij184yfad1ksmbh9f-git-2.49.0/bin
/nix/store/mwc7zfdg7hk7xb70p3samcwsym2p7gj5-git-lfs-3.6.1/bin
/nix/store/irjpjxgdk1rwvliw0v9pmq1hhfl0i88s-babashka-1.12.200/bin
/nix/store/41kih9qxbsfdm8yqw6yv9x4zy13hdxc2-clojure-1.12.0.1530/bin
/nix/store/8kz1q1mn6v4ahgcnamybd7wdjrc6a9s5-cljfmt-0.13.1/bin
/nix/store/cs5a6ylafbfhd5s97ps2jxddlp9qh6r7-clj-kondo-2025.04.07/bin
/nix/store/2jc1jmzis19adawjwhl8qhdvh7vlbk0q-patchelf-0.15.0/bin
/nix/store/0fsnicvfpf55nkza12cjnad0w84d6ba7-gcc-wrapper-14.2.1.20250322/bin
/nix/store/9ds850ifd4jwcccpp3v14818kk74ldf2-gcc-14.2.1.20250322/bin
/nix/store/303islqk386z1w2g1ngvxnkl4glfpgrs-glibc-2.40-66-bin/bin
/nix/store/hhfm5fkvb1alg1np5a69m2qlcjqhr062-binutils-wrapper-2.44/bin
/nix/store/v63bxfiacw082c7ijshf60alvvrpfxsq-binutils-2.44/bin
/nix/store/87fck6hm17chxjq7badb11mq036zbyv9-coreutils-9.7/bin
/nix/store/7y59hzi3svdj1xjddjn2k7km96pifcyl-findutils-4.10.0/bin
/nix/store/7h0sard22wnbz0jyz07w8y9y0fcs795r-diffutils-3.12/bin
/nix/store/clbb2cvigynr235ab5zgi18dyavznlk2-gnused-4.9/bin
/nix/store/gqmr3gixlddz3667ba1iyqck3c0dkpvd-gnugrep-3.11/bin
/nix/store/fcyn0dqszgfysiasdmkv1jh3syncajay-gawk-5.3.2/bin
/nix/store/wrxvqj822kz8746608lgns7h8mkpn79f-gnutar-1.35/bin
/nix/store/afhkqb5a94zlwjxigsnwsfwkf38h21dk-gzip-1.14/bin
/nix/store/1abbyfv3bpxalfjfgpmwg8jcy931bf76-bzip2-1.0.8-bin/bin
/nix/store/kv10h4pidkmx8cjs2sw2pi9rlcnighbc-gnumake-4.4.1/bin
/nix/store/xy4jjgw87sbgwylm5kn047d9gkbhsr9x-bash-5.2p37/bin
/nix/store/x0kaspzb5jqvgp357bj27z6iq24ximfg-patch-2.7.6/bin
/nix/store/98zamhd8d0jq3skqwz28dlgph94mrqir-xz-5.8.1-bin/bin
/nix/store/imhzyxqr7swq08ip81az5kfa07r07kg0-file-5.46/bin

# Check if environment variables set by the shell hook are present.
bash-5.2$ printenv LD_LIBRARY_PATH | tr ":" "\n"
/nix/store/7c0v0kbrrdc2cqgisi78jdqxn73n3401-gcc-14.2.1.20250322-lib/lib
```
Manually inspected the image with `dive` (`/nix/store` is collapsed).

![dive-test-nix-shell-image-rewrite](https://github.com/user-attachments/assets/32e33897-3dde-499a-87bc-4c8a3228cff4)

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/387173
base-commit: ec4d63deb222b65b475150097da36822ea573b62
