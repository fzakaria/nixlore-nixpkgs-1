From: "matklad" <matklad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: novops gets built twice
Date: Tue, 27 Aug 2024 12:16:56 +0000
Message-ID: <337466.c2312405208@nixpkgs.nixlore.dev>
In-Reply-To: <337466@nixpkgs.nixlore.dev>
References: <337466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337466#issuecomment-2312405208
X-GitHub-Login: matklad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Drive-by knowledge sharing:

Cargo indeed compiles code a second time for test, by design. 

* When compiling the leaf crate for tests, cargo passes `--cfg=test` conditional compilation option, so the code has to be recompiled, as, due to conditional compilation, test and non-test codes are just different (even if conventionally they are mostly the same)
* when compiling _dependencies_, cargo _doesn't_ pass `--cfg=test` to them, so they are not necessarily recompiled. 
* however, `cargo install` (or `cargo build --release`) and `cargo test` use different optimization options, and that causes the entire tree to be recompiled. Note that even if `[profile.test]` is _not_ explicitly overridden in Cargo.toml, it is still different by default from release profile (and, actually, `profile.test` used to be very misleading. You always want to use `profile.dev`. _maybe_ `profile.test` got fixed in the past few years, but I am 0.8 sure that those lines in Cargo.toml don't actually do what the author wants them to do)
* it _does_ seem that running `cargo test --release`, rather than `cargo test`, should lead to less compile time overall, _if_ you are going to compile the binary in release as well.
