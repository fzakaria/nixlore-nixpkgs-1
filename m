From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] separateDebugInfo: use CARGO_BUILD_RUSTFLAGS
Date: Wed, 18 Oct 2023 09:24:13 +0000
Message-ID: <261727.c1768043069@nixpkgs.nixlore.dev>
In-Reply-To: <261727@nixpkgs.nixlore.dev>
References: <261727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261727#issuecomment-1768043069
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I've been using this env var for a long time in a number of projects, typically to enable --cfg flags without which these rust projects would not compile under Nix. It's definitely not ignored and it merges fine with existing rustflags.

A rustc wrapper would also work, but we wouldn't want to override user defined RUSTC_WRAPPERs either.
