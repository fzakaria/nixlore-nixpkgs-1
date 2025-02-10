From: "mrkline" <mrkline@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [24.11] curl: 8.11.1 -> 8.12.0
Date: Mon, 10 Feb 2025 20:05:07 +0000
Message-ID: <380764.c2649115824@nixpkgs.nixlore.dev>
In-Reply-To: <380764@nixpkgs.nixlore.dev>
References: <380764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380764#issuecomment-2649115824
X-GitHub-Login: mrkline
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm happy to change the commit message if you'd like me to! My understanding was it was good form for backport PRs to not alter  commit messages much when you cherry-pick.

The more pressing reason to backport the 8.11.1 -> 8.12 bump is to fix https://github.com/curl/curl/issues/15767, which breaks everything that uses Basic HTTP auth via netrc. (e.g., Cachix, which has been busted on 24.11 since the 8.11.1 bump in December.)
