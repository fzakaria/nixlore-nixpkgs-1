From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/backport: fix concurrent jobs cancelling each other
Date: Sat, 12 Jul 2025 17:20:56 +0000
Message-ID: <424613.rc2202835104@nixpkgs.nixlore.dev>
In-Reply-To: <424613.rc2202830086@nixpkgs.nixlore.dev>
References: <424613@nixpkgs.nixlore.dev> <424613.rc2202830086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424613#discussion_r2202835104
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/backport.yml b/.github/workflows/backport.yml
> @@ -9,10 +9,6 @@ on:
>    pull_request_target:
>      types: [closed, labeled]
>  
> -concurrency:
> -  group: backport-${{ github.workflow }}-${{ github.event_name }}-${{ github.event.pull_request.number || github.run_id }}
> -  cancel-in-progress: true

I had that at first, but this can still lead to the same problem. That's because "non cancelling" *will still skip some jobs in the queue*. Consider:
- Job 1 starts.
- Job 2 comes in and becomes queued.
- Job 3 comes in and *replaces Job 2 in the queue*.

Aka, it's never a "full" queue, but only one queued job.

Now the job that is cancelled accidentally while queued, could be the "real" job that will actually run.
