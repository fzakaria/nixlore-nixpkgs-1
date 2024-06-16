From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cargo-pgrx
Date: Sun, 16 Jun 2024 13:06:59 +0000
Message-ID: <320131.c2171581569@nixpkgs.nixlore.dev>
In-Reply-To: <320131@nixpkgs.nixlore.dev>
References: <320131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320131#issuecomment-2171581569
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some more information I found:

- pgvecto-rs uses a fork of rust's `std_detect` crate (under the `stdarch` repo), which only has a single commit (https://github.com/tensorchord/stdarch/tree/avx512fp16): https://github.com/tensorchord/pgvecto.rs/blob/v0.2.1/crates/detect/Cargo.toml#L7
- This commit has since been merged upstream https://github.com/rust-lang/stdarch/commit/fb7df64264cefdebdcaeab4f269a529bc992819b
- The build is failing because of https://github.com/rust-lang/stdarch/pull/1486 (you can see the devs trying to fix all the build failures in the commit history https://github.com/rust-lang/stdarch/commits/master/crates/std_detect/src/lib.rs)

I think the easiest fix here would be to patch pgvecto-rs to use Rust's crate instead of the fork, which should work fine. I'll still have to investigate whether there were any other changes to the `std_detect` crate that could cause problems, but it seems to be a fairly small crate, so fingers crossed it doesn't.
