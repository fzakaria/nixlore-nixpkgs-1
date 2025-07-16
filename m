From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/github-script/commits: init from ci/check-cherry-picks
Date: Wed, 16 Jul 2025 09:54:58 +0000
Message-ID: <425449.rc2209852652@nixpkgs.nixlore.dev>
In-Reply-To: <425449.rc2208091131@nixpkgs.nixlore.dev>
References: <425449@nixpkgs.nixlore.dev> <425449.rc2208091131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425449#discussion_r2209852652
X-GitHub-Login: wolfgangwalther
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

I tested: This `--creation-factor=100` is important, even with one commit. When I set it to `0`, then all commits, no matter how many changes, are coming back as "highly similar, no changes".
