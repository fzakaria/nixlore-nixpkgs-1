From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/auto-merge{,-enable,-abort}: init
Date: Wed, 18 Oct 2023 10:51:39 +0000
Message-ID: <261800.c1768192748@nixpkgs.nixlore.dev>
In-Reply-To: <261800@nixpkgs.nixlore.dev>
References: <261800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261800#issuecomment-1768192748
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alternative implementations:
- GH's native implem of this: https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/incorporating-changes-from-a-pull-request/automatically-merging-a-pull-request
  - Requires enforcing the CI check, according to @alyssais. TODO: have we 100% confirmed this?
    - Might not be a deal breaker if all "enforcing" means is that mergers get a warning and a checkbox to click when merging a PR where ofborg fails?
  - Clunky, according to @RaitoBezarius who has experience using this on Lanzaboote.
  - Benefits: not "abusing" labels for process control, which also means we wouldn't need hacks on top of GH's permission model. Likely more secure, less buggy, better integrated with better UX.
- An actual CQ/merge queue for nixpkgs.
  - Significantly more effort, would almost certainly need to be RFC'd, months to years away.
