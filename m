From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] workflows/check-cherry-picks: post review comments
Date: Thu, 29 May 2025 13:17:23 +0000
Message-ID: <412068.rc2113925031@nixpkgs.nixlore.dev>
In-Reply-To: <412068.rc2113882726@nixpkgs.nixlore.dev>
References: <412068@nixpkgs.nixlore.dev> <412068.rc2113882726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412068#discussion_r2113925031
X-GitHub-Login: wolfgangwalther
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

> `JOB_URL: ${{ github.server_url }}/${{ github.repository }}/actions/runs/${{ github.run_id }}/jobs/${{ github.job }}`

I had **exactly** this (all the variables the same) in an earlier iteration. Unfortunately, `github.job` is not a numeric id here, but `check` in this case. The `id: check` from the step I think. So the URL won't work like this. There is no way to get the job ID without an API call.. and then I wasn't sure whether I wanted to spend an extra api call just for that.

> `RUN_URL: ${{ github.server_url }}/${{ github.repository }}/actions/runs/${{ github.run_id }}`

I then proceeded to this.. but this leads you to the summary page. Where the same markdown doc is posted. This is very confusing, because the link on that page is then not working - and the user might assume that's the target they were supposed to go to. But the result is not any better, because they still see the markdown and would have to click on the job in the left menu to see the actual logs.

Yeah...

---

Do you think it's worth the dance to make another API call to fetch the job id to display that link?
