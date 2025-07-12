From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/backport: fix concurrent jobs cancelling each other
Date: Sat, 12 Jul 2025 18:02:44 +0000
Message-ID: <424613.rc2202852441@nixpkgs.nixlore.dev>
In-Reply-To: <424613.rc2202830086@nixpkgs.nixlore.dev>
References: <424613@nixpkgs.nixlore.dev> <424613.rc2202830086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424613#discussion_r2202852441
X-GitHub-Login: MattSturgeon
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

Thanks for clarifying and finding the relevant docs. Indeed, that behaviour is rather unintuitive!

> They use the term "canceled" for this, but they also use it for "cancel the job in progress". This is quite misleading, that's why I used "skip" to contrast "non-cancelling" in my first sentence.

I believe they use the term "cancelled" correctly here; assuming it works the same as `cancel-in-progress`, which causes an actual "cancellation" (a kind of psido-failure (❌)), as opposed to a "skipped" job (🚫) which usually happens when a job's `if` condition is false.

Based on what you've quoted, it sounds like the only difference between `cancel-in-progress: true` and `cancel-in-progress: false` is whether we can have one or two items in the queue?
