From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/labels: add bottleneck for throttling
Date: Tue, 17 Jun 2025 15:44:46 +0000
Message-ID: <417512.c2980888518@nixpkgs.nixlore.dev>
In-Reply-To: <417512@nixpkgs.nixlore.dev>
References: <417512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417512#issuecomment-2980888518
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can definitely see this creeping up over time, if we're not careful; both due to increasing workflows and increasing PR events.

Yes, I think so, too. I *think* that this is actually across the whole org, at least that's what I conclude from the docs, where they talk about "installation" and increasing rate limits with the number of repos. Since the error message we hit was about "this installation", I assume it's a limit enforced at the org level.

We'll certainly have to keep this in mind. Something that I will explore eventually: The codeowners job checks whether all codeowners are valid by making an API request for each of them. Also the "request reviewers" job makes quite a few API requests, at least one for each *potential* reviewer. That's actually quite a lot on bigger PRs, even if those are ultimately not pinged.
