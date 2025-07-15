From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/github-script/commits: init from ci/check-cherry-picks
Date: Tue, 15 Jul 2025 19:31:10 +0000
Message-ID: <425449.rc2208481726@nixpkgs.nixlore.dev>
In-Reply-To: <425449.rc2208475077@nixpkgs.nixlore.dev>
References: <425449@nixpkgs.nixlore.dev> <425449.rc2208475077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425449#discussion_r2208481726
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/commits.js b/ci/github-script/commits.js
> @@ -0,0 +1,188 @@
> [...]
> +    results.forEach(({ severity, message, diff }) => {
> +      if (severity == 'info') return
> +
> +      core.summary.addRaw('<blockquote>')
> +      core.summary.addRaw(
> +        `\n\n[!${severity == 'warning' ? 'WARNING' : 'CAUTION'}]`,
> +        true,
> +      )

Looking at https://github.com/actions/toolkit/tree/main/packages/core#populating-job-summary it may be possible to use a more specific `core.summary` function. To do so, we'd probably have to build the string first, then pass it to the appropriate function after.
