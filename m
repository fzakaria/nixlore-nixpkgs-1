From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchFromGitHub: use the API tarball endpoint for `private`
Date: Mon, 23 Dec 2024 18:20:56 +0000
Message-ID: <321484.c2560128253@nixpkgs.nixlore.dev>
In-Reply-To: <321484@nixpkgs.nixlore.dev>
References: <321484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321484#issuecomment-2560128253
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92's [comment here](https://github.com/NixOS/nixpkgs/pull/321484#discussion_r1895497204) makes me think that this whole endeavor isn't possible: 

> The other one does not have rate limits. This would also break builds if many people are behind a shared IP address. i.e. this would break in GitHub action runner.

Unless there's a way to cause retries on GitHub rate limiting, so that the derivation doesn't fail, isn't this a regression with a wide impact?

I get the motivation. Maybe we need a `fetchFromGitHubApi`?
