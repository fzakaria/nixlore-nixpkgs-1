From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval: cancel previous run if new code is pushed
Date: Sat, 11 Jan 2025 11:41:13 +0000
Message-ID: <357990.rc1911969908@nixpkgs.nixlore.dev>
In-Reply-To: <357990.patch.cb6b34207d86@nixpkgs.nixlore.dev>
References: <357990@nixpkgs.nixlore.dev> <357990.patch.cb6b34207d86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357990#discussion_r1911969908
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
> @@ -2,6 +2,11 @@ name: Eval
>  
>  on: pull_request_target
>  
> +# Cancel previous if someone pushed an update
> +concurrency:
> +  group: ${{ github.workflow }}-${{ github.event.pull_request.number || github.ref }}
> +  cancel-in-progress: true
> +

By now we also trigger eval on push - and we need to make sure to **not** cancel previous commit on target branches, to prevent the eval jobs from failing to compare against the target branch.

The non-PR fallback of `github.ref` will create one group for each target branch, thus cancelling all previous commits.

The way I did it in the [PostgREST repo](https://github.com/PostgREST/postgrest/blob/ce27425f7cb747f53c3700b07495af5afaf13514/.github/workflows/build.yaml#L26-L29) is by falling back to `github.run_id` for non PRs. This results in never cancelling on the master/staging etc. branches.

```suggestion
# Cancel previous job if someone pushed an update, but only in pull requests, not for push events.
concurrency:
  group: ${{ github.workflow }}-${{ github.event.pull_request.number || github.run_id }}
  cancel-in-progress: true

```
