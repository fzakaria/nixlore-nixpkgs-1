From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cargo-expand (aarch64-darwin)
Date: Fri, 17 Jan 2025 15:45:54 +0000
Message-ID: <374458.c2598646598@nixpkgs.nixlore.dev>
In-Reply-To: <374458@nixpkgs.nixlore.dev>
References: <374458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374458#issuecomment-2598646598
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The directory in question seems to exist on `crates.io`, and its manually downloaded hash matches:

```
$ wget --content-disposition https://crates.io/api/v1/crates/bat/0.25.0/download
$ sha256sum bat-0.25.0.crate
2ab792c2ad113a666f08856c88cdec0a62d732559b1f3982eedf0142571e669a  bat-0.25.0.crate
$ grep -B4 2ab792c2ad113a666f08856c88cdec0a62d732559b1f3982eedf0142571e669a Cargo.lock
[[package]]
name = "bat"
version = "0.25.0"
source = "registry+https://github.com/rust-lang/crates.io-index"
checksum = "2ab792c2ad113a666f08856c88cdec0a62d732559b1f3982eedf0142571e669a"
$ tar -xzf bat-0.25.0.crate
$ file bat-0.25.0/src/syntax_mapping/builtins/macos/
bat-0.25.0/src/syntax_mapping/builtins/macos/: directory
```

Yet when I `cargo vendor` it is missing. Is `cargo vendor` pruning empty directories or something?

```
$ cargo vendor
$ ls vendor/bat/src/syntax_mapping/builtins
README.md  bsd-family  common  linux  unix-family
```
