From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] workflows/check-cherry-picks: post review comments
Date: Thu, 29 May 2025 13:23:48 +0000
Message-ID: <412068.rc2113939242@nixpkgs.nixlore.dev>
In-Reply-To: <412068.rc2113882726@nixpkgs.nixlore.dev>
References: <412068@nixpkgs.nixlore.dev> <412068.rc2113882726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412068#discussion_r2113939242
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/check-cherry-picks.yml b/.github/workflows/check-cherry-picks.yml
> @@ -24,8 +25,91 @@ jobs:
>            path: trusted
>  
>        - name: Check cherry-picks
> +        id: check
>          env:
>            BASE_SHA: ${{ github.event.pull_request.base.sha }}
>            HEAD_SHA: ${{ github.event.pull_request.head.sha }}

> I wasn't sure whether I wanted to spend an extra api call just for that.
> Do you think it's worth the dance to make another API call to fetch the job id to display that link?

I think there's an argument to be made either way. If it's not much effort and won't have a _significant_ hit to our ratelimits, then I'd be in favour.

It could also be done in followup work, if that makes this PR easier to land.

> but this leads you to the summary page. Where the same markdown doc is posted. This is very confusing

Agreed :+1:
