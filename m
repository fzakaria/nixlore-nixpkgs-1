From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/backport: fix concurrent jobs cancelling each other
Date: Sat, 12 Jul 2025 17:51:38 +0000
Message-ID: <424613.rc2202845216@nixpkgs.nixlore.dev>
In-Reply-To: <424613.rc2202830086@nixpkgs.nixlore.dev>
References: <424613@nixpkgs.nixlore.dev> <424613.rc2202830086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424613#discussion_r2202845216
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

Since this workflow only has one job, it doesn't make much of a difference - and I'm pretty sure these queues behave the same on both levels.

This is documented here: https://docs.github.com/en/actions/how-tos/writing-workflows/choosing-what-your-workflow-does/control-the-concurrency-of-workflows-and-jobs#using-concurrency-in-different-scenarios

> This means that there can be at most one running and one pending job in a concurrency group at any time. When a concurrent job or workflow is queued, if another job or workflow using the same concurrency group in the repository is in progress, the queued job or workflow will be pending. **Any existing pending job or workflow in the same concurrency group, if it exists, will be canceled and the new queued job or workflow will take its place.**

(emphasis mine)

They use the term "canceled" for this, but they also use it for "cancel the job in progress". This is quite misleading, that's why I used "skip" to contrast "non-cancelling" in my first sentence.

*A lot* of people think this is unintuitive and would like to have a proper queue, just as you. And just as I did, when I researched this. See https://github.com/orgs/community/discussions/12835.
