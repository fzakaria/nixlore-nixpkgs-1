From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmw: fix build on GCC 14
Date: Thu, 02 Jan 2025 05:49:26 +0000
Message-ID: <370126.c2567309292@nixpkgs.nixlore.dev>
In-Reply-To: <370126@nixpkgs.nixlore.dev>
References: <370126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370126#issuecomment-2567309292
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`portmod-rust` fails due to #332957 (unrelated)
```console
error[E0282]: type annotations needed for `Box<_>`
  --> /build/portmod-rust-2.6.2-vendor.tar.gz/time/src/format_description/parse/mod.rs:83:9
   |
83 |     let items = format_items
   |         ^^^^^
...
86 |     Ok(items.into())
   |              ---- type must be known at this point
   |
   = note: this is an inference error on crate `time` caused by an API change in Rust 1.80.0; update `time` to version `>=0.3.35` by calling `cargo update`

For more information about this error, try `rustc --explain E0282`.
error: could not compile `time` (lib) due to 1 previous error
```
---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 370126`

### `x86_64-linux`

  :x: 2 packages failed to build:

- portmod
- portmod.dist

  :white_check_mark: 1 package built:

- openmw
