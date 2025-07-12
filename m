From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/backport: fix concurrent jobs cancelling each other
Date: Sat, 12 Jul 2025 18:07:22 +0000
Message-ID: <424613.rc2202854648@nixpkgs.nixlore.dev>
In-Reply-To: <424613.rc2202830086@nixpkgs.nixlore.dev>
References: <424613@nixpkgs.nixlore.dev> <424613.rc2202830086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424613#discussion_r2202854648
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

Yes, essentially. It helps to not think about a queue at all. It's designed for deployments. The idea is:
- No two deployments can run at the same time, because they access the same state.
- The latest deployment always wins, because the latest change *must* be deployed.
- Some deployment jobs can't be canceled, because they would leave the target in a broken state - others can be canceled and retried easily.
