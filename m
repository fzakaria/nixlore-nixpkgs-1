From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] check-by-name: Refactor to prepare for enforcing `pkgs/by-name`, make `--base` required
Date: Mon, 08 Jan 2024 16:38:57 +0000
Message-ID: <278805.r1805273586@nixpkgs.nixlore.dev>
In-Reply-To: <278805@nixpkgs.nixlore.dev>
References: <278805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278805#pullrequestreview-1805273586
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

OK, I took a look at the Rust code here, and skimmed the test-only Nix code.

I have three non-blocking refactoring suggestions, in descending order of "want to see":

1. Simplify the traits in `ratchet.rs` and use them more broadly.
2. Use `anyhow::Context::with_context` to avoid allocating error strings in the non-error case.
3. Minor typo and comment fixes as noted.

There's a slightly larger refactoring that I see that's not directly related to the changes in this PR. In main, everywhere the `error_writer` is used could instead use a `ratchet::Nixpkgs` that's cased on its trivial success.

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>
