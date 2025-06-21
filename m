From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/{check,reviewers}: don't run on staging-like PRs
Date: Sat, 21 Jun 2025 20:43:24 +0000
Message-ID: <418496.rc2160148294@nixpkgs.nixlore.dev>
In-Reply-To: <418496.patch.7763be5a8046@nixpkgs.nixlore.dev>
References: <418496@nixpkgs.nixlore.dev> <418496.patch.7763be5a8046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418496#discussion_r2160148294
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/supportedBranches.js b/ci/supportedBranches.js
> @@ -0,0 +1,62 @@
> [...]
> +    stable: (version ?? 'unstable') !== 'unstable',
> +    type: typeConfig[prefix] ?? [ 'wip' ]
> +  }
> +}
> +
> +module.exports = { classify }
> +
> +// Called directly via CLI, not imported.

The current wording sounds like an instruction not to import.


```suggestion
// If called directly via CLI, i.e. was not imported.
```

Or

```suggestion
// If called directly via CLI, run the following tests:
// (Skipped when imported by another module)
```
