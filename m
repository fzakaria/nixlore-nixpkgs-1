From: "CobaltCause" <CobaltCause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cargo-llvm-cov in aarch64-darwin
Date: Wed, 30 Oct 2024 20:33:58 +0000
Message-ID: <351574.c2448318965@nixpkgs.nixlore.dev>
In-Reply-To: <351574@nixpkgs.nixlore.dev>
References: <351574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351574#issuecomment-2448318965
X-GitHub-Login: CobaltCause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the issue can stay open until the PR you mentioned gets merged. It seems like rustc upstream has enabled the profiler runtime for Darwin since rustc was added to nixpkgs, so we still need rustc built by nixpkgs to have the profiler runtime, which is what that PR does.

---

> These commands were successful, so this `cargo-llvm-cov` will probably work with `aarch64-darwin`.

I think this is one of those cases where building it probably doesn't imply that it will work.
