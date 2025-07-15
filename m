From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/github-script/commits: init from ci/check-cherry-picks
Date: Tue, 15 Jul 2025 17:24:12 +0000
Message-ID: <425449.rc2208116893@nixpkgs.nixlore.dev>
In-Reply-To: <425449.rc2208091131@nixpkgs.nixlore.dev>
References: <425449@nixpkgs.nixlore.dev> <425449.rc2208091131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425449#discussion_r2208116893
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

Yeah, I'm unsure how relevant this is, because we are doing a range-diff for a single commit only each time we call it. I *think* this setting only really matters when we actually compare ranges on both sides. But it was always there, so I'd rather keep it - especially in this PR where I took some bugs that I detected over as well to keep this mostly a pure rewrite (will fix those bugs later).
