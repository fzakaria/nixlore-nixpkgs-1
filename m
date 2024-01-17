From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Incorrect linker flags passed to Rust riscv32imc-unknown-none-elf cross-compiler
Date: Wed, 17 Jan 2024 11:42:19 +0000
Message-ID: <281527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281527
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I've been trying to expand on @n8henrie blog post ["Compiling Rust for the ESP32 with Nix"](https://n8henrie.com/2023/09/compiling-rust-for-the-esp32-with-nix/) and update nixpkgs to a more recent version. Changing the nixpkgs input from `release-23.05` to `release-23.11` and updating the lock file broke the linker.

After some bisecting it looks like 6980e6b35aacccd4e75a76a384f9dec30f31fa55 is the last working commit, after which the cross compiler infrastructure experiences a regression and the gcc compiler doesn't build and I don't even get to the Rust part. This is fixed in 36f5b2e42b98688dea8b494ae02f3a09d73f54de but then I get the linker error on my final executable that I still see on master:

```console
       >   = note: x86_64-unknown-linux-gnu-gcc: error: unrecognized command-line option '-flavor'
       >           x86_64-unknown-linux-gnu-gcc: error: unrecognized command-line option '--as-needed'; did you mean '-mno-needed'?
       >           x86_64-unknown-linux-gnu-gcc: error: unrecognized command-line option '--gc-sections'; did you mean '--data-sections'?
       >           
       >
       > error: could not compile `http-client` (bin "http-client") due to 1 previous error
```

### Steps To Reproduce

The simplified flake I use is available at https://github.com/SFrijters/esp32-c3-nix-rust-test and `nix build github:SFrijters/esp32-c3-nix-rust-test` reproduces the error - at least from my `x86_64-linux` base system.

Using the dev shell and `cargo build` works correctly.

### Expected behavior

The program links correctly.

### Additional context
Add any other context about the problem here.

### Notify maintainers

@amjoseph-nixpkgs 

Maybe @yu-re-ka or @alyssais know anything about this, recently having worked on the rust build-support files?

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.0, NixOS, 24.05 (Uakari), 24.05.20240115.56f85cb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(frijters): `""`
 - channels(root): `""`
 - nixpkgs: `/etc/nixpkgs`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/281527
