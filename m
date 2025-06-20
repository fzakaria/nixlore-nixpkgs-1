From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/{check,reviewers}: don't run on staging-like PRs
Date: Fri, 20 Jun 2025 21:22:04 +0000
Message-ID: <418496.rc2159678498@nixpkgs.nixlore.dev>
In-Reply-To: <418496.rc2159622002@nixpkgs.nixlore.dev>
References: <418496@nixpkgs.nixlore.dev> <418496.rc2159622002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418496#discussion_r2159678498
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

> Well, it's not really important whether they are related to the staging _cycle_. The important bit is, that we don't build the NixOS manual on anything that is not master/release. Only on those branches, we are confident that building the nixos manual will not cause a huge number of rebuilds. _Any_ other branch will suffer from potentially having a huge rebuild in them, which has not been built by hydra, yet.

Gotcha. That makes sense.

> But I gave it a name. And I called it staging... because I just couldn't come up with a name that reflects master+release branches well. Any idea?

Nothing harder than choosing a name!

We could try to indicate that this is something _other_ than the set of "known" branches we want to build on:

- other
- unknown
- undefined
- misc

---

Just to double check on the "false positives" angle; _channel_ branches will currently also match this category of "not `master` or `release-*`". Is that intended/unimportant, or should it be:

```suggestion
              staging: !/^master$|^release-|^nixos-|^nixpkgs-/.test(context.payload.pull_request.base.ref)
```

?
