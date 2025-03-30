From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quickwit: 0.8.2 -> 0.8.2-unstable-2025-04-14
Date: Sun, 30 Mar 2025 22:26:55 +0000
Message-ID: <394720.r2728026503@nixpkgs.nixlore.dev>
In-Reply-To: <394720@nixpkgs.nixlore.dev>
References: <394720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394720#pullrequestreview-2728026503
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

```
> error[E0282]: type annotations needed for `Box<_>`
>   --> /private/tmp/nix-build-quickwit-0.8.2.drv-1/quickwit-0.8.2-vendor/time-0.3.34/src/format_description/parse/mod.rs:83:9
>    |
> 83 |     let items = format_items
>    |         ^^^^^
> ...
> 86 |     Ok(items.into())
>    |              ---- type must be known at this point
>    |
>    = note: this is an inference error on crate `time` caused by an API change in Rust 1.80.0; update `time` to version `>=0.3.35` by calling `cargo update`
```
You'll need to apply an additional cargo patch to fix the inference error.
