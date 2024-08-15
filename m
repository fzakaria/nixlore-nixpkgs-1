From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rust 1.80.0 breaks some packages
Date: Thu, 15 Aug 2024 08:32:05 +0000
Message-ID: <332957.c2290888811@nixpkgs.nixlore.dev>
In-Reply-To: <332957@nixpkgs.nixlore.dev>
References: <332957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332957#issuecomment-2290888811
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

delta is broken:
```
delta>    Compiling ryu v1.0.16
delta>    Compiling time v0.3.31
delta>    Compiling miniz_oxide v0.7.1
delta>    Compiling bstr v1.9.0
delta> error[E0282]: type annotations needed for `Box<_>`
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
delta> 
delta>    Compiling line-wrap v0.1.1
delta> For more information about this error, try `rustc --explain E0282`.
delta> error: could not compile `time` (lib) due to 1 previous error
delta> warning: build failed, waiting for other jobs to finish...
aws-sdk-cpp> source root is source
aws-sdk-cpp> Running phase: patchPhase
aws-sdk-cpp> substituteStream() in derivation aws-sdk-cpp-1.11.336: WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file 'cmake/AWSSDKConfig.cmake')
```
