From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] github-runner: 2.320.0 -> 2.321.0
Date: Wed, 20 Nov 2024 20:57:37 +0000
Message-ID: <357402.c2489528677@nixpkgs.nixlore.dev>
In-Reply-To: <357402@nixpkgs.nixlore.dev>
References: <357402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357402#issuecomment-2489528677
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kfollesdal The logs end with:
> Note this should not necessarily be treated as a hard fail, but a reviewer's attention should be drawn to it and github actions have no way of doing that but to raise a 'failure'

This is because the check verifies diff between master commit and release branch commit. In this case, the same file is in different places in master and this release branch, so it's in different places in the commit patches. That's why the check fails.
