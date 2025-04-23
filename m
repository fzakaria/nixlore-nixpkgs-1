From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: Clarify commit separation convention
Date: Wed, 23 Apr 2025 00:59:47 +0000
Message-ID: <400934.rc2055095331@nixpkgs.nixlore.dev>
In-Reply-To: <400934.rc2054954479@nixpkgs.nixlore.dev>
References: <400934@nixpkgs.nixlore.dev> <400934.rc2054954479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400934#discussion_r2055095331
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -491,19 +491,27 @@ To get a sense for what changes are considered mass rebuilds, see [previously me
> [...]
> +  - For example, when adding yourself as maintainer in the same pull request,
> +    make a separate commit with the message `maintainers: add <handle>`.
> +    Add the commit before those making changes to the package or module.
> +    See [Nixpkgs Maintainers](./maintainers/README.md) for details.
> 
> -- If you have commits `pkg-name: oh, forgot to insert whitespace`: squash commits in this case. Use `git rebase -i`.
> -  See [Squashing Commits](https://git-scm.com/book/en/v2/Git-Tools-Rewriting-History#_squashing) for additional information.
> +- Later commits that undo changes from earlier commits should be combined.

```suggestion
- Later commits that undo changes from earlier commits should usually be combined.
```

I think adding "usually" implies that this is a rule-of-thumb rather than an actual rule. That should be enough for those kinda scenarios?

---

Maybe this is closer to the actual intent though:

```suggestion
- Later commits that fix issues from earlier commits in the same PR should be combined.
```

?
