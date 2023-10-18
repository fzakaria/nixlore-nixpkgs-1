From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] separateDebugInfo: use CARGO_BUILD_RUSTFLAGS
Date: Wed, 18 Oct 2023 09:25:43 +0000
Message-ID: <261727.c1768045993@nixpkgs.nixlore.dev>
In-Reply-To: <261727@nixpkgs.nixlore.dev>
References: <261727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261727#issuecomment-1768045993
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, I've been using this env var for a long time in a number of projects, typically to enable --cfg flags without which these rust projects would not compile under Nix. It's definitely not ignored and it merges fine with existing rustflags.

Okay.  Is the Cargo comment wrong, then, or am I misreading it?

> A rustc wrapper would also work, but we wouldn't want to override user defined RUSTC_WRAPPERs either.

RUSTC_WRAPPER wouldn't solve our problem anyway, since it's Cargo-specific.  We'd do what we do for the C compiler, which is to just make the `rustc` executable our wrapped rustc.
