From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/labels: fix pull_request event trigger
Date: Thu, 19 Jun 2025 10:16:45 +0000
Message-ID: <418119.rc2156655620@nixpkgs.nixlore.dev>
In-Reply-To: <418119.patch.8ab44fec3709@nixpkgs.nixlore.dev>
References: <418119@nixpkgs.nixlore.dev> <418119.patch.8ab44fec3709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418119#discussion_r2156655620
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
> @@ -212,6 +212,11 @@ jobs:
>                    if (approvals.size > 0) after.push(`12.approvals: ${approvals.size > 2 ? '3+' : approvals.size}`)
>                    if (Array.from(maintainers).some(m => approvals.has(m))) after.push('12.approved-by: package-maintainer')
>  
> +                  if (context.eventName == 'pull_request') {
> +                    core.info('Skipping labeling on a pull_request event (no privileges).')
> +                    return
> +                  }

Ah I see, so we skip the `actions/labeller` steps on non-`pull_request_target` events, but for this step we run as far as we can before terminating, because we have control.
