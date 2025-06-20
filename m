From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/{check,reviewers}: don't run on staging-like PRs
Date: Fri, 20 Jun 2025 20:26:37 +0000
Message-ID: <418496.rc2159622002@nixpkgs.nixlore.dev>
In-Reply-To: <418496.patch.a3ce5970e073@nixpkgs.nixlore.dev>
References: <418496@nixpkgs.nixlore.dev> <418496.patch.a3ce5970e073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418496#discussion_r2159622002
X-GitHub-Login: MattSturgeon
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

Won't _"not `master` or `release-*`"_ false positive for a bunch of branches that _aren't_ related to the staging cycle?
