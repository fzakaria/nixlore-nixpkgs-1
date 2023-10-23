From: "dongcarl" <dongcarl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `CARGO_BUILD_TARGET` set incorrectly in rust build-support
Date: Mon, 23 Oct 2023 20:33:27 +0000
Message-ID: <263020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263020
X-GitHub-Login: dongcarl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/9dc9be256dd723f2c63a0fecfd4f20e8a13acad6/pkgs/build-support/rust/lib/default.nix#L145

According to [The Cargo Book](https://doc.rust-lang.org/cargo/reference/config.html#buildtarget), this environment variable specifies *"The default [target platform triples](https://doc.rust-lang.org/cargo/appendix/glossary.html#target) to compile to."*

The correct value is likely `${rustTargetPlatformSpec}`, as packages like `rav1e`, `libdovi`, and `libimagequant` all use `${rust.envVars.setEnv}`, but had to override the incorrect `CARGO_BUILD_TARGET` with their own `--target ${rustTargetPlatformSpec}`

https://github.com/NixOS/nixpkgs/blob/9dc9be256dd723f2c63a0fecfd4f20e8a13acad6/pkgs/tools/video/rav1e/default.nix#L50

https://github.com/NixOS/nixpkgs/blob/9dc9be256dd723f2c63a0fecfd4f20e8a13acad6/pkgs/development/libraries/libdovi/default.nix#L31

https://github.com/NixOS/nixpkgs/blob/9dc9be256dd723f2c63a0fecfd4f20e8a13acad6/pkgs/development/libraries/libimagequant/default.nix#L29

---
GitHub: https://github.com/NixOS/nixpkgs/issues/263020
