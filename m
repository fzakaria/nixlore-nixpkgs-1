From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.polars: 0.20.15 -> 1.5.0
Date: Mon, 22 Jul 2024 19:51:03 +0000
Message-ID: <329226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329226
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

2024-08-16 update:

Trying to update polars to 1.5.0 results in following error:
```
   Compiling py-polars v1.5.0 (/build/source/py-polars)
For more information about this error, try `rustc --explain E0277`.
error: could not compile `polars-arrow` (lib) due to 1 previous error
warning: build failed, waiting for other jobs to finish...
💥 maturin failed
  Caused by: Failed to build a native library through cargo
  Caused by: Cargo build finished with "exit status: 101": `env -u CARGO "cargo" "rustc" "--jobs" "12" "--features" "all" "--no-default-features" "--target" "x86_64-unknown-linux-gnu" "--message-format" "json-render-diagnostics" "--offline" "--manifest-path" "/build/source/py-polars/Cargo.toml" "--release" "--lib" "--" "-C" "link-arg=-s"`
error: builder for '/nix/store/6nql9mfr3r2gpk8iingcbfpzm7sjkxr2-python3.12-polars-1.5.0.drv' failed with exit code 1;
       last 25 log lines:
       >    --> crates/polars-arrow/src/compute/cast/binary_to.rs:205:58
       >     |
       > 205 |         return BinaryViewArray::try_new(datatype, views, Arc::default(), from.validity().cloned())
       >     |                                                          ^^^ the trait `std::default::Default` is not implemented for `[buffer::immutable::Buffer<u8>]`, which is required by `std::sync::Arc<_, _>: std::default::Default`                  
       >     |
       >     = help: the following other types implement trait `std::default::Default`:
       >               &[T]
       >               &mut [T]
       >               [T; 0]
       >               [T; 10]
       >               [T; 11]
       >               [T; 12]
       >               [T; 13]
       >               [T; 14]
       >             and 27 others
       >     = note: required for `std::sync::Arc<[buffer::immutable::Buffer<u8>]>` to implement `std::default::Default`
       >
       >    Compiling built v0.7.4
       >    Compiling py-polars v1.5.0 (/build/source/py-polars)
       > For more information about this error, try `rustc --explain E0277`.
       > error: could not compile `polars-arrow` (lib) due to 1 previous error
       > warning: build failed, waiting for other jobs to finish...
       > 💥 maturin failed
       >   Caused by: Failed to build a native library through cargo
       >   Caused by: Cargo build finished with "exit status: 101": `env -u CARGO "cargo" "rustc" "--jobs" "12" "--features" "all" "--no-default-features" "--target" "x86_64-unknown-linux-gnu" "--message-format" "json-render-diagnostics" "--offline" "--manifest-path" "/build/source/py-polars/Cargo.toml" "--release" "--lib" "--" "-C" "link-arg=-s"`
       For full logs, run 'nix log /nix/store/6nql9mfr3r2gpk8iingcbfpzm7sjkxr2-python3.12-polars-1.5.0.drv'.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/329226
base-commit: e402d09f39acf9b5e7ee2ba20cf15c79e04e25fa
