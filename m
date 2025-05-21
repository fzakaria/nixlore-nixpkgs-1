From: "Tommimon" <Tommimon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cosmic-screenshot: Window capture crashes immediatelly
Date: Wed, 21 May 2025 14:40:03 +0000
Message-ID: <409441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409441
X-GitHub-Login: Tommimon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

If I use the Rectangle or Output modes the screenshot tool always works. But as soon as I select the Window mode it crashes immediately.

This also causes the tool to crash on any successive run, since the mode selection has been saved in cosmic configs.

The only way to exit from this crash loop is to edit `.config/cosmic/com.system76.CosmicPortal/v1/screenshot` and remove the `choice: Window` line.

### Steps to reproduce

1) Install cosmic with `services.desktopManager.cosmic.enable = true;`
2) Start `cosmic-screenshot`
3) Select "Window" mode (the one in the middle).

### Expected behaviour

The expected behavior is that I'm able to take the screenshot by selecting a window without the screenshot tool crashing.

### Screenshots

It's difficult to get a screenshot of the screenshot tool.

### Relevant log output
```console
thread 'main' panicked at src/main.rs:72:10:
failed to receive screenshot response: Response(Other)
stack backtrace:
   0:     0x561c630e3bc6 - <std::sys::backtrace::BacktraceLock::print::DisplayBacktrace as core::fmt::Display>::fmt::hc04c8f544ab24d66
   1:     0x561c630bcb33 - core::fmt::write::hfe57b7174b7d8eab
   2:     0x561c630e362f - std::io::Write::write_fmt::h154385efa8565236
   3:     0x561c630e3903 - std::sys::backtrace::BacktraceLock::print::h0c8f24e22f5873a8
   4:     0x561c630e3301 - std::panicking::rust_panic_with_hook::h33b18b24045abff4
   5:     0x561c631121f8 - std::panicking::begin_panic_handler::{{closure}}::hf8313cc2fd0126bc
   6:     0x561c63112159 - std::sys::backtrace::__rust_end_short_backtrace::h57fe07c8aea5c98a
   7:     0x561c6311264c - __rustc[95feac21a9532783]::rust_begin_unwind
   8:     0x561c62fd1f5f - core::panicking::panic_fmt::hd54fb667be51beea
   9:     0x561c62fd2425 - core::result::unwrap_failed::he8e27e02739cd3d2
  10:     0x561c6306ffa1 - cosmic_screenshot::main::{{closure}}::h9e6437afec6a8e86
  11:     0x561c630661c9 - cosmic_screenshot::main::h43b81e20b3345aab
  12:     0x561c62fee563 - std::sys::backtrace::__rust_begin_short_backtrace::hc25d091bf4b30458
  13:     0x561c63071cd1 - main
  14:     0x7f6fada8727e - __libc_start_call_main
  15:     0x7f6fada87339 - __libc_start_main_alias_2
  16:     0x561c62fdd455 - _start
  17:                0x0 - <unknown>
fish: Job 1, 'RUST_BACKTRACE=1 RUST_BACKTRACE…' terminated by signal SIGABRT (Abort)
```
### Additional context

the above log was produced with the command: `RUST_BACKTRACE=1 RUST_BACKTRACE=full cosmic-screenshot`

I don't use channels to build my system, the `channels(root)` line in my system metadata should probably be ignored.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.28, NixOS, 25.05 (Warbler), 25.05.20250518.ca49c43`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/store/3kzy3l0crd43wyyf3b34iwpssdly06ww-source`

### Notify maintainers

@a-kenji @ahoneybun @griffi-gh @HeitorAugustoLN @nyabinary @Pandapip1 @alyssais @thefossguy @michaelBelsanti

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
GitHub: https://github.com/NixOS/nixpkgs/issues/409441
