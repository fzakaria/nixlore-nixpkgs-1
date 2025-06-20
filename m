From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/eval: don't fail without artifact from target branch
Date: Fri, 20 Jun 2025 19:08:49 +0000
Message-ID: <418495.rc2159537867@nixpkgs.nixlore.dev>
In-Reply-To: <418495.patch.83ce9e7b44f1@nixpkgs.nixlore.dev>
References: <418495@nixpkgs.nixlore.dev> <418495.patch.83ce9e7b44f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418495#discussion_r2159537867
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
> @@ -98,10 +98,15 @@ jobs:
> [...]
> +                core.setOutput('targetRunId', run_id)
> +                return
> +              }
>                await new Promise(resolve => setTimeout(resolve, 5000))
>              }
> -            throw new Error(`No merged-${system} artifact found.`)
> +            // No artifat found at this stage. This means that Eval failed on the target branch.
> +            // This can only happen when Eval is broken on the target branch and this PR fixes it.

Are your confident this is the __only__ possible scenario, or should we say "usually"?

Also minor typo `artifat` → `artifact`.

```suggestion
            // No artifact found at this stage. This usually means that Eval failed on the target branch.
            // This should only happen when Eval is broken on the target branch and this PR fixes it.
```

> and this PR fixes it.

Could it also happen if there's an unrelated eval failure on the target branch, (so the PR doesn't fix it)?
