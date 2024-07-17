From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Prevent some rebuilds for future Nix reformats
Date: Wed, 17 Jul 2024 10:50:54 +0000
Message-ID: <326430.c2233013445@nixpkgs.nixlore.dev>
In-Reply-To: <326430@nixpkgs.nixlore.dev>
References: <326430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326430#issuecomment-2233013445
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If the formatter doesn't behave correctly, or some aspects of it are still in development

I'd say we should distinguish between different levels of correctness:
1. Semantic correctness: That the AST isn't changed and that the formatter is idempotent. We have this verified on all Nixpkgs files [since recently](https://github.com/NixOS/nixfmt/pull/215) (and more recently also with `nix-instantiate --parse`).
2. Standard matching: That the formatter adheres to the [established standard](https://github.com/NixOS/nixfmt/blob/master/standard.md). This can be very fuzzy in certain edge cases, but as we progressed at establishing the initial standard in https://github.com/NixOS/rfcs/pull/166, @piegamesde did a great job keeping the implementation to match decently closely.
3. Standard correctness: That the standard doesn't have any inconsistencies in itself. We also tried this during RFC development.

So we have 1 now but probably not 2 or 3. These can arguably never be perfect and take more brainpower to resolve, so it's important to consider the cost/value tradeoff. (And in a twisted way, forcing something imperfect onto people might actually get us more help with improving it :P).

But okay, let's reconsider this and either improve this case or have a better justification for not needing to improve it now.

> I assume you haven't run nixfmt on the whole repo.

Complete opposite! We've been automatically running nixfmt on the entirety of Nixpkgs already during development of the RFC to help us decide (e.g. see [here](https://github.com/NixOS/rfcs/pull/166#discussion_r1481391155)), and we're continuing to run it on all PRs that change nixfmt (e.g. see [here](https://github.com/NixOS/nixfmt/pull/222#issuecomment-2232164409)), and of course there's also the [treewide reformatting PR](https://github.com/NixOS/nixpkgs/pull/322537) that is being worked on recently :wink:
