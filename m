From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sqruff: init at 0.17.0
Date: Fri, 27 Sep 2024 11:56:22 +0000
Message-ID: <342435.c2379103990@nixpkgs.nixlore.dev>
In-Reply-To: <342435@nixpkgs.nixlore.dev>
References: <342435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342435#issuecomment-2379103990
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails with:
```
   Compiling sqruff-lib v0.17.0 (/build/source/crates/lib)
error[E0412]: cannot find type `PanicHookInfo` in module `panic`
   --> crates/lib/src/helpers.rs:141:46
    |
141 |         let hook = move |panic_info: &panic::PanicHookInfo<'_>| {
    |                                              ^^^^^^^^^^^^^ help: a struct with a similar name exists: `PanicInfo`
   --> /build/rustc-1.80.1-src/library/core/src/panic/panic_info.rs:26:1
    |
    = note: similarly named struct `PanicInfo` defined here

For more information about this error, try `rustc --explain E0412`.
error: could not compile `sqruff-lib` (lib) due to 1 previous error
```
