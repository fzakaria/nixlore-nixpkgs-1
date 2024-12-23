From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchFromGitHub: use the API tarball endpoint for `private`
Date: Mon, 23 Dec 2024 22:04:58 +0000
Message-ID: <321484.c2560363598@nixpkgs.nixlore.dev>
In-Reply-To: <321484@nixpkgs.nixlore.dev>
References: <321484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321484#issuecomment-2560363598
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Mic92's [comment here](https://github.com/NixOS/nixpkgs/pull/321484#discussion_r1895497204) makes me think that this whole endeavor isn't possible: 
> 
> > The other one does not have rate limits. This would also break builds if many people are behind a shared IP address. i.e. this would break in GitHub action runner.
> 
> Unless there's a way to cause retries on GitHub rate limiting, so that the derivation doesn't fail, isn't this a regression with a wide impact?
> 
> I get the motivation. Maybe we need a `fetchFromGitHubApi`?

I think `fetchFromGitHubApi` is overkill. We can use the API endpoint if and only if `private` is set. I see three cases there:

- The mainline case with a public repo, which will work exactly the same as it does now.
- The case I was trying to solve for, with fine-grained access tokens, which will work in the only way it can.
- The case with the standard access tokens, which will change from the current behaviour to using the API endpoint, but as it's necessarily an authenticated connection, the API limits are high enough that it's safe to ignore them.

The alternative (which I think is still preferable to a separate function) would be to add a new `api` parameter or similar, but I don't think it's necessary to add a new parameter when the existing `private` parameter seems to provide all the information we need.
