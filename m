From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/github-script/commits: init from ci/check-cherry-picks
Date: Tue, 15 Jul 2025 17:14:10 +0000
Message-ID: <425449.rc2208091131@nixpkgs.nixlore.dev>
In-Reply-To: <425449.patch.b46cb23251b4@nixpkgs.nixlore.dev>
References: <425449@nixpkgs.nixlore.dev> <425449.patch.b46cb23251b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425449#discussion_r2208091131
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/commits.js b/ci/github-script/commits.js
> @@ -0,0 +1,188 @@
> [...]
> +
> +      const diff = execFileSync('git', [
> +        '-C',
> +        __dirname,
> +        'range-diff',
> +        '--no-color',
> +        '--no-notes',
> +        '--creation-factor=100',

Here's [the docs](https://git-scm.com/docs/git-range-diff#Documentation/git-range-diff.txt---creation-factorpercent) on that. The larger the value, the more that Git will try to believe that this was a mutation, not a rewrite.
