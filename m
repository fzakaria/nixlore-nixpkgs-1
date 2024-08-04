From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo,clippy,rustc,rustfmt: 1.79.0 -> 1.80.0
Date: Sun, 04 Aug 2024 06:58:54 +0000
Message-ID: <332153.c2267375183@nixpkgs.nixlore.dev>
In-Reply-To: <332153@nixpkgs.nixlore.dev>
References: <332153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332153#issuecomment-2267375183
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need to be very careful here, because Rust 1.80.0 contains a major unfixable compilation [regression](https://github.com/rust-lang/rust/issues/127343) that affects all but recent versions of the widely-used "time" crate.  (Trying to assess the damage here is what's delayed me opening my own PR.)

So at the very least, this PR needs to cherry-pick the other commits from my rust-1.80.0 branch, which update some channel blockers to be able to compile with 1.80.0.  I think once we're confident that the channel blockers are taken care of, we can merge this into staging, because going by the fact it generally only takes a couple of weeks to start seeing packages blocked by it, people also rely on Nixpkgs having an up to date Rust, but there's going to be a very long tail of build regressions (potentially hundreds) that we'll have to be on the look out for.  Hopefully we can identify and fix a bunch of them in advance of this making it into master.
