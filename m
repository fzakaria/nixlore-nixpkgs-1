From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swapview: 0.1.0 -> 0.1.0-unstable-2023-12-03; useFetchCargoVendor
Date: Sun, 26 Jan 2025 20:53:44 +0000
Message-ID: <376978.c2614587106@nixpkgs.nixlore.dev>
In-Reply-To: <376978@nixpkgs.nixlore.dev>
References: <376978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376978#issuecomment-2614587106
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Cargo 1.84.0 seems to have changed the output format of cargo vendor
> again, once again invalidating fetchCargoTarball FOD hashes. It's
> time to fix this once and for all, switching across the board to
> fetchCargoVendor, which is not dependent on cargo vendor's output
> format.

So this is the reason. Is there any link to the existing discussion about what is changed and why to all-in `fetchCargoVendor`? (Or is it outside GitHub?) By searching `fetchCargoVendor`, I can only find tons of PRs claiming `fetchCargoVendor` is better because "cargo breaks" without any further reference.
In documentations, `fetchCargoVendor` is only mentioned for "If the application has cargo `git` dependencies", while [swapview does not](https://github.com/lilydjwg/swapview/blob/v0.1.0/Cargo.toml).
