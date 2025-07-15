From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/github-script/commits: init from ci/check-cherry-picks
Date: Tue, 15 Jul 2025 19:34:13 +0000
Message-ID: <425449.rc2208487678@nixpkgs.nixlore.dev>
In-Reply-To: <425449.patch.b46cb23251b4@nixpkgs.nixlore.dev>
References: <425449@nixpkgs.nixlore.dev> <425449.patch.b46cb23251b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425449#discussion_r2208487678
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/commits.js b/ci/github-script/commits.js
> @@ -0,0 +1,188 @@
> [...]
> +        }
> +
> +        core.summary.addRaw('Show diff
> ')
> +        core.summary.addRaw('\n\n```diff', true)
> +        core.summary.addRaw(truncated.join('\n'), true)
> +        core.summary.addRaw('```', true)
> +        core.summary.addRaw('')

There is `core.summary.addDetails` and `core.summary.addCodeBlock`, although it may not be helpful if we end up having to manually apply the blockquote/alerts syntax ourselves anyway.
