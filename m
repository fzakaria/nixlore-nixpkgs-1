From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] [Backport release-23.11]: Cargo tools updates
Date: Fri, 23 Feb 2024 09:35:49 +0000
Message-ID: <286757.c1961000086@nixpkgs.nixlore.dev>
In-Reply-To: <286757@nixpkgs.nixlore.dev>
References: <286757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286757#issuecomment-1961000086
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased to latest `release-23.11` and removed the `cargo-tally` update patches.

The issue here was that `cargo-tally` requires an up-to-date compiler to build its dependencies, and we have a compiler that is too old to build them (namingly `clap_lex`).

The simple thing here is to not update it, which is what I did.
