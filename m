From: "bouk" <bouk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't override rust toolchain since #319153
Date: Wed, 10 Jul 2024 12:07:00 +0000
Message-ID: <326112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326112
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Kranzes I'm running an issue with overriding the rust toolchain since #319153, I pass the following to crate2nix:

```nix
buildRustCrateForPkgs = pkgs: pkgs.buildRustCrate.override {
  cargo = toolchain;
  rustc = toolchain;
};
```

to set the toolchain when building something, since I don't want to override the toolchain globally. But after this PR it doesn't work because it uses the toolchain in `pkgsBuildBuild` instead of the one I'm passing in. Now I don't really know how to override the rust toolchain to the version I want.

`toolchain` is a nightly version I got from https://github.com/oxalica/rust-overlay

This problem is caused by this optimization:

https://github.com/NixOS/nixpkgs/blob/eec72fd9d15243e45e96fc5bc79b8edf927410d0/pkgs/build-support/rust/build-rust-crate/default.nix#L19-L27

Another issue is that the `rustc.llvmPackages` attribute is missing in rust-overlay:

https://github.com/NixOS/nixpkgs/blob/eec72fd9d15243e45e96fc5bc79b8edf927410d0/pkgs/build-support/rust/build-rust-crate/build-crate.nix#L30-L31

---
GitHub: https://github.com/NixOS/nixpkgs/issues/326112
