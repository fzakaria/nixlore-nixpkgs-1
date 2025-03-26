From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/systems: use Darwin architecture names for `config` and `uname`
Date: Wed, 26 Mar 2025 15:35:43 +0000
Message-ID: <393213.c2754855635@nixpkgs.nixlore.dev>
In-Reply-To: <393213@nixpkgs.nixlore.dev>
References: <393213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393213#issuecomment-2754855635
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This bootstraps, builds a GCC that seems to work, builds `hello.override { stdenv = llvmPackages_20.stdenv; }`, and `zig cc` works too. I’ve added a release notes entry. I think the only blocker here is deciding whether we want to do this, or continue to hack around it only in the LLVM build, or fight Apple/LLVM expectations about what the triple should look like. We also need to decide whether to do this for 25.05 or wait until after branch‐off. It seems like Autoconf rewrites `arm64` to `aarch64`, and this is just aligning our triple with the native toolchain, so I’d expect the scope of possible breakage to be fairly limited.

@lf- @9999years Do you have a simple way to reproduce the issue from https://github.com/NixOS/nixpkgs/issues/389038 with Haskell? I’d like to make sure we’re not regressing that here. I wanted to test Rust with https://github.com/andresilva/polkadot.nix/issues/36, but it’s blocked on Expat update issues.
