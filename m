From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cherry-picks check is generally incorrect
Date: Fri, 05 Jul 2024 20:55:13 +0000
Message-ID: <324889.c2211402989@nixpkgs.nixlore.dev>
In-Reply-To: <324889@nixpkgs.nixlore.dev>
References: <324889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324889#issuecomment-2211402989
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See the message in the failure:

> Note this should not necessarily be treated as a hard fail, but a reviewer's attention should be drawn to it and github actions have no way of doing that but to raise a 'failure'

The whole point of this is to cause a reviewer to take a look at it.

In the vast vast majority of cases, even most "manual" cherry-picks, this doesn't cause a problem. I think you're seeing this problem because your commits are large and wide-ranging and by their very nature have to diverge quite a bit between the two branches. Luckily you can ignore the "failure".

There exists a PR #305628 that uses a different github API to post the check results, marking situations like this as "inconclusive". However there are several _other_ problems with that approach, and it's also questionable whether that sort of failure is noticeable enough to make a reviewer go and look at it.
