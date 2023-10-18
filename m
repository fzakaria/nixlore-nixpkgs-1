From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] separateDebugInfo: use CARGO_BUILD_RUSTFLAGS
Date: Wed, 18 Oct 2023 08:53:39 +0000
Message-ID: <261727.c1767990924@nixpkgs.nixlore.dev>
In-Reply-To: <261727@nixpkgs.nixlore.dev>
References: <261727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261727#issuecomment-1767990924
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[This comment](https://github.com/rust-lang/cargo/blob/a275529de24d893a9a6090f1d521822589e22a14/src/cargo/core/compiler/build_context/target_info.rs#L684-L706) implies it won't even work for Cargo.

Have you confirmed that (proper, with source locations etc.) debug info is actually generated with this change, and that CARGO_BUILD_RUSTFLAGS isn't just ignored?  I can't check myself until I have some free build capacity, probably later today or tomorrow.

---

What we really need here, for this and some other Rust flags problems in Nixpkgs, is a compiler wrapper for Rust, just like we have for C.  All we can do until we have that is try to paper over the cracks.  So far, nobody has stepped up to do that.

(cc @yu-re-ka)
