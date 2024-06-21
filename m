From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roc-toolkit: 0.3.0 -> 0.4.0
Date: Fri, 21 Jun 2024 19:47:16 +0000
Message-ID: <320870.c2183358818@nixpkgs.nixlore.dev>
In-Reply-To: <320870@nixpkgs.nixlore.dev>
References: <320870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320870#issuecomment-2183358818
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@noblepayne There isn't a hard rule. Sometimes 1000 packages is fine, because the packages aren't that large. Sometimes a 300 packages can be enough to drag builders to a halt.

I suggest this heuristic:
If you can't do the downstream build (`nixpkgs-review`) of PR yourself at your host (considering it's a modern, decent sized one, like Ryzen 5950x, 64GB), it's a good hint for considering staging. If you can build downstream it's master for sure.

Here, the mistake was mainly mine, because I was the one reviewing/merging it.

In retrospect, I should have reverted the PR and made a new PR targeting staging and cherry-picked your commit.

Thanks for your understanding.
