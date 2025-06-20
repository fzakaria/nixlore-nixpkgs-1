From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/{check,reviewers}: don't run on staging-like PRs
Date: Fri, 20 Jun 2025 21:10:21 +0000
Message-ID: <418496.rc2159668849@nixpkgs.nixlore.dev>
In-Reply-To: <418496.rc2159622002@nixpkgs.nixlore.dev>
References: <418496@nixpkgs.nixlore.dev> <418496.rc2159622002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418496#discussion_r2159668849
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/pr.yml b/.github/workflows/pr.yml
> @@ -39,12 +41,36 @@ jobs:
> [...]
> +        id: types
> +        uses: actions/github-script@60a0d83039c74a4aee543508d2ffcb1c3799cdea # v7.0.1
> +        with:
> +          script: |
> +            const base = Object.entries({
> +              channel: /^(nixos-|nixpkgs-)/.test(context.payload.pull_request.base.ref),
> +              stable: /^(release-|staging-(next-)?)\d+.\d+$/.test(context.payload.pull_request.base.ref),
> +              staging: !/^master$|^release-/.test(context.payload.pull_request.base.ref)

> Won't _"not `master` or `release-*`"_ false positive for a bunch of branches that _aren't_ related to the staging cycle?

Well, it's not really important whether they are related to the staging *cycle*. The important bit is, that we don't build the NixOS manual on anything that is not master/release. Only on those branches, we are confident that building the nixos manual will not cause a huge number of rebuilds. *Any* other branch will suffer from potentially having a huge rebuild in them, which has not been built by hydra, yet.

So if you were to put up a `wip-i-want-to-work-on-X` branch and have somebody target it with a PR, I'd *not* want to build the NixOS manual for now.

The logic of checking master/release was already there, I didn't change it.

But I gave it a name. And I called it staging... because I just couldn't come up with a name that reflects master+release branches well. Any idea?
