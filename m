From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/backport: cancel concurrent runs
Date: Mon, 09 Jun 2025 11:51:40 +0000
Message-ID: <414800.rc2135581168@nixpkgs.nixlore.dev>
In-Reply-To: <414800.rc2135516893@nixpkgs.nixlore.dev>
References: <414800@nixpkgs.nixlore.dev> <414800.rc2135516893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414800#discussion_r2135581168
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/backport.yml b/.github/workflows/backport.yml
> @@ -9,6 +9,10 @@ on:
>    pull_request_target:
>      types: [closed, labeled]
>  
> +concurrency:
> +  group: ${{ github.workflow }}-${{ github.event_name }}-${{ github.head_ref || github.run_id }}

The reason I still have it here is consistency, not because it would actually be needed (backport is only run on pull requests anyway). So when I introduced those groups, I used the same pattern anywhere in case anyone was going to copy&paste this to a workflow that would end up being run on push.

But, I am changing the pattern to drop the `github.run_id` in all concurrency groups in #415006. That's because the relevant commit splits the `push` and `pull_request_target` events in different workflows.

So yeah, this change will be done over there.
