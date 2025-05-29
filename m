From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] workflows/check-cherry-picks: post review comments
Date: Thu, 29 May 2025 12:53:02 +0000
Message-ID: <412068.rc2113882726@nixpkgs.nixlore.dev>
In-Reply-To: <412068.patch.856792f93ef4@nixpkgs.nixlore.dev>
References: <412068@nixpkgs.nixlore.dev> <412068.patch.856792f93ef4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412068#discussion_r2113882726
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

E.g. something like:

```yaml
RUN_URL: ${{ github.server_url }}/${{ github.repository }}/actions/runs/${{ github.run_id }}
```

Or, assuming the current job is the one with the relevant logs:


```yaml
JOB_URL: ${{ github.server_url }}/${{ github.repository }}/actions/runs/${{ github.run_id }}/jobs/${{ github.job }}
```
