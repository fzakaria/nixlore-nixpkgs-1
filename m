From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] plover: unbork and move to by-name
Date: Wed, 30 Jul 2025 13:29:45 +0000
Message-ID: <419593.rc2242701274@nixpkgs.nixlore.dev>
In-Reply-To: <419593.rc2241030643@nixpkgs.nixlore.dev>
References: <419593@nixpkgs.nixlore.dev> <419593.rc2241030643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419593#discussion_r2242701274
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/plover-stroke/default.nix b/pkgs/development/python-modules/plover-stroke/default.nix

To clarify: In my experience, each PR should have a scope that's evident by the changes being made. This PR is (hopefully evidently) "fix the plover package and future-proof it using modern nixpkgs conventions" (top-level packages/by-name, `pyproject = true`, etc...). In fact, https://github.com/NixOS/nixpkgs/pull/422479 is an example of a PR where a reviewer (IMHO incorrectly but I seem to be overruled) asked for an _additional_ package in the same PR, because it was in scope. But e.g. if I bundled a bunch of unrelated package additions together, _that's_ what's generally discouraged, because the scope is not clearly defined.

Re your PR: I'd argue your PR had a clearly defined scope, but I still agree with the "split into multiple PRs" recommendation as it does make it easier to review in that case since each of the logical changes did not depend on each other. This is different in that many of the changes depend on previous ones, meaning the total amount of diff that would need to be reviewed would increase, and merge conflicts (some nontrivial) would be introduced when any of the constituent PRs were merged, which increases the risk of human error and also slows down the review process.
