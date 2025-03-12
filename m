From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchFromGitHub: use of the API endpoint only when fetching tarball
Date: Wed, 12 Mar 2025 09:36:33 +0000
Message-ID: <388166.r2677725604@nixpkgs.nixlore.dev>
In-Reply-To: <388166@nixpkgs.nixlore.dev>
References: <388166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388166#pullrequestreview-2677725604
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Good catch, thank you!

I do wonder about a more substantial refactor of `fetchFromGitHub`: I think the current structure of determining `fetcher` and `fetchArgs` separately, even though they're clearly tightly coupled, makes it easier to introduce this sort of regression than it should be. But doing that refactor definitely shouldn't block this fix.

Likewise, we really ought to have some tests for `fetchFromGitHub` that would have spotted this regression before it caused anyone any pain.

I'll vaguely track both those actions, but I'm not sure when I'll get to them, and that definitely shouldn't block anyone else from getting there before me!
