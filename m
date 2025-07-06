From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/pr: don't run Reviewers/request when the PR is a draft
Date: Sun, 06 Jul 2025 14:11:57 +0000
Message-ID: <422941.r2991347648@nixpkgs.nixlore.dev>
In-Reply-To: <422941@nixpkgs.nixlore.dev>
References: <422941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422941#pullrequestreview-2991347648
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It doesn't do anything when the PR is a draft

That's not really true. It runs everything, *except* actually pinging the maintainers.

This means:
- on a `pull_request` trigger, we get test coverage when making changes to this file
- on a `pull_request_target` trigger, we can actually look into the logs of this job to see which maintainers *would have been pinged* if the PR wasn't a draft. This allows picking some of them as reviewers already, while still in draft. At least in theory.

Is there any situation where running this for drafts hurts?
