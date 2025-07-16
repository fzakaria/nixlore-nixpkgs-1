From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: oterm (collateral damage of `textual` being now marked as broken)
Date: Wed, 16 Jul 2025 14:50:50 +0000
Message-ID: <425335.c3078979093@nixpkgs.nixlore.dev>
In-Reply-To: <425335@nixpkgs.nixlore.dev>
References: <425335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425335#issuecomment-3078979093
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nope. You're expecting Python packages install their dependencies from GitHub rather than PyPI. That isn't how this works.

@TomJGooding  Here's how my (in hindsighed flawed) thinking went:
- `tree-sitter` is now 0.25, with breaking changes in the API
- Because of this the entire python ecosystem needs to follow, starting with `py-tree-sitter`.
- So I figured I'd update `py-tree-sitter` to an unstable version to reduce further breakage in `staging-next`, marking the 2 packages that didn't work with it as broken. That amount of broken packages seemed very minimal to me.
- This change reduced the number of broken builds from around 700 to 150, where a bunch of those 150 were unrelated
- I never realised that the breakage actually came from updating the grammars, not the `tree-sitter` CLI, which is why I started upgrading everything, not downgrading.
- I expected a release of `py-tree-sitter 0.15` to come very soon, so that the those 2 broken packages could migrate to it on a very short term and everything would be fine

My apologies for making this more difficult than it could've been.

I guess the best way forward is to wait for #425707 to be merged and only introduce the `py-tree-sitter` updates again once it actually gets released to PyPi and every reverse dependency has caught up, to prevent any more breakage...
