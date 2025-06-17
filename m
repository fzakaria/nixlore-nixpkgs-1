From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] workflow/labels: fix approved-by-maintainer label
Date: Tue, 17 Jun 2025 11:32:04 +0000
Message-ID: <417463.c2980002001@nixpkgs.nixlore.dev>
In-Reply-To: <417463@nixpkgs.nixlore.dev>
References: <417463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417463#issuecomment-2980002001
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This makes me wonder if we should be validating _how big_ the range is

> Seems like we hit the primary rate limit of 5000 API req / hour.

Alternatively, is there a point early in the workflow where we know how many PRs we will be dealing with? I guess not, given we check the cuttoff time while processing each PR.

Possibly with a graphql query we could get the number of PRs matching our conditions more efficiently, then if that count is over a certain number we could throw an error stating that this is _"too many PRs"_ and/or _"likely to hit rate limits"_.
