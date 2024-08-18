From: "AstrickHarren" <AstrickHarren@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rust 1.80.0 breaks some packages
Date: Sun, 18 Aug 2024 21:43:41 +0000
Message-ID: <332957.c2295405144@nixpkgs.nixlore.dev>
In-Reply-To: <332957@nixpkgs.nixlore.dev>
References: <332957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332957#issuecomment-2295405144
X-GitHub-Login: AstrickHarren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if correct, but I'm seeing package `delta 0.17.0` also not compiling.

  Error Detail
```rust
delta>   --> /build/delta-0.17.0-vendor.tar.gz/time/src/format_description/parse/mod.rs:83:9
delta>    |
delta> 83 |     let items = format_items
delta>    |         ^^^^^
delta> ...
delta> 86 |     Ok(items.into())
delta>    |              ---- type must be known at this point
delta>    |
delta> help: consider giving `items` an explicit type, where the placeholders `_` are specified
delta>    |
delta> 83 |     let items: Box<_> = format_items
delta>    |              ++++++++
```
However, I think delta updated to `0.18.0` just two days ago.
