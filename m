From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rustc: add opt-in argument to include `rust-src` component in `pkgs.rustc`
Date: Thu, 27 Mar 2025 10:35:17 +0000
Message-ID: <393680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393680
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Proposal

Add an opt-in argument to the `rustc` derivation that enable the `rust-src`component to be built (and subsequently shipped in the compilers sysroot).

# Reasoning

Having the `rust-src` component available unlocks [`build-std`](https://doc.rust-lang.org/cargo/reference/unstable.html#build-std), which is an excellent simplification to Rust cross compilation issues.

I deal a lot with custom targets, often using multiple differing targets in one project. The current cross-compilation single-target doctrine of Nix (e.g. one nixpkgs configuration per devshell) makes this unnecessarily complex. The only reason why I currently include  one of the typical suspects of rust overlays ([mozilla](https://github.com/mozilla/nixpkgs-mozilla/blob/master/rust-overlay.nix), [fenix](https://github.com/nix-community/fenix), [oxalica](https://github.com/oxalica/rust-overlay), ...) is to get a Rust with `rust-src`.

However, all of these external things have limitation w/r/t integration into the rust ecosystem already packaged in Nix, e.g. due to compiler version mismatches. That is why I would really like to just have `rust-src` available in the `nixpkgs`' `rustc` itself.

# Alternatives

I tinkered a bit with symlinking `rustPlatform.rustLibSrc` or `rustPlatform.rustcSrc` via `overrideAttr` on top of `rustc-wrapper/default.nix`, but had no luck making it work. If possible, doing this in the wrapper of course is preferable, as it save a time costly re-build of rustc.

__Maintainers__

@Havvy 
@figsoda
@mic92
@tjni
@winter
@zowoq

---
GitHub: https://github.com/NixOS/nixpkgs/issues/393680
